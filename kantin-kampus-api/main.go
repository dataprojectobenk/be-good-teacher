package main

import (
	"context"
	"encoding/json"
	"errors"
	"flag"
	"fmt"
	"log"
	"net"
	"net/http"
	"os"
	"os/signal"
	"syscall"
	"time"

	"kantin-kampus-api/internal/config"
	"kantin-kampus-api/internal/db"
	"kantin-kampus-api/internal/handler"
	"kantin-kampus-api/internal/middleware"
)

func main() {
	cfg := config.DefaultConfig()

	portFlag := flag.String("port", cfg.Port, "Port HTTP server (default 8080)")
	dbFlag := flag.String("db", cfg.DBPath, "Lokasi file database SQLite")
	uploadsFlag := flag.String("uploads", cfg.UploadDir, "Lokasi folder penyimpanan foto menu")
	flag.Parse()

	cfg.Port = *portFlag
	cfg.DBPath = *dbFlag
	cfg.UploadDir = *uploadsFlag

	conn, err := db.OpenAndMigrate(cfg)
	if err != nil {
		log.Fatalf("Gagal inisialisasi database: %v", err)
	}
	defer conn.Close()

	authHandler := &handler.AuthHandler{DB: conn, Cfg: cfg}
	menuHandler := &handler.MenuHandler{DB: conn, UploadDir: cfg.UploadDir}
	orderHandler := &handler.OrderHandler{DB: conn}
	uploadHandler := &handler.UploadHandler{UploadDir: cfg.UploadDir}

	mux := http.NewServeMux()

	// Endpoint Publik (Health & Info)
	infoHandler := func(w http.ResponseWriter, r *http.Request) {
		w.Header().Set("Content-Type", "application/json; charset=utf-8")
		_ = json.NewEncoder(w).Encode(map[string]any{
			"success": true,
			"service": "KantinKampus Practice API (Go + SQLite)",
			"version": "1.1.0",
			"time":    time.Now().UTC().Format(time.RFC3339),
			"endpoints": map[string]string{
				"POST /auth/register":   "Daftar akun baru & dapatkan Bearer token",
				"POST /auth/login":      "Login & dapatkan Bearer token",
				"GET /auth/me":          "Profil user aktif (Bearer)",
				"POST /auth/logout":     "Logout & cabut token (Bearer)",
				"GET /menus":            "Lihat semua menu (?kategori, ?search, ?tersedia)",
				"GET /menus/{id}":       "Detail 1 menu",
				"POST /menus":           "Tambah menu baru (JSON atau multipart/form-data + foto) (Bearer)",
				"PUT /menus/{id}":       "Ubah menu (JSON atau multipart/form-data + foto) (Bearer)",
				"DELETE /menus/{id}":    "Hapus menu (Bearer)",
				"POST /upload":          "Unggah file foto menu (multipart field 'foto') (Bearer)",
				"GET /uploads/{file}":   "Akses file foto statis untuk Image.network()",
				"GET /orders":           "Riwayat pesanan user (Bearer)",
				"POST /orders":          "Buat pesanan baru (Bearer)",
			},
		})
	}
	mux.HandleFunc("GET /{$}", infoHandler)
	mux.HandleFunc("GET /health", infoHandler)

	// Static file serving untuk foto menu (dummy & hasil upload)
	mux.Handle("GET /uploads/", http.StripPrefix("/uploads/", http.FileServer(http.Dir(cfg.UploadDir))))

	// Endpoint Auth
	mux.HandleFunc("POST /auth/register", authHandler.Register)
	mux.HandleFunc("POST /auth/login", authHandler.Login)
	mux.Handle("GET /auth/me", middleware.RequireBearer(conn, http.HandlerFunc(authHandler.Me)))
	mux.Handle("POST /auth/logout", middleware.RequireBearer(conn, http.HandlerFunc(authHandler.Logout)))

	// Endpoint Upload Foto (wajib Bearer token)
	mux.Handle("POST /upload", middleware.RequireBearer(conn, http.HandlerFunc(uploadHandler.Upload)))

	// Endpoint Menus (GET publik untuk tahap awal; CUD dilindungi Bearer token)
	mux.HandleFunc("GET /menus", menuHandler.List)
	mux.HandleFunc("GET /menus/{id}", menuHandler.GetByID)
	mux.Handle("POST /menus", middleware.RequireBearer(conn, http.HandlerFunc(menuHandler.Create)))
	mux.Handle("PUT /menus/{id}", middleware.RequireBearer(conn, http.HandlerFunc(menuHandler.Update)))
	mux.Handle("DELETE /menus/{id}", middleware.RequireBearer(conn, http.HandlerFunc(menuHandler.Delete)))

	// Endpoint Orders (semua dilindungi Bearer token)
	mux.Handle("GET /orders", middleware.RequireBearer(conn, http.HandlerFunc(orderHandler.List)))
	mux.Handle("POST /orders", middleware.RequireBearer(conn, http.HandlerFunc(orderHandler.Create)))

	rootHandler := middleware.CORS(middleware.Logger(mux))

	srv := &http.Server{
		Addr:              ":" + cfg.Port,
		Handler:           rootHandler,
		ReadHeaderTimeout: 10 * time.Second,
	}

	printBanner(cfg)

	go func() {
		if err := srv.ListenAndServe(); err != nil && !errors.Is(err, http.ErrServerClosed) {
			log.Fatalf("Server berhenti dengan error: %v", err)
		}
	}()

	stop := make(chan os.Signal, 1)
	signal.Notify(stop, os.Interrupt, syscall.SIGTERM)
	<-stop

	log.Println("Menutup server dan database SQLite...")
	ctx, cancel := context.WithTimeout(context.Background(), 5*time.Second)
	defer cancel()
	if err := srv.Shutdown(ctx); err != nil {
		log.Printf("Shutdown server: %v", err)
	}
}

func printBanner(cfg config.Config) {
	lanIP := detectLocalIP()
	fmt.Println("================================================================")
	fmt.Println("  KANTINKAMPUS API SERVER - LATIHAN FLUTTER REST API (GO+SQLITE)")
	fmt.Println("================================================================")
	fmt.Printf("  Database SQLite   : %s\n", cfg.DBPath)
	fmt.Printf("  Folder Foto       : %s\n", cfg.UploadDir)
	fmt.Printf("  Akses Desktop/Web : http://localhost:%s\n", cfg.Port)
	fmt.Printf("  Android Emulator  : http://10.0.2.2:%s\n", cfg.Port)
	if lanIP != "" {
		fmt.Printf("  HP Fisik (1 WiFi) : http://%s:%s\n", lanIP, cfg.Port)
	}
	fmt.Println("----------------------------------------------------------------")
	fmt.Println("  Akun Demo Bawaan  :")
	fmt.Printf("    Email    : %s\n", cfg.SeedEmail)
	fmt.Printf("    Password : %s\n", cfg.SeedPass)
	fmt.Println("  Tekan Ctrl+C untuk menghentikan server.")
	fmt.Println("================================================================")
}

func detectLocalIP() string {
	addrs, err := net.InterfaceAddrs()
	if err != nil {
		return ""
	}
	for _, a := range addrs {
		ipNet, ok := a.(*net.IPNet)
		if !ok || ipNet.IP.IsLoopback() || ipNet.IP.IsLinkLocalUnicast() {
			continue
		}
		if ip4 := ipNet.IP.To4(); ip4 != nil {
			return ip4.String()
		}
	}
	return ""
}
