-- Active: 1793769753330@@127.0.0.1@3306@db_transjava_rent
create DATABASE db_transjava_rent;
create Table tb_mobil(
    id_mobil VARCHAR (10) PRIMARY KEY,
    no_polis varchar (15) NOT NULL UNIQUE,
    merk VARCHAR(50) NOT NULL UNIQUE,
    tipe VARCHAR (30) not NULL,
    tahun_buat int NOT NULL,
    tarif_harian decimal(12,2) NOT NULL,
    status_mobil enum('tersedia','disewa','perawatan') DEFAULT'tersedia'
);

INSERT INTO tb_mobil(id_mobil,no_polis,merk,tipe,tahun_buat,tarif_harian,status_mobil) VALUES
("M01","B 1234 abc","toyota avanza","mpv",2022,350000,"tersedia"),
("M02","B 5678 abc","mitsubishi xpander","mpv",2023,400000,"tersedia"),
("M03","B 9012 abc","honda brio","city car",2021,300000,"disewa"),
("M04","B 3456 abc","toyota innova reborn","Premium mpv",2023,600000,"tersedia"),
("M05","B 7890 abc","toyota fortuner","suv",2024,900000,"disewa");

create TABLE tb_pelanggan_rental(
   id_penyewa VARCHAR(10) PRIMARY KEY,
   no_ktp VARCHAR(20)NOT NULL UNIQUE,
   nama_penyewa VARCHAR (100) NOT NULL,
   no_telepon VARCHAR(20) NOT NULL,
   alamat TEXT NOT NULL
);

INSERT into tb_pelanggan_rental(id_penyewa,no_ktp,nama_penyewa,no_telepon,alamat)VALUES
("P01","3201123456780001","Bambang Prasetyo","081211112222","Jl. Sudirman No. 12, Jakarta"),
("P02","3201987654320002"," Ratna Sari","081333334444","Jl. Gatot Subroto No. 45, Bandung"),
("P03","3201555566660003","Hendra Gunawan","085677778888","Jl. Pemuda No. 88, Semarang"),
("P04","3201444433330004","Maya Indah","087899990000","Jl. Malioboro No. 05, Yogyakarta");


create TABLE tb_transaksi_sewa(
   no_transaksi VARCHAR(15) PRIMARY KEY,
   id_penyewa VARCHAR(10)NOT NULL ,
  id_mobil VARCHAR (10) NOT NULL,
   tgl_sewa DATE NOT NULL,
   tgl_kembali DATE NOT NULL,
   lama_hari INT NOT NULL,
   total_bayar DECIMAL(12,2)NOT NULL,
   status_transaksi ENUM('BERJALAN','SELESAI','BATAL')DEFAULT'BERJALAN',

Foreign Key (id_penyewa) REFERENCES (id_penyewa) no update CASCADE
Foreign Key (id_mobil) REFERENCES (id_mobil) no delete RESTRICT

);
INSERT INTO  tb_transaksi_sewa()

DELETE FROM tb_transaksi_sewa;
DROP TABLE tb_transaksi_sewa;
