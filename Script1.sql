-- 1. Membuat Skema Salam
CREATE SCHEMA SALAM;

-- 2. Membuat tabel mahasiswas dengan constraint
CREATE TABLE SALAM.mahasiswas (
    nim VARCHAR(10) PRIMARY KEY,
    nama VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE,
    tanggal_lahir DATE NOT NULL,
    CONSTRAINT check_tanggal_lahir CHECK (tanggal_lahir <= CURRENT_DATE)
);

-- 3. Membuat VIEW untuk menampilkan usia (fitur pembeda)
CREATE VIEW SALAM.v_mahasiswas AS
SELECT 
    nim,
    nama,
    email,
    tanggal_lahir,
    EXTRACT(YEAR FROM age(CURRENT_DATE, tanggal_lahir)) AS usia
FROM SALAM.mahasiswas;

-- 4. Insert data valid untuk pengujian constraint
INSERT INTO SALAM.mahasiswas (nim, nama, email, tanggal_lahir)
VALUES 
('1237050028', 'Salma Nur Oktavia', 'salmanuroktavia2004@gmail.com', '2004-10-04'),
('1237050014', 'Sarah Nurul Yakin', 'Sarahnuruly@gmail.com', '2006-07-22');

-- 5. Melakukan Pengujian Primary Key (pengecekan NIM duplikat )
INSERT INTO SALAM.mahasiswas (nim, nama, email, tanggal_lahir)
VALUES ('123001', 'Doni', 'doni@uts.com', '2003-09-10');

INSERT INTO SALAM.mahasiswas (nim, nama, email, tanggal_lahir)
VALUES ('123001', 'Rina', 'salma.ok@uts.com', '2002-03-22');

-- 6. Uji Constrait (Tanggal lahir tidak boleh lebih dari hari ini)
INSERT INTO SALAM.mahasiswas (nim, nama, email, tanggal_lahir)
VALUES ('123003', 'Siti', 'siti@uts.com', '2030-01-01');

-- 7. Menampilkan hasil view untuk lihat usia otomatis
SELECT * FROM SALAM.v_mahasiswas;

-- 8. Melihat semua constraint di tabel mahasiswas
SELECT conname, contype
FROM pg_constraint
WHERE conrelid = 'salam.mahasiswas'::regclass;


