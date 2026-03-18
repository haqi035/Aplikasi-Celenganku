# CelenganKu

Aplikasi mobile berbasis Flutter untuk membantu pengguna mengelola tabungan secara terencana dengan konsep target barang.

---
<p align="center">
   <img src="https://github.com/user-attachments/assets/e0ba1a7c-c469-44d8-ae88-a3574f65cc38" width="30%"/>
   <img src="https://github.com/user-attachments/assets/ff7fdd0d-0fbe-4adb-adcc-74bcdf31c9ab" width="30%"/>
  <img src="https://github.com/user-attachments/assets/3a615f74-d187-416b-ac1c-96feacf04787" width="30%"/>
</p>
---
## Fitur

- ✅ **Manajemen Item Tabungan**: Tambah, edit, dan hapus item barang yang ingin dibeli
- ✅ **Upload Foto**: Tambahkan foto barang untuk setiap item tabungan
- ✅ **Perhitungan Otomatis**: Sistem secara otomatis menghitung nominal tabungan per periode berdasarkan harga dan target menabung
- ✅ **Progress Tracking**: Visualisasi progress tabungan dengan progress bar dan persentase
- ✅ **Riwayat Transaksi**: Catatan lengkap setiap transaksi menabung dengan tanggal dan nominal
- ✅ **Database Lokal**: Menggunakan SQLite untuk penyimpanan data offline
- ✅ **UI Modern**: Tampilan yang rapi dengan tema warna soft blue yang nyaman untuk mata

## Teknologi

- **Flutter**: Framework untuk pengembangan aplikasi mobile
- **SQLite**: Database lokal untuk penyimpanan data
- **Image Picker**: Untuk upload foto dari galeri atau kamera
- **Material Design 3**: UI modern dan responsif

## Instalasi

1. Pastikan Flutter sudah terinstall di sistem Anda
2. Clone repository ini
3. Install dependencies:
   ```bash
   flutter pub get
   ```
4. Jalankan aplikasi:
   ```bash
   flutter run
   ```

## Struktur Project

```
lib/
├── database/
│   └── database_helper.dart    # Helper class untuk operasi SQLite
├── models/
│   ├── saving_item.dart        # Model untuk item tabungan
│   └── transaction.dart        # Model untuk transaksi
├── screens/
│   ├── home_screen.dart        # Halaman utama dengan daftar items
│   ├── add_item_screen.dart    # Form tambah/edit item
│   ├── add_transaction_screen.dart  # Form tambah transaksi
│   └── transaction_history_screen.dart  # Riwayat transaksi
├── theme/
│   └── app_theme.dart          # Konfigurasi tema aplikasi
└── main.dart                   # Entry point aplikasi
```

## Cara Menggunakan

1. **Tambah Item Baru**: Tekan tombol "Tambah Item" di halaman utama
2. **Isi Informasi**: Masukkan nama barang, harga, dan target menabung (berapa kali)
3. **Upload Foto** (Opsional): Tap pada area foto untuk menambahkan gambar
4. **Simpan**: Sistem akan menghitung otomatis nominal per tabungan
5. **Tambah Tabungan**: Pilih item dan tambahkan transaksi menabung
6. **Lihat Progress**: Pantau progress tabungan di setiap item
7. **Riwayat**: Lihat detail riwayat transaksi untuk setiap item

## Lisensi

Project ini dibuat untuk keperluan pembelajaran Flutter dan SQLite.
