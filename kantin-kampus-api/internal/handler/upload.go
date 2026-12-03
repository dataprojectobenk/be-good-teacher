package handler

import (
	"crypto/rand"
	"encoding/hex"
	"errors"
	"fmt"
	"io"
	"net/http"
	"os"
	"path/filepath"
	"strings"
	"time"
)

const maxUploadBytes = 5 << 20 // 5 MB

var errNoFileField = errors.New("tidak ada file foto yang dikirim")

// UploadHandler menangani unggahan file foto menu secara terpisah via POST /upload.
type UploadHandler struct {
	UploadDir string
}

// Upload menangani POST /upload (dilindungi Bearer token, multipart/form-data field 'foto').
func (h *UploadHandler) Upload(w http.ResponseWriter, r *http.Request) {
	r.Body = http.MaxBytesReader(w, r.Body, maxUploadBytes+1024)
	if err := r.ParseMultipartForm(maxUploadBytes); err != nil {
		writeError(w, http.StatusBadRequest, "Request multipart tidak valid atau ukuran file melebihi 5 MB")
		return
	}

	fotoURL, filename, err := saveUploadedPhoto(r, h.UploadDir)
	if err != nil {
		if errors.Is(err, errNoFileField) {
			writeError(w, http.StatusBadRequest, "Field file 'foto' wajib disertakan pada multipart/form-data")
			return
		}
		writeError(w, http.StatusBadRequest, err.Error())
		return
	}

	scheme := "http"
	if r.TLS != nil {
		scheme = "https"
	}
	fullURL := fmt.Sprintf("%s://%s%s", scheme, r.Host, fotoURL)

	writeSuccess(w, http.StatusCreated, "Foto berhasil diunggah", map[string]string{
		"filename": filename,
		"foto_url": fotoURL,
		"full_url": fullURL,
	})
}

// saveUploadedPhoto membaca field 'foto' (atau fallback 'file'/'image'), memvalidasi tipe gambar, dan menyimpannya ke uploadDir.
func saveUploadedPhoto(r *http.Request, uploadDir string) (string, string, error) {
	if r.MultipartForm == nil {
		return "", "", errNoFileField
	}

	var fileHeaderKey string
	for _, candidate := range []string{"foto", "file", "image"} {
		if files := r.MultipartForm.File[candidate]; len(files) > 0 {
			fileHeaderKey = candidate
			break
		}
	}
	if fileHeaderKey == "" {
		return "", "", errNoFileField
	}

	file, header, err := r.FormFile(fileHeaderKey)
	if err != nil {
		return "", "", fmt.Errorf("gagal membaca file foto: %w", err)
	}
	defer file.Close()

	if header.Size > maxUploadBytes {
		return "", "", errors.New("ukuran file foto maksimal 5 MB")
	}

	// Baca 512 byte pertama untuk mendeteksi MIME type nyata dari isi file.
	head := make([]byte, 512)
	n, err := io.ReadFull(file, head)
	if err != nil && !errors.Is(err, io.EOF) && !errors.Is(err, io.ErrUnexpectedEOF) {
		return "", "", fmt.Errorf("gagal membaca header file: %w", err)
	}
	contentType := http.DetectContentType(head[:n])

	ext, ok := allowedImageExt(contentType, header.Filename)
	if !ok {
		return "", "", fmt.Errorf("format file tidak didukung (%s). Gunakan JPG, PNG, atau WEBP", contentType)
	}

	if err := os.MkdirAll(uploadDir, 0o755); err != nil {
		return "", "", fmt.Errorf("gagal menyiapkan folder uploads: %w", err)
	}

	randBuf := make([]byte, 6)
	_, _ = rand.Read(randBuf)
	filename := fmt.Sprintf("menu_%d_%s%s", time.Now().Unix(), hex.EncodeToString(randBuf), ext)
	dstPath := filepath.Join(uploadDir, filename)

	dst, err := os.Create(dstPath)
	if err != nil {
		return "", "", fmt.Errorf("gagal menyimpan file foto: %w", err)
	}
	defer dst.Close()

	if _, err := dst.Write(head[:n]); err != nil {
		return "", "", fmt.Errorf("gagal menulis file foto: %w", err)
	}
	if _, err := io.Copy(dst, file); err != nil {
		return "", "", fmt.Errorf("gagal menyalin sisa file foto: %w", err)
	}

	return "/uploads/" + filename, filename, nil
}

func allowedImageExt(contentType, origFilename string) (string, bool) {
	switch contentType {
	case "image/jpeg":
		return ".jpg", true
	case "image/png":
		return ".png", true
	case "image/webp":
		return ".webp", true
	case "image/gif":
		return ".gif", true
	}
	// Fallback ringan bila browser mengirim octet-stream dengan ekstensi gambar valid.
	ext := strings.ToLower(filepath.Ext(origFilename))
	switch ext {
	case ".jpg", ".jpeg", ".png", ".webp":
		return ext, true
	default:
		return "", false
	}
}
