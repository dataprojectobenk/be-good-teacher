package handler

import (
	"database/sql"
	"encoding/json"
	"errors"
	"net/http"
	"strconv"
	"strings"
	"time"

	"kantin-kampus-api/internal/model"
)

// MenuHandler menangani operasi CRUD data menu KantinKampus (termasuk dukungan foto).
type MenuHandler struct {
	DB        *sql.DB
	UploadDir string
}

type menuRequest struct {
	Nama      string `json:"nama"`
	Harga     int    `json:"harga"`
	Kategori  string `json:"kategori"`
	Deskripsi string `json:"deskripsi"`
	FotoURL   string `json:"foto_url"`
	Tersedia  *bool  `json:"tersedia"`
}

// List menangani GET /menus (mendukung query ?kategori=..., ?search=..., ?tersedia=true/false).
func (h *MenuHandler) List(w http.ResponseWriter, r *http.Request) {
	query := "SELECT id, nama, harga, kategori, deskripsi, foto_url, tersedia, created_at, updated_at FROM menus WHERE 1=1"
	var args []any

	if kat := strings.TrimSpace(r.URL.Query().Get("kategori")); kat != "" {
		query += " AND LOWER(kategori) = LOWER(?)"
		args = append(args, kat)
	}
	if search := strings.TrimSpace(r.URL.Query().Get("search")); search != "" {
		query += " AND LOWER(nama) LIKE LOWER(?)"
		args = append(args, "%"+search+"%")
	}
	if tersediaParam := strings.TrimSpace(r.URL.Query().Get("tersedia")); tersediaParam != "" {
		if tersediaParam == "true" || tersediaParam == "1" {
			query += " AND tersedia = 1"
		} else if tersediaParam == "false" || tersediaParam == "0" {
			query += " AND tersedia = 0"
		}
	}
	query += " ORDER BY id ASC"

	rows, err := h.DB.Query(query, args...)
	if err != nil {
		writeError(w, http.StatusInternalServerError, "Gagal mengambil daftar menu")
		return
	}
	defer rows.Close()

	menus := make([]model.Menu, 0)
	for rows.Next() {
		var m model.Menu
		var tersediaInt int
		if err := rows.Scan(&m.ID, &m.Nama, &m.Harga, &m.Kategori, &m.Deskripsi, &m.FotoURL, &tersediaInt, &m.CreatedAt, &m.UpdatedAt); err != nil {
			writeError(w, http.StatusInternalServerError, "Gagal membaca baris menu")
			return
		}
		m.Tersedia = tersediaInt == 1
		menus = append(menus, m)
	}

	writeSuccess(w, http.StatusOK, "Daftar menu berhasil diambil", menus)
}

// GetByID menangani GET /menus/{id}.
func (h *MenuHandler) GetByID(w http.ResponseWriter, r *http.Request) {
	id, ok := parseIDParam(w, r)
	if !ok {
		return
	}

	m, err := h.findMenuByID(id)
	if err == sql.ErrNoRows {
		writeError(w, http.StatusNotFound, "Menu tidak ditemukan")
		return
	}
	if err != nil {
		writeError(w, http.StatusInternalServerError, "Gagal mengambil detail menu")
		return
	}

	writeSuccess(w, http.StatusOK, "Detail menu berhasil diambil", m)
}

// Create menangani POST /menus (mendukung application/json dan multipart/form-data dengan upload foto).
func (h *MenuHandler) Create(w http.ResponseWriter, r *http.Request) {
	req, err := h.parseMenuInput(w, r)
	if err != nil {
		writeError(w, http.StatusBadRequest, err.Error())
		return
	}

	if req.Nama == "" {
		writeError(w, http.StatusBadRequest, "Field 'nama' wajib diisi")
		return
	}
	if req.Harga <= 0 {
		writeError(w, http.StatusBadRequest, "Field 'harga' harus lebih besar dari 0")
		return
	}
	if req.Kategori == "" {
		req.Kategori = "Makanan"
	}

	tersedia := true
	if req.Tersedia != nil {
		tersedia = *req.Tersedia
	}
	tersediaInt := 0
	if tersedia {
		tersediaInt = 1
	}

	now := time.Now().UTC().Format(time.RFC3339)
	res, err := h.DB.Exec(
		`INSERT INTO menus (nama, harga, kategori, deskripsi, foto_url, tersedia, created_at, updated_at) VALUES (?, ?, ?, ?, ?, ?, ?, ?)`,
		req.Nama, req.Harga, req.Kategori, req.Deskripsi, req.FotoURL, tersediaInt, now, now,
	)
	if err != nil {
		writeError(w, http.StatusInternalServerError, "Gagal menambahkan menu baru")
		return
	}

	id, _ := res.LastInsertId()
	created, _ := h.findMenuByID(id)
	writeSuccess(w, http.StatusCreated, "Menu berhasil ditambahkan", created)
}

