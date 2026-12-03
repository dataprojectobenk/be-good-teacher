package main

import (
	"bytes"
	"database/sql"
	"encoding/json"
	"fmt"
	"image"
	"image/png"
	"mime/multipart"
	"net/http"
	"net/http/httptest"
	"os"
	"path/filepath"
	"strings"
	"testing"

	"kantin-kampus-api/internal/config"
	"kantin-kampus-api/internal/db"
	"kantin-kampus-api/internal/handler"
	"kantin-kampus-api/internal/middleware"
)

func setupTestRouter(t *testing.T) (http.Handler, *sql.DB, config.Config) {
	t.Helper()
	tmpDir := t.TempDir()
	cfg := config.DefaultConfig()
	cfg.DBPath = filepath.Join(tmpDir, "nested", "test_kantin.db")
	cfg.UploadDir = filepath.Join(tmpDir, "uploads")

	conn, err := db.OpenAndMigrate(cfg)
	if err != nil {
		t.Fatalf("OpenAndMigrate failed: %v", err)
	}
	t.Cleanup(func() { _ = conn.Close() })

	authHandler := &handler.AuthHandler{DB: conn, Cfg: cfg}
	menuHandler := &handler.MenuHandler{DB: conn, UploadDir: cfg.UploadDir}
	orderHandler := &handler.OrderHandler{DB: conn}
	uploadHandler := &handler.UploadHandler{UploadDir: cfg.UploadDir}

	mux := http.NewServeMux()
	mux.Handle("GET /uploads/", http.StripPrefix("/uploads/", http.FileServer(http.Dir(cfg.UploadDir))))
	mux.HandleFunc("POST /auth/register", authHandler.Register)
	mux.HandleFunc("POST /auth/login", authHandler.Login)
	mux.Handle("GET /auth/me", middleware.RequireBearer(conn, http.HandlerFunc(authHandler.Me)))
	mux.Handle("POST /auth/logout", middleware.RequireBearer(conn, http.HandlerFunc(authHandler.Logout)))
	mux.Handle("POST /upload", middleware.RequireBearer(conn, http.HandlerFunc(uploadHandler.Upload)))
	mux.HandleFunc("GET /menus", menuHandler.List)
	mux.HandleFunc("GET /menus/{id}", menuHandler.GetByID)
	mux.Handle("POST /menus", middleware.RequireBearer(conn, http.HandlerFunc(menuHandler.Create)))
	mux.Handle("PUT /menus/{id}", middleware.RequireBearer(conn, http.HandlerFunc(menuHandler.Update)))
	mux.Handle("DELETE /menus/{id}", middleware.RequireBearer(conn, http.HandlerFunc(menuHandler.Delete)))
	mux.Handle("GET /orders", middleware.RequireBearer(conn, http.HandlerFunc(orderHandler.List)))
	mux.Handle("POST /orders", middleware.RequireBearer(conn, http.HandlerFunc(orderHandler.Create)))

	return middleware.CORS(mux), conn, cfg
}

func doReq(t *testing.T, router http.Handler, method, path string, body any, token string) *httptest.ResponseRecorder {
	t.Helper()
	var buf bytes.Buffer
	if body != nil {
		if err := json.NewEncoder(&buf).Encode(body); err != nil {
			t.Fatalf("encode body: %v", err)
		}
	}
	req := httptest.NewRequest(method, path, &buf)
	req.Header.Set("Content-Type", "application/json")
	if token != "" {
		req.Header.Set("Authorization", "Bearer "+token)
	}
	rec := httptest.NewRecorder()
	router.ServeHTTP(rec, req)
	return rec
}

func samplePNGBytes(t *testing.T) []byte {
	t.Helper()
	img := image.NewRGBA(image.Rect(0, 0, 4, 4))
	var buf bytes.Buffer
	if err := png.Encode(&buf, img); err != nil {
		t.Fatalf("encode sample png: %v", err)
	}
	return buf.Bytes()
}

func doMultipartReq(t *testing.T, router http.Handler, method, path string, fields map[string]string, fileField, fileName string, fileData []byte, token string) *httptest.ResponseRecorder {
	t.Helper()
	var buf bytes.Buffer
	writer := multipart.NewWriter(&buf)
	for k, v := range fields {
		if err := writer.WriteField(k, v); err != nil {
			t.Fatalf("write field %s: %v", k, err)
		}
	}
	if fileField != "" {
		part, err := writer.CreateFormFile(fileField, fileName)
		if err != nil {
			t.Fatalf("create form file: %v", err)
		}
		if _, err := part.Write(fileData); err != nil {
			t.Fatalf("write file bytes: %v", err)
		}
	}
	if err := writer.Close(); err != nil {
		t.Fatalf("close writer: %v", err)
	}

	req := httptest.NewRequest(method, path, &buf)
	req.Header.Set("Content-Type", writer.FormDataContentType())
	if token != "" {
		req.Header.Set("Authorization", "Bearer "+token)
	}
	rec := httptest.NewRecorder()
	router.ServeHTTP(rec, req)
	return rec
}

