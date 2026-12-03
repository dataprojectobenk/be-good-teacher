package handler

import (
	"encoding/json"
	"net/http"
)

// APIError membungkus pesan kesalahan JSON yang konsisten untuk klien Flutter.
type APIError struct {
	Success bool   `json:"success"`
	Message string `json:"message"`
}

// APIResponse membungkus respons sukses JSON yang konsisten.
type APIResponse struct {
	Success bool   `json:"success"`
	Message string `json:"message,omitempty"`
	Data    any    `json:"data,omitempty"`
}

func writeJSON(w http.ResponseWriter, status int, payload any) {
	w.Header().Set("Content-Type", "application/json; charset=utf-8")
	w.WriteHeader(status)
	_ = json.NewEncoder(w).Encode(payload)
}

func writeSuccess(w http.ResponseWriter, status int, message string, data any) {
	writeJSON(w, status, APIResponse{
		Success: true,
		Message: message,
		Data:    data,
	})
}

func writeError(w http.ResponseWriter, status int, message string) {
	writeJSON(w, status, APIError{
		Success: false,
		Message: message,
	})
}
