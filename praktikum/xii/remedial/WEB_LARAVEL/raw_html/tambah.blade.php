{{-- praktikum/xii/remedial/WEB_LARAVEL/raw_html/tambah.blade.php --}}
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Tambah Vitamin - Apotek FarmaMedika</title>
    <style>
        * {
            box-sizing: border-box;
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        body {
            background-color: #f8fafc;
            color: #1e293b;
            padding: 40px 20px;
        }
        .form-card {
            max-width: 500px;
            margin: 0 auto;
            background: #ffffff;
            padding: 32px;
            border-radius: 12px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 4px 16px rgba(0,0,0,0.04);
        }
        .form-header {
            margin-bottom: 22px;
            border-bottom: 1px solid #f1f5f9;
            padding-bottom: 14px;
        }
        .form-header h2 {
            color: #166534;
            font-size: 21px;
            margin-bottom: 4px;
        }
        .form-header p {
            color: #64748b;
            font-size: 13px;
        }
        .alert-error {
            background-color: #fef2f2;
            color: #991b1b;
            border: 1px solid #fecaca;
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 13px;
            margin-bottom: 18px;
        }
        .form-group {
            margin-bottom: 18px;
        }
        .form-group label {
            display: block;
            margin-bottom: 7px;
            font-size: 13px;
            font-weight: 600;
            color: #166534;
        }
        .form-control {
            width: 100%;
            padding: 10px 14px;
            border: 1.5px solid #cbd5e1;
            border-radius: 6px;
            font-size: 14px;
            outline: none;
            transition: border-color 0.2s;
        }
        .form-control:focus {
            border-color: #16a34a;
        }
        .btn-group {
            display: flex;
            gap: 12px;
            margin-top: 24px;
        }
        .btn-save {
            flex: 2;
            padding: 11px;
            background-color: #166534;
            color: #ffffff;
            border: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            cursor: pointer;
            transition: background-color 0.2s;
        }
        .btn-save:hover {
            background-color: #14532d;
        }
        .btn-back {
            flex: 1;
            padding: 11px;
            background-color: #f1f5f9;
            color: #475569;
            text-align: center;
            text-decoration: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            transition: background-color 0.2s;
        }
        .btn-back:hover {
            background-color: #e2e8f0;
        }
    </style>
</head>
<body>

    <div class="form-card">
        <div class="form-header">
            <h2>Tambah Data Vitamin</h2>
            <p>Isi data vitamin baru yang tersedia di Apotek FarmaMedika</p>
        </div>

        <!-- Tampilkan pesan error validasi di sini jika ada -->

        <form action="/vitamin/simpan" method="POST">
            <div class="form-group">
                <label>Nama Vitamin</label>
                <input type="text" name="nama_vitamin" class="form-control" placeholder="Contoh: Vitamin E 400 IU">
            </div>

            <div class="form-group">
                <label>Jenis</label>
                <select name="jenis" class="form-control">
                    <option value="">-- Pilih Jenis --</option>
                    <option value="Vitamin">Vitamin</option>
                    <option value="Mineral">Mineral</option>
                    <option value="Herbal">Herbal</option>
                </select>
            </div>

            <div class="form-group">
                <label>Stok</label>
                <input type="number" name="stok" class="form-control" placeholder="Contoh: 50">
            </div>

            <div class="btn-group">
                <button type="submit" class="btn-save">Simpan Data</button>
                <a href="/vitamin" class="btn-back">Batal</a>
            </div>
        </form>
    </div>

</body>
</html>
