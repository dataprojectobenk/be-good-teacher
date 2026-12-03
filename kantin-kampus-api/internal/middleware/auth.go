package middleware

import (
	"context"
	"database/sql"
	"encoding/json"
	"net/http"
	"strings"
	"time"

	"kantin-kampus-api/internal/model"
)

type contextKey string

const (
	userContextKey  contextKey = "auth_user"
	tokenContextKey contextKey = "auth_token"
)

// RequireBearer memeriksa header Authorization: Bearer <token> terhadap tabel tokens di SQLite.
func RequireBearer(db *sql.DB, next http.Handler) http.Handler {
	return http.HandlerFunc(func(w http.ResponseWriter, r *http.Request) {
		authHeader := strings.TrimSpace(r.Header.Get("Authorization"))
		if authHeader == "" {
			writeUnauthorized(w, "Header Authorization wajib disertakan (format: Bearer <token>)")
			return
		}

		parts := strings.SplitN(authHeader, " ", 2)
		if len(parts) != 2 || !strings.EqualFold(parts[0], "Bearer") || strings.TrimSpace(parts[1]) == "" {
			writeUnauthorized(w, "Format Authorization tidak valid. Gunakan: Bearer <token>")
			return
		}

		token := strings.TrimSpace(parts[1])

		var user model.User
		var expiresAtStr string
		err := db.QueryRow(`
			SELECT u.id, u.nama, u.email, u.role, u.created_at, t.expires_at
			FROM tokens t
			JOIN users u ON u.id = t.user_id
			WHERE t.token = ?
		`, token).Scan(&user.ID, &user.Nama, &user.Email, &user.Role, &user.CreatedAt, &expiresAtStr)

		if err == sql.ErrNoRows {
			writeUnauthorized(w, "Bearer token tidak dikenali atau sudah logout")
			return
		}
		if err != nil {
			writeServerError(w, "Gagal memverifikasi token")
			return
		}

		expiresAt, err := time.Parse(time.RFC3339, expiresAtStr)
		if err != nil || time.Now().UTC().After(expiresAt) {
			_, _ = db.Exec("DELETE FROM tokens WHERE token = ?", token)
			writeUnauthorized(w, "Bearer token sudah kedaluwarsa, silakan login ulang")
			return
		}

		ctx := context.WithValue(r.Context(), userContextKey, user)
		ctx = context.WithValue(ctx, tokenContextKey, token)
		next.ServeHTTP(w, r.WithContext(ctx))
	})
}

// UserFromContext mengambil data user terautentikasi yang disematkan middleware.
func UserFromContext(ctx context.Context) (model.User, bool) {
	u, ok := ctx.Value(userContextKey).(model.User)
	return u, ok
}

// TokenFromContext mengambil string Bearer token aktif dari context.
func TokenFromContext(ctx context.Context) string {
	t, _ := ctx.Value(tokenContextKey).(string)
	return t
}

func writeUnauthorized(w http.ResponseWriter, msg string) {
	w.Header().Set("Content-Type", "application/json; charset=utf-8")
	w.WriteHeader(http.StatusUnauthorized)
	_ = json.NewEncoder(w).Encode(map[string]any{
		"success": false,
		"message": msg,
	})
}

func writeServerError(w http.ResponseWriter, msg string) {
	w.Header().Set("Content-Type", "application/json; charset=utf-8")
	w.WriteHeader(http.StatusInternalServerError)
	_ = json.NewEncoder(w).Encode(map[string]any{
		"success": false,
		"message": msg,
	})
}
