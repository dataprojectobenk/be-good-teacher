package handler

import (
	"database/sql"
	"encoding/json"
	"fmt"
	"net/http"
	"strings"
	"time"

	"kantin-kampus-api/internal/middleware"
	"kantin-kampus-api/internal/model"
)

// OrderHandler menangani pembuatan dan riwayat pesanan KantinKampus (terlindungi Bearer token).
type OrderHandler struct {
	DB *sql.DB
}

type orderItemInput struct {
	MenuID int64  `json:"menu_id"`
	Nama   string `json:"nama"`
	Harga  int    `json:"harga"`
	Jumlah int    `json:"jumlah"`
}

type createOrderRequest struct {
	NamaPemesan string           `json:"nama_pemesan"`
	NomorMeja   int              `json:"nomor_meja"`
	Catatan     string           `json:"catatan"`
	Items       []orderItemInput `json:"items"`
}

// List menangani GET /orders (mengembalikan pesanan milik user terautentikasi).
func (h *OrderHandler) List(w http.ResponseWriter, r *http.Request) {
	user, ok := middleware.UserFromContext(r.Context())
	if !ok {
		writeError(w, http.StatusUnauthorized, "Pengguna tidak terautentikasi")
		return
	}

	rows, err := h.DB.Query(
		`SELECT id, user_id, nama_pemesan, nomor_meja, catatan, items_json, total_harga, status, created_at
		 FROM orders WHERE user_id = ? ORDER BY id DESC`,
		user.ID,
	)
	if err != nil {
		writeError(w, http.StatusInternalServerError, "Gagal mengambil riwayat pesanan")
		return
	}
	defer rows.Close()

	orders := make([]model.Order, 0)
	for rows.Next() {
		var o model.Order
		var itemsJSON string
		if err := rows.Scan(&o.ID, &o.UserID, &o.NamaPemesan, &o.NomorMeja, &o.Catatan, &itemsJSON, &o.TotalHarga, &o.Status, &o.CreatedAt); err != nil {
			writeError(w, http.StatusInternalServerError, "Gagal membaca data pesanan")
			return
		}
		_ = json.Unmarshal([]byte(itemsJSON), &o.Items)
		orders = append(orders, o)
	}

	writeSuccess(w, http.StatusOK, "Riwayat pesanan berhasil diambil", orders)
}

// Create menangani POST /orders (membuat pesanan baru dan menyimpannya ke SQLite).
func (h *OrderHandler) Create(w http.ResponseWriter, r *http.Request) {
	user, ok := middleware.UserFromContext(r.Context())
	if !ok {
		writeError(w, http.StatusUnauthorized, "Pengguna tidak terautentikasi")
		return
	}

	var req createOrderRequest
	if err := json.NewDecoder(r.Body).Decode(&req); err != nil {
		writeError(w, http.StatusBadRequest, "Format JSON body tidak valid")
		return
	}

	req.NamaPemesan = strings.TrimSpace(req.NamaPemesan)
	if req.NamaPemesan == "" {
		req.NamaPemesan = user.Nama
	}
	if req.NomorMeja <= 0 {
		writeError(w, http.StatusBadRequest, "Field 'nomor_meja' wajib berupa angka positif")
		return
	}
	if len(req.Items) == 0 {
		writeError(w, http.StatusBadRequest, "Minimal harus ada 1 item dalam pesanan")
		return
	}

	resolvedItems := make([]model.OrderItem, 0, len(req.Items))
	totalHarga := 0

	for _, item := range req.Items {
		if item.Jumlah <= 0 {
			writeError(w, http.StatusBadRequest, "Jumlah tiap item harus minimal 1")
			return
		}

		// Jika menu_id dikirim, ambil nama & harga otoritatif dari tabel menus.
		if item.MenuID > 0 {
			var nama string
			var harga, tersedia int
			err := h.DB.QueryRow("SELECT nama, harga, tersedia FROM menus WHERE id = ?", item.MenuID).Scan(&nama, &harga, &tersedia)
			if err == sql.ErrNoRows {
				writeError(w, http.StatusNotFound, fmt.Sprintf("Menu dengan id %d tidak ditemukan", item.MenuID))
				return
			}
			if err != nil {
				writeError(w, http.StatusInternalServerError, "Gagal memvalidasi menu")
				return
			}
			if tersedia == 0 {
				writeError(w, http.StatusBadRequest, fmt.Sprintf("Menu '%s' sedang habis", nama))
				return
			}
			resolvedItems = append(resolvedItems, model.OrderItem{
				MenuID: item.MenuID,
				Nama:   nama,
				Harga:  harga,
				Jumlah: item.Jumlah,
			})
			totalHarga += harga * item.Jumlah
			continue
		}

		// Fallback jika siswa mengirim item manual tanpa menu_id pada latihan dasar.
		nama := strings.TrimSpace(item.Nama)
		if nama == "" || item.Harga <= 0 {
			writeError(w, http.StatusBadRequest, "Setiap item wajib memiliki 'menu_id' valid atau 'nama' dan 'harga'")
			return
		}
		resolvedItems = append(resolvedItems, model.OrderItem{
			MenuID: 0,
			Nama:   nama,
			Harga:  item.Harga,
			Jumlah: item.Jumlah,
		})
		totalHarga += item.Harga * item.Jumlah
	}

	itemsBytes, err := json.Marshal(resolvedItems)
	if err != nil {
		writeError(w, http.StatusInternalServerError, "Gagal mengolah item pesanan")
		return
	}

	now := time.Now().UTC().Format(time.RFC3339)
	res, err := h.DB.Exec(
		`INSERT INTO orders (user_id, nama_pemesan, nomor_meja, catatan, items_json, total_harga, status, created_at)
		 VALUES (?, ?, ?, ?, ?, ?, 'diproses', ?)`,
		user.ID, req.NamaPemesan, req.NomorMeja, strings.TrimSpace(req.Catatan), string(itemsBytes), totalHarga, now,
	)
	if err != nil {
		writeError(w, http.StatusInternalServerError, "Gagal menyimpan pesanan")
		return
	}

	orderID, _ := res.LastInsertId()
	order := model.Order{
		ID:          orderID,
		UserID:      user.ID,
		NamaPemesan: req.NamaPemesan,
		NomorMeja:   req.NomorMeja,
		Catatan:     strings.TrimSpace(req.Catatan),
		Items:       resolvedItems,
		TotalHarga:  totalHarga,
		Status:      "diproses",
		CreatedAt:   now,
	}

	writeSuccess(w, http.StatusCreated, "Pesanan berhasil dibuat", order)
}
