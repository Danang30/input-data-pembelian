# SISTEM ADMIN PEMBELIAN TOKO

Sistem admin sederhana untuk mengelola pembelian produk dengan fitur:
- Input data pembelian
- Pembatalan pembelian oleh admin
- Manajemen stock otomatis
- Tampilan data produk dan stock

## TEKNOLOGI
- Node.js
- Express.js
- EJS (Template Engine)
- MySQL Database
- CSS (Custom Design)

## CARA INSTALASI DAN MENJALANKAN

### 1. PERSIAPAN
- Pastikan Node.js sudah terinstall (cek: `node --version`)
- Pastikan MySQL/XAMPP sudah terinstall dan berjalan

### 2. SETUP DATABASE
- Buka phpMyAdmin (http://localhost/phpmyadmin)
- Buat database baru: `toko_pembelian`
- Import atau jalankan SQL yang ada di file SQL_DATABASE.txt

### 3. INSTALASI DEPENDENCIES
Buka Command Prompt/PowerShell, masuk ke folder proyek:
```
cd C:\Danang\sistem-pembelian
npm install
```

### 4. KONFIGURASI DATABASE
Edit file `config/database.js` jika perlu:
- host: 'localhost' (default)
- user: 'root' (default)
- password: '' (kosongkan jika tidak ada password)
- database: 'toko_pembelian'

### 5. MENJALANKAN APLIKASI
```
npm start
```

Atau langsung:
```
node app.js
```

### 6. AKSES APLIKASI
Buka browser dan akses:
```
http://localhost:3000
```

## FITUR APLIKASI

### 1. Halaman Pembelian (/pembelian)
- Melihat semua data pembelian
- Status pembelian (Aktif/Dibatalkan)
- Tombol untuk membatalkan pembelian
- Info keterangan pembatalan

### 2. Tambah Pembelian (/pembelian/tambah)
- Form input pembelian baru
- Dropdown pilihan produk dengan info stock
- Validasi stock otomatis
- Kalkulasi total harga otomatis
- Update stock otomatis setelah pembelian

### 3. Batalkan Pembelian
- Modal konfirmasi pembatalan
- Input keterangan pembatalan (wajib)
- Stock dikembalikan otomatis
- Status berubah menjadi "Dibatalkan"

### 4. Halaman Produk (/produk)
- Melihat semua data produk
- Info stock realtime
- Status stock (Tersedia/Menipis/Habis)
- Summary cards statistik

## STRUKTUR FOLDER
```
sistem-pembelian/
├── app.js                 # File utama aplikasi
├── package.json           # Dependencies
├── config/
│   └── database.js       # Konfigurasi database
├── routes/
│   ├── pembelian.js      # Routes pembelian
│   └── produk.js         # Routes produk
├── views/
│   ├── pembelian/
│   │   ├── index.ejs     # Halaman list pembelian
│   │   └── tambah.ejs    # Form tambah pembelian
│   └── produk/
│       └── index.ejs     # Halaman list produk
└── public/
    └── css/
        └── style.css     # File CSS

```

## DATABASE SCHEMA

### Tabel: produk
- id (Primary Key)
- kode_produk (Unique)
- nama_produk
- harga
- kategori
- created_at

### Tabel: stock
- id (Primary Key)
- produk_id (Foreign Key)
- jumlah
- updated_at

### Tabel: pembelian
- id (Primary Key)
- kode_pembelian (Unique)
- produk_id (Foreign Key)
- jumlah
- total_harga
- tanggal_pembelian
- status (aktif/dibatalkan)
- keterangan

## TROUBLESHOOTING

### Error: Cannot connect to database
- Pastikan MySQL/XAMPP sudah running
- Cek konfigurasi di `config/database.js`
- Pastikan database `toko_pembelian` sudah dibuat

### Error: Port 3000 already in use
Ubah PORT di file `app.js`:
```javascript
const PORT = 3001; // atau port lain
```

### Error: npm install gagal
Coba hapus folder `node_modules` dan file `package-lock.json`, lalu:
```
npm install
```

## KONTAK & SUPPORT
Jika ada pertanyaan atau error, silakan hubungi developer.

---
© 2026 Sistem Pembelian Toko
