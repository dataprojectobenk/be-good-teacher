package model

// User merepresentasikan akun pengguna terdaftar di database SQLite.
type User struct {
	ID        int64  `json:"id"`
	Nama      string `json:"nama"`
	Email     string `json:"email"`
	Role      string `json:"role"`
	CreatedAt string `json:"created_at"`
}

// Menu merepresentasikan item makanan/minuman pada katalog KantinKampus.
type Menu struct {
	ID        int64  `json:"id"`
	Nama      string `json:"nama"`
	Harga     int    `json:"harga"`
	Kategori  string `json:"kategori"`
	Deskripsi string `json:"deskripsi"`
	FotoURL   string `json:"foto_url"`
	Tersedia  bool   `json:"tersedia"`
	CreatedAt string `json:"created_at"`
	UpdatedAt string `json:"updated_at"`
}

// OrderItem merepresentasikan rincian item dalam satu pesanan.
type OrderItem struct {
	MenuID int64  `json:"menu_id"`
	Nama   string `json:"nama"`
	Harga  int    `json:"harga"`
	Jumlah int    `json:"jumlah"`
}

// Order merepresentasikan pesanan yang dikirim dari aplikasi Flutter.
type Order struct {
	ID          int64       `json:"id"`
	UserID      int64       `json:"user_id"`
	NamaPemesan string      `json:"nama_pemesan"`
	NomorMeja   int         `json:"nomor_meja"`
	Catatan     string      `json:"catatan"`
	Items       []OrderItem `json:"items"`
	TotalHarga  int         `json:"total_harga"`
	Status      string      `json:"status"`
	CreatedAt   string      `json:"created_at"`
}
