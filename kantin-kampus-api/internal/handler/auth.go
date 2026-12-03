package handler

import (
	"crypto/rand"
	"database/sql"
	"encoding/hex"
	"encoding/json"
	"net/http"
	"strings"
	"time"

	"golang.org/x/crypto/bcrypt"

	"kantin-kampus-api/internal/config"
	"kantin-kampus-api/internal/middleware"
	"kantin-kampus-api/internal/model"
)

// AuthHandler menangani registrasi, login, profil user, dan logout.
type AuthHandler struct {
	DB  *sql.DB
	Cfg config.Config
}

type registerRequest struct {
	Nama     string `json:"nama"`
	Email    string `json:"email"`
	Password string `json:"password"`
}

type loginRequest struct {
	Email    string `json:"email"`
	Password string `json:"password"`
}

type authPayload struct {
	Token     string     `json:"token"`
	TokenType string     `json:"token_type"`
	ExpiresAt string     `json:"expires_at"`
	User      model.User `json:"user"`
}

// Register menangani POST /auth/register.
func (h *AuthHandler) Register(w http.ResponseWriter, r *http.Request) {
	var req registerRequest
	if err := json.NewDecoder(r.Body).Decode(&req); err != nil {
		writeError(w, http.StatusBadRequest, "Format JSON body tidak valid")
		return
	}

	req.Nama = strings.TrimSpace(req.Nama)
	req.Email = strings.ToLower(strings.TrimSpace(req.Email))
	if req.Nama == "" {
		writeError(w, http.StatusBadRequest, "Field 'nama' wajib diisi")
		return
	}
	if req.Email == "" || !strings.Contains(req.Email, "@") {
		writeError(w, http.StatusBadRequest, "Field 'email' wajib valid")
		return
	}
	if len(req.Password) < 6 {
		writeError(w, http.StatusBadRequest, "Password minimal 6 karakter")
		return
	}

	var existingID int64
	err := h.DB.QueryRow("SELECT id FROM users WHERE email = ?", req.Email).Scan(&existingID)
	if err == nil {
		writeError(w, http.StatusConflict, "Email sudah terdaftar, silakan gunakan email lain atau login")
		return
	}
	if err != sql.ErrNoRows {
		writeError(w, http.StatusInternalServerError, "Gagal memeriksa ketersediaan email")
		return
	}

	hash, err := bcrypt.GenerateFromPassword([]byte(req.Password), bcrypt.DefaultCost)
	if err != nil {
		writeError(w, http.StatusInternalServerError, "Gagal memproses kata sandi")
		return
	}

	now := time.Now().UTC().Format(time.RFC3339)
	res, err := h.DB.Exec(
		`INSERT INTO users (nama, email, password_hash, role, created_at) VALUES (?, ?, ?, 'mahasiswa', ?)`,
		req.Nama, req.Email, string(hash), now,
	)
	if err != nil {
		writeError(w, http.StatusInternalServerError, "Gagal menyimpan akun baru")
		return
	}

	userID, _ := res.LastInsertId()
	user := model.User{
		ID:        userID,
		Nama:      req.Nama,
		Email:     req.Email,
		Role:      "mahasiswa",
		CreatedAt: now,
	}

	token, expiresAt, err := h.issueToken(user.ID)
	if err != nil {
		writeError(w, http.StatusInternalServerError, "Akun dibuat, tetapi gagal membuat token sesi")
		return
	}

	writeSuccess(w, http.StatusCreated, "Registrasi berhasil", authPayload{
		Token:     token,
		TokenType: "Bearer",
		ExpiresAt: expiresAt,
		User:      user,
	})
}

// Login menangani POST /auth/login.
func (h *AuthHandler) Login(w http.ResponseWriter, r *http.Request) {
	var req loginRequest
	if err := json.NewDecoder(r.Body).Decode(&req); err != nil {
		writeError(w, http.StatusBadRequest, "Format JSON body tidak valid")
		return
	}

	email := strings.ToLower(strings.TrimSpace(req.Email))
	if email == "" || req.Password == "" {
		writeError(w, http.StatusBadRequest, "Email dan password wajib diisi")
		return
	}

	var user model.User
	var passwordHash string
	err := h.DB.QueryRow(
		`SELECT id, nama, email, password_hash, role, created_at FROM users WHERE email = ?`,
		email,
	).Scan(&user.ID, &user.Nama, &user.Email, &passwordHash, &user.Role, &user.CreatedAt)

	if err == sql.ErrNoRows {
		writeError(w, http.StatusUnauthorized, "Email atau password salah")
		return
	}
	if err != nil {
		writeError(w, http.StatusInternalServerError, "Gagal memeriksa data pengguna")
		return
	}

	if err := bcrypt.CompareHashAndPassword([]byte(passwordHash), []byte(req.Password)); err != nil {
		writeError(w, http.StatusUnauthorized, "Email atau password salah")
		return
	}

	token, expiresAt, err := h.issueToken(user.ID)
	if err != nil {
		writeError(w, http.StatusInternalServerError, "Gagal membuat Bearer token")
		return
	}

	writeSuccess(w, http.StatusOK, "Login berhasil", authPayload{
		Token:     token,
		TokenType: "Bearer",
		ExpiresAt: expiresAt,
		User:      user,
	})
}

// Me menangani GET /auth/me (dilindungi Bearer token).
func (h *AuthHandler) Me(w http.ResponseWriter, r *http.Request) {
	user, ok := middleware.UserFromContext(r.Context())
	if !ok {
		writeError(w, http.StatusUnauthorized, "Pengguna tidak terautentikasi")
		return
	}
	writeSuccess(w, http.StatusOK, "Profil pengguna aktif", user)
}

// Logout menangani POST /auth/logout (mencabut Bearer token aktif).
func (h *AuthHandler) Logout(w http.ResponseWriter, r *http.Request) {
	token := middleware.TokenFromContext(r.Context())
	if token == "" {
		writeError(w, http.StatusUnauthorized, "Token tidak ditemukan")
		return
	}
	if _, err := h.DB.Exec("DELETE FROM tokens WHERE token = ?", token); err != nil {
		writeError(w, http.StatusInternalServerError, "Gagal memproses logout")
		return
	}
	writeSuccess(w, http.StatusOK, "Logout berhasil, token telah dicabut", nil)
}

func (h *AuthHandler) issueToken(userID int64) (string, string, error) {
	buf := make([]byte, 32)
	if _, err := rand.Read(buf); err != nil {
		return "", "", err
	}
	token := hex.EncodeToString(buf)
	now := time.Now().UTC()
	expiresAt := now.Add(h.Cfg.TokenTTL).Format(time.RFC3339)

	_, err := h.DB.Exec(
		`INSERT INTO tokens (token, user_id, expires_at, created_at) VALUES (?, ?, ?, ?)`,
		token, userID, expiresAt, now.Format(time.RFC3339),
	)
	if err != nil {
		return "", "", err
	}
	return token, expiresAt, nil
}
