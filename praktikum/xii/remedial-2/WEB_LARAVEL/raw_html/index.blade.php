{{-- praktikum/xii/remedial-2/WEB_LARAVEL/raw_html/index.blade.php --}}
<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Daftar Pengiriman Paket - Ekspedisi KilatExpress</title>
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
            max-width: 1020px;
            margin: 0 auto;
        }
        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 22px;
            background: #ffffff;
            padding: 22px 28px;
            border-radius: 10px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 2px 8px rgba(0,0,0,0.03);
        }
        .header-title h2 {
            color: #1d4ed8;
            font-size: 22px;
            margin-bottom: 4px;
        }
        .header-title p {
            color: #2563eb;
            font-size: 13.5px;
        }
        .btn-add {
            background-color: #1d4ed8;
            color: #ffffff;
            text-decoration: none;
            padding: 10px 18px;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 600;
            display: inline-block;
        }
        .btn-add:hover {
            background-color: #1e40af;
        }
        .alert-success {
            padding: 12px 16px;
            border-radius: 8px;
            font-size: 13.5px;
            margin-bottom: 20px;
            background-color: #dcfce7;
            color: #166534;
            border: 1px solid #bbf7d0;
        }
        .summary-cards {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(220px, 1fr));
            gap: 16px;
            margin-bottom: 22px;
        }
        .card-stat {
            background: #ffffff;
            padding: 18px 20px;
            border-radius: 8px;
            border: 1px solid #e2e8f0;
        }
        .card-stat h4 {
            color: #64748b;
            font-size: 12px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
            margin-bottom: 6px;
        }
        .card-stat .value {
            font-size: 22px;
            font-weight: 700;
            color: #1d4ed8;
        }
        .table-responsive {
            background: #ffffff;
            border-radius: 10px;
            border: 1px solid #e2e8f0;
            box-shadow: 0 2px 8px rgba(0,0,0,0.03);
            overflow-x: auto;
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
            padding: 13px 16px;
            font-size: 13px;
            font-weight: 700;
            color: #334155;
            border-bottom: 2px solid #cbd5e1;
        }
        td {
            padding: 13px 16px;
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
        }
        .badge-diproses {
            background-color: #fef9c3;
            color: #854d0e;
            border: 1px solid #fde047;
        }
        .badge-terkirim {
            background-color: #dcfce7;
            color: #166534;
            border: 1px solid #bbf7d0;
        }
        .btn-delete {
            background-color: #fee2e2;
            color: #dc2626;
            border: 1px solid #fecaca;
            padding: 5px 12px;
            border-radius: 5px;
            font-size: 12.5px;
            font-weight: 600;
            cursor: pointer;
        }
        .btn-delete:hover {
            background-color: #fecaca;
        }
    </style>
</head>
<body>

    <div class="container">
        <div class="header-section">
            <div class="header-title">
                <h2>Daftar Pengiriman Paket</h2>
                <p>Buku Antrean Logistik — Ekspedisi KilatExpress</p>
            </div>
            <!-- Arahkan href ke route tambah paket -->
            <a href="/paket/tambah" class="btn-add">+ Catat Paket Baru</a>
        </div>

        <!-- Tampilkan alert ini hanya jika ada session('success') -->
        <div class="alert-success">
            Pesan notifikasi sukses ditampilkan di sini.
        </div>

        <div class="summary-cards">
            <div class="card-stat">
                <h4>Total Data Paket</h4>
                <div class="value">0 Paket</div>
            </div>
            <div class="card-stat">
                <h4>Paket Masih Diproses</h4>
                <div class="value">0 Paket</div>
            </div>
        </div>

        <div class="table-responsive">
            <table>
                <thead>
                    <tr>
                        <th>No</th>
                        <th>Kode Resi</th>
                        <th>Nama Pengirim</th>
                        <th>Kota Tujuan</th>
                        <th>Berat (Kg)</th>
                        <th>Tanggal Kirim</th>
                        <th>Status</th>
                        <th>Aksi</th>
                    </tr>
                </thead>
                <tbody>
                    <!-- Ganti baris contoh di bawah ini dengan @foreach dari database -->
                    <tr>
                        <td>1</td>
                        <td><strong>KLT-001</strong></td>
                        <td>Andi Pratama</td>
                        <td>Bandung</td>
                        <td>3 Kg</td>
                        <td>2026-12-07</td>
                        <td><span class="badge badge-diproses">Diproses</span></td>
                        <td>
                            <form action="/paket/hapus/1" method="POST" onsubmit="return confirm('Apakah Anda yakin ingin menghapus data paket ini?')">
                                <!-- Jangan lupa tambahkan @csrf -->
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