// Update menangani PUT /menus/{id} (mendukung application/json dan multipart/form-data dengan upload foto).
func (h *MenuHandler) Update(w http.ResponseWriter, r *http.Request) {
	id, ok := parseIDParam(w, r)
	if !ok {
		return
	}

	existing, err := h.findMenuByID(id)
	if err == sql.ErrNoRows {
		writeError(w, http.StatusNotFound, "Menu tidak ditemukan")
		return
	}
	if err != nil {
		writeError(w, http.StatusInternalServerError, "Gagal memeriksa data menu")
		return
	}

	req, err := h.parseMenuInput(w, r)
	if err != nil {
		writeError(w, http.StatusBadRequest, err.Error())
		return
	}

	if req.Nama != "" {
		existing.Nama = req.Nama
	}
	if req.Harga > 0 {
		existing.Harga = req.Harga
	} else if req.Harga < 0 {
		writeError(w, http.StatusBadRequest, "Field 'harga' tidak boleh bernilai negatif")
		return
	}
	if req.Kategori != "" {
		existing.Kategori = req.Kategori
	}
	if req.Deskripsi != "" {
		existing.Deskripsi = req.Deskripsi
	}
	if req.FotoURL != "" {
		existing.FotoURL = req.FotoURL
	}
	if req.Tersedia != nil {
		existing.Tersedia = *req.Tersedia
	}

	tersediaInt := 0
	if existing.Tersedia {
		tersediaInt = 1
	}
	now := time.Now().UTC().Format(time.RFC3339)

	_, err = h.DB.Exec(
		`UPDATE menus SET nama = ?, harga = ?, kategori = ?, deskripsi = ?, foto_url = ?, tersedia = ?, updated_at = ? WHERE id = ?`,
		existing.Nama, existing.Harga, existing.Kategori, existing.Deskripsi, existing.FotoURL, tersediaInt, now, id,
	)
	if err != nil {
		writeError(w, http.StatusInternalServerError, "Gagal memperbarui menu")
		return
	}

	updated, _ := h.findMenuByID(id)
	writeSuccess(w, http.StatusOK, "Menu berhasil diperbarui", updated)
}

// Delete menangani DELETE /menus/{id} (dilindungi Bearer token).
func (h *MenuHandler) Delete(w http.ResponseWriter, r *http.Request) {
	id, ok := parseIDParam(w, r)
	if !ok {
		return
	}

	res, err := h.DB.Exec("DELETE FROM menus WHERE id = ?", id)
	if err != nil {
		writeError(w, http.StatusInternalServerError, "Gagal menghapus menu")
		return
	}

	affected, _ := res.RowsAffected()
	if affected == 0 {
		writeError(w, http.StatusNotFound, "Menu tidak ditemukan")
		return
	}

	writeSuccess(w, http.StatusOK, "Menu berhasil dihapus", map[string]int64{"deleted_id": id})
}

func (h *MenuHandler) parseMenuInput(w http.ResponseWriter, r *http.Request) (menuRequest, error) {
	contentType := strings.ToLower(r.Header.Get("Content-Type"))
	if strings.HasPrefix(contentType, "multipart/form-data") {
		r.Body = http.MaxBytesReader(w, r.Body, maxUploadBytes+64*1024)
		if err := r.ParseMultipartForm(maxUploadBytes); err != nil {
			return menuRequest{}, errors.New("format multipart/form-data tidak valid atau file melebihi 5 MB")
		}

		req := menuRequest{
			Nama:      strings.TrimSpace(r.FormValue("nama")),
			Kategori:  strings.TrimSpace(r.FormValue("kategori")),
			Deskripsi: strings.TrimSpace(r.FormValue("deskripsi")),
			FotoURL:   strings.TrimSpace(r.FormValue("foto_url")),
		}

		if rawHarga := strings.TrimSpace(r.FormValue("harga")); rawHarga != "" {
			harga, err := strconv.Atoi(rawHarga)
			if err != nil {
				return menuRequest{}, errors.New("field 'harga' harus berupa angka bulat")
			}
			req.Harga = harga
		}

		if rawTersedia := strings.TrimSpace(r.FormValue("tersedia")); rawTersedia != "" {
			val := rawTersedia == "true" || rawTersedia == "1"
			req.Tersedia = &val
		}

		fotoURL, _, err := saveUploadedPhoto(r, h.UploadDir)
		if err == nil {
			req.FotoURL = fotoURL
		} else if !errors.Is(err, errNoFileField) {
			return menuRequest{}, err
		}

		return req, nil
	}

	var req menuRequest
	if err := json.NewDecoder(r.Body).Decode(&req); err != nil {
		return menuRequest{}, errors.New("format JSON body tidak valid")
	}
	req.Nama = strings.TrimSpace(req.Nama)
	req.Kategori = strings.TrimSpace(req.Kategori)
	req.Deskripsi = strings.TrimSpace(req.Deskripsi)
	req.FotoURL = strings.TrimSpace(req.FotoURL)
	return req, nil
}

func (h *MenuHandler) findMenuByID(id int64) (model.Menu, error) {
	var m model.Menu
	var tersediaInt int
	err := h.DB.QueryRow(
		`SELECT id, nama, harga, kategori, deskripsi, foto_url, tersedia, created_at, updated_at FROM menus WHERE id = ?`,
		id,
	).Scan(&m.ID, &m.Nama, &m.Harga, &m.Kategori, &m.Deskripsi, &m.FotoURL, &tersediaInt, &m.CreatedAt, &m.UpdatedAt)
	if err != nil {
		return model.Menu{}, err
	}
	m.Tersedia = tersediaInt == 1
	return m, nil
}

func parseIDParam(w http.ResponseWriter, r *http.Request) (int64, bool) {
	rawID := r.PathValue("id")
	id, err := strconv.ParseInt(rawID, 10, 64)
	if err != nil || id <= 0 {
		writeError(w, http.StatusBadRequest, "Parameter ID tidak valid")
		return 0, false
	}
	return id, true
}