func TestAuthBearerAndCRUDFlow(t *testing.T) {
	router, _, cfg := setupTestRouter(t)

	// 0. Pastikan DB & 6 foto dummy otomatis dibuat
	if _, err := os.Stat(cfg.DBPath); err != nil {
		t.Fatalf("database SQLite seharusnya otomatis terbuat di %s: %v", cfg.DBPath, err)
	}
	rec := doReq(t, router, http.MethodGet, "/uploads/nasi-goreng.png", nil, "")
	if rec.Code != http.StatusOK || !strings.HasPrefix(rec.Header().Get("Content-Type"), "image/png") {
		t.Fatalf("dummy photo /uploads/nasi-goreng.png expected 200 image/png, got %d (%s)", rec.Code, rec.Header().Get("Content-Type"))
	}

	// 1. Seeded GET /menus memuat foto_url dummy
	rec = doReq(t, router, http.MethodGet, "/menus", nil, "")
	if rec.Code != http.StatusOK {
		t.Fatalf("GET /menus expected 200, got %d: %s", rec.Code, rec.Body.String())
	}
	if !strings.Contains(rec.Body.String(), "/uploads/nasi-goreng.png") {
		t.Fatalf("expected seeded menu to include foto_url /uploads/nasi-goreng.png, got: %s", rec.Body.String())
	}

	// 2. Protected POST /menus & POST /upload without token -> 401
	rec = doReq(t, router, http.MethodPost, "/menus", map[string]any{"nama": "Bakso", "harga": 15000}, "")
	if rec.Code != http.StatusUnauthorized {
		t.Fatalf("POST /menus without token expected 401, got %d", rec.Code)
	}
	rec = doMultipartReq(t, router, http.MethodPost, "/upload", nil, "foto", "test.png", samplePNGBytes(t), "")
	if rec.Code != http.StatusUnauthorized {
		t.Fatalf("POST /upload without token expected 401, got %d", rec.Code)
	}

	// 3. Register new user
	rec = doReq(t, router, http.MethodPost, "/auth/register", map[string]any{
		"nama":     "Budi Santoso",
		"email":    "budi@kampus.ac.id",
		"password": "password123",
	}, "")
	if rec.Code != http.StatusCreated {
		t.Fatalf("POST /auth/register expected 201, got %d: %s", rec.Code, rec.Body.String())
	}

	// 4. Duplicate email -> 409
	rec = doReq(t, router, http.MethodPost, "/auth/register", map[string]any{
		"nama":     "Budi Dua",
		"email":    "budi@kampus.ac.id",
		"password": "password123",
	}, "")
	if rec.Code != http.StatusConflict {
		t.Fatalf("duplicate register expected 409, got %d", rec.Code)
	}

	// 5. Login with registered account
	rec = doReq(t, router, http.MethodPost, "/auth/login", map[string]any{
		"email":    "budi@kampus.ac.id",
		"password": "password123",
	}, "")
	if rec.Code != http.StatusOK {
		t.Fatalf("POST /auth/login expected 200, got %d: %s", rec.Code, rec.Body.String())
	}

	var loginResp struct {
		Data struct {
			Token string `json:"token"`
		} `json:"data"`
	}
	if err := json.Unmarshal(rec.Body.Bytes(), &loginResp); err != nil {
		t.Fatalf("unmarshal login: %v", err)
	}
	token := loginResp.Data.Token
	if token == "" {
		t.Fatal("expected non-empty bearer token")
	}

	// 6. POST /upload dengan PNG valid -> 201, file dapat diakses lewat GET /uploads/...
	rec = doMultipartReq(t, router, http.MethodPost, "/upload", nil, "foto", "menu_baru.png", samplePNGBytes(t), token)
	if rec.Code != http.StatusCreated {
		t.Fatalf("POST /upload expected 201, got %d: %s", rec.Code, rec.Body.String())
	}
	var uploadResp struct {
		Data struct {
			FotoURL string `json:"foto_url"`
		} `json:"data"`
	}
	_ = json.Unmarshal(rec.Body.Bytes(), &uploadResp)
	if !strings.HasPrefix(uploadResp.Data.FotoURL, "/uploads/") {
		t.Fatalf("expected foto_url starting with /uploads/, got %q", uploadResp.Data.FotoURL)
	}
	rec = doReq(t, router, http.MethodGet, uploadResp.Data.FotoURL, nil, "")
	if rec.Code != http.StatusOK {
		t.Fatalf("GET uploaded photo %s expected 200, got %d", uploadResp.Data.FotoURL, rec.Code)
	}

	// 7. POST /upload file bukan gambar -> 400
	rec = doMultipartReq(t, router, http.MethodPost, "/upload", nil, "foto", "notes.txt", []byte("bukan gambar"), token)
	if rec.Code != http.StatusBadRequest {
		t.Fatalf("POST /upload non-image expected 400, got %d", rec.Code)
	}

	// 8. Create Menu dengan multipart/form-data (data + foto sekaligus)
	rec = doMultipartReq(t, router, http.MethodPost, "/menus", map[string]string{
		"nama":      "Bakso Spesial",
		"harga":     "16000",
		"kategori":  "Makanan",
		"deskripsi": "Bakso urat kuah kaldu",
		"tersedia":  "true",
	}, "foto", "bakso.png", samplePNGBytes(t), token)
	if rec.Code != http.StatusCreated {
		t.Fatalf("multipart POST /menus expected 201, got %d: %s", rec.Code, rec.Body.String())
	}
	var createMenuResp struct {
		Data struct {
			ID      int64  `json:"id"`
			FotoURL string `json:"foto_url"`
		} `json:"data"`
	}
	_ = json.Unmarshal(rec.Body.Bytes(), &createMenuResp)
	newMenuID := createMenuResp.Data.ID
	if !strings.HasPrefix(createMenuResp.Data.FotoURL, "/uploads/") {
		t.Fatalf("expected multipart created menu foto_url, got %q", createMenuResp.Data.FotoURL)
	}

	// 9. Update Menu (PUT /menus/{id}) via JSON
	rec = doReq(t, router, http.MethodPut, fmt.Sprintf("/menus/%d", newMenuID), map[string]any{
		"harga":    17500,
		"tersedia": false,
	}, token)
	if rec.Code != http.StatusOK {
		t.Fatalf("PUT /menus/%d expected 200, got %d: %s", newMenuID, rec.Code, rec.Body.String())
	}

	// 10. Create Order (POST /orders) using seeded menu ID 1 (15000 x 2 = 30000)
	rec = doReq(t, router, http.MethodPost, "/orders", map[string]any{
		"nama_pemesan": "Budi Santoso",
		"nomor_meja":   5,
		"catatan":      "Pedas sedang",
		"items": []map[string]any{
			{"menu_id": 1, "jumlah": 2},
		},
	}, token)
	if rec.Code != http.StatusCreated {
		t.Fatalf("POST /orders expected 201, got %d: %s", rec.Code, rec.Body.String())
	}
	var orderResp struct {
		Data struct {
			TotalHarga int `json:"total_harga"`
		} `json:"data"`
	}
	_ = json.Unmarshal(rec.Body.Bytes(), &orderResp)
	if orderResp.Data.TotalHarga != 30000 {
		t.Fatalf("expected total_harga 30000, got %d", orderResp.Data.TotalHarga)
	}

	// 11. List Orders (GET /orders)
	rec = doReq(t, router, http.MethodGet, "/orders", nil, token)
	if rec.Code != http.StatusOK {
		t.Fatalf("GET /orders expected 200, got %d", rec.Code)
	}

	// 12. Delete Menu (DELETE /menus/{id})
	rec = doReq(t, router, http.MethodDelete, fmt.Sprintf("/menus/%d", newMenuID), nil, token)
	if rec.Code != http.StatusOK {
		t.Fatalf("DELETE /menus/%d expected 200, got %d", newMenuID, rec.Code)
	}

	// 13. Verify deleted menu returns 404
	rec = doReq(t, router, http.MethodGet, fmt.Sprintf("/menus/%d", newMenuID), nil, "")
	if rec.Code != http.StatusNotFound {
		t.Fatalf("GET deleted menu expected 404, got %d", rec.Code)
	}

	// 14. Logout and confirm token is revoked
	rec = doReq(t, router, http.MethodPost, "/auth/logout", nil, token)
	if rec.Code != http.StatusOK {
		t.Fatalf("POST /auth/logout expected 200, got %d", rec.Code)
	}
	rec = doReq(t, router, http.MethodGet, "/auth/me", nil, token)
	if rec.Code != http.StatusUnauthorized {
		t.Fatalf("GET /auth/me after logout expected 401, got %d", rec.Code)
	}
}
