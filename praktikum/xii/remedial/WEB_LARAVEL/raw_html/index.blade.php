{{-- praktikum/xii/remedial/WEB_LARAVEL/raw_html/index.blade.php --}}
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Daftar Vitamin - Apotek FarmaMedika</title>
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
            padding: 30px 20px;
        }
        .container {
            max-width: 920px;
            margin: 0 auto;
        }
        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 20px;
            background: #ffffff;
            padding: 22px 28px;
            border-radius: 10px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 2px 8px rgba(0,0,0,0.03);
        }
        .header-title h2 {
            color: #166534;
            font-size: 22px;
            margin-bottom: 4px;
        }
        .header-title p {
            color: #15803d;
            font-size: 13.5px;
        }
        .btn-add {
            background-color: #166534;
            color: #ffffff;
            text-decoration: none;
            padding: 10px 18px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            transition: background-color 0.2s;
            display: inline-block;
        }
        .btn-add:hover {
            background-color: #14532d;
        }
        .alert-success {
            background-color: #ecfdf5;
            color: #065f46;
            border: 1px solid #a7f3d0;
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 13.5px;
            margin-bottom: 18px;
        }
        .summary-card {
            background: #ffffff;
            padding: 18px 22px;
            border-radius: 8px;
            border: 1px solid #e2e8f0;
            margin-bottom: 20px;
            display: flex;
            justify-content: space-between;
            align-items: center;
        }
        .summary-card h4 {
            color: #64748b;
            font-size: 13px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        .summary-card .value {
            font-size: 22px;
            font-weight: 700;
            color: #166534;
        }
        .table-responsive {
            background: #ffffff;
            border-radius: 10px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 2px 8px rgba(0,0,0,0.03);
            overflow: hidden;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            text-align: left;
        }
        thead {
            background-color: #f1f5f9;
        }
        th {
            padding: 14px 18px;
            font-size: 13px;
            font-weight: 700;
            color: #334155;
            border-bottom: 2px solid #cbd5e1;
        }
        td {
            padding: 14px 18px;
            font-size: 13.5px;
            color: #1e293b;
            border-bottom: 1px solid #f1f5f9;
            vertical-align: middle;
        }
        tbody tr:hover {
            background-color: #f8fafc;
        }
        .badge {
            display: inline-block;
            padding: 4px 10px;
            border-radius: 15px;
            font-size: 12px;
            font-weight: 600;
            background-color: #dcfce7;
            color: #166534;
        }
        .btn-delete {
            color: #dc2626;
            background: none;
            border: none;
            font-weight: 600;
            font-size: 13px;
            cursor: pointer;
            padding: 0;
        }
        .btn-delete:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>

    <div class="container">
        <div class="header-section">
            <div class="header-title">
                <h2>Daftar Vitamin & Suplemen</h2>
                <p>Pengelolaan data stok vitamin Apotek FarmaMedika</p>
            </div>
            <a href="/vitamin/tambah" class="btn-add">+ Tambah Vitamin</a>
        </div>

        <!-- Tampilkan pesan sukses dari session di sini jika ada -->
        <!-- Contoh: <div class="alert-success">Data vitamin berhasil ditambahkan !</div> -->

        <div class="summary-card">
            <h4>Total Item Vitamin Terdaftar</h4>
            <div class="value">0 Item</div>
        </div>

        <div class="table-responsive">
            <table>
                <thead>
                    <tr>
                        <th>No</th>
                        <th>Nama Vitamin</th>
                        <th>Jenis</th>
                        <th>Stok</th>
                        <th>Aksi</th>
                    </tr>
                </thead>
                <tbody>
                    <tr>
                        <td>1</td>
                        <td><strong>Vitamin C 500mg Tablet</strong></td>
                        <td><span class="badge">Vitamin</span></td>
                        <td>120</td>
                        <td>
                            <form action="/vitamin/hapus/1" method="POST" onsubmit="return confirm('Apakah Anda yakin ingin menghapus data vitamin ini?')">
                                <button type="submit" class="btn-delete">Hapus</button>
                            </form>
                        </td>
                    </tr>
                    <tr>
                        <td>2</td>
                        <td><strong>Zinc 20mg Kaplet</strong></td>
                        <td><span class="badge">Mineral</span></td>
                        <td>75</td>
                        <td>
                            <form action="/vitamin/hapus/2" method="POST" onsubmit="return confirm('Apakah Anda yakin ingin menghapus data vitamin ini?')">
                                <button type="submit" class="btn-delete">Hapus</button>
                            </form>
                        </td>
                    </tr>
                </tbody>
            </table>
        </div>
    </div>

</body>
</html>
