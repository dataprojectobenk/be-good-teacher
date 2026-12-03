package assets

import "embed"

// DummyPhotos menyematkan foto menu dummy ke dalam binary agar .exe dapat dibagikan mandiri.
//
//go:embed dummy_photos/*.png
var DummyPhotos embed.FS
