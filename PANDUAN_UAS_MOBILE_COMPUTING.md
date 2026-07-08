# Catatan Implementasi ScentLog (Panduan Review Dosen)

Dokumen ini berisi rangkuman mengenai 6 poin krusial yang sudah diimplementasikan di dalam aplikasi ScentLog, beserta lokasi (file dan letak baris) penjelasannya (*markdown/comment*).

---

## 1. Implementasi BLoC (State Management)
**Status:** Sudah diimplementasikan dengan memisahkan logic UI dan *Business Logic* menggunakan `flutter_bloc`. Terdapat dua BLoC utama: `ParfumBloc` untuk data lokal dan `KatalogBloc` untuk data online/offline.

* **Lokasi Komentar Penjelasan:** 
  * File: `lib/bloc/katalog_bloc.dart`
  * Cari keyword: `// === POIN 1 & 3:` (Tepat di atas fungsi `_onLoadKatalog`).
  * **Penjelasan Singkat:** Mengatur pergantian state dari Loading, mengecek koneksi internet, hingga memutuskan apakah harus memanggil data API atau data Fallback Offline.

---

## 2. API Integration (menggunakan `dio`)
**Status:** Paket `dio` dan struktur kodenya sudah disiapkan di dalam *repository*. Namun, saat ini menggunakan simulasi koneksi (`Future.delayed`) dan *mock data*.
> **Alasan:** *"Secara struktur kode (menggunakan `dio`), integrasi API sudah saya siapkan. Namun karena endpoint backend-nya saat ini belum dirilis/tersedia, kami membuatkan simulasi network delay dan menembak data secara langsung agar aplikasi tetap bisa didemokan beserta alur caching-nya."*

* **Lokasi Komentar Penjelasan:**
  * File: `lib/repository/parfum_repository.dart`
  * Cari keyword: `// === POIN 2 & 3:` (Tepat di atas fungsi `getKatalogOnline()`).
  * **Penjelasan Singkat:** Menjelaskan bahwa fungsi ini bertugas (seolah-olah) menarik data dari API dan kemudian menyimpannya ke dalam *cache* lokal (Hive) untuk digunakan sebagai cadangan saat *offline*.

---

## 3. Local Storage Fallback menggunakan `hive` untuk Offline Mode
**Status:** Sistem *caching* sudah aktif menggunakan `katalogBox` di Hive. Aplikasi mendeteksi koneksi menggunakan `connectivity_plus`, dan jika tidak ada internet, secara otomatis akan menampilkan data *cache* terakhir alih-alih halaman *error*.

* **Lokasi Komentar Penjelasan:**
  * File 1: `lib/repository/parfum_repository.dart`
    * Cari keyword: `// === POIN 3:` (Tepat di atas fungsi `getKatalogOffline()`).
  * File 2: `lib/bloc/katalog_bloc.dart` 
    * Cari keyword: `// === POIN 1 & 3:` (Di dalam fungsi `_onLoadKatalog`).
  * **Penjelasan Singkat:** Menjelaskan alur di mana aplikasi mengambil data `katalogBox` sebagai "*hero*" penyelamat agar aplikasi tetap bisa dibuka tanpa koneksi internet.

---

## 4. Penggunaan `ListView.builder` di Halaman Utama (Dashboard)
**Status:** Sudah terimplementasi dengan baik menggunakan widget `ListView.builder` di dalam widget `Expanded`.

* **Lokasi Komentar Penjelasan:**
  * File: `lib/ui/dashboard_page.dart`
  * Cari keyword: `// === POIN 4:` (Tepat di atas widget `Expanded` yang membungkus `ListView.builder`).
  * **Penjelasan Singkat:** Menjelaskan bahwa penggunaan `ListView.builder` sangat hemat memori (*memory-efficient*) karena menggunakan teknik *lazy loading* yang hanya merender item yang terlihat di layar.

---

## 5. Navigasi yang Proper dari List ke Halaman Detail
**Status:** Navigasi perpindahan halaman berjalan *clean* dan mengirimkan data secara proper tanpa harus melakukan *fetching* ulang.

* **Lokasi Komentar Penjelasan:**
  * File: `lib/ui/dashboard_page.dart`
  * Cari keyword: `// === POIN 5:` (Tepat di atas event `onTap:` di dalam `ListTile`).
  * **Penjelasan Singkat:** Menjelaskan bagaimana `Navigator.push` digunakan untuk berpindah halaman sembari melempar (*passing*) seluruh objek data `ParfumModel` secara langsung.

---

## 6. Fitur Favorite (Wishlist)
**Status:** Sudah berhasil ditambahkan secara komplit pada halaman Katalog. Data ini persisten (menyimpan ke *database* Hive lokal) dengan penambahan property boolean baru `isFavorite`. Selain itu, terdapat halaman khusus `KatalogFavoritePage` untuk menampilkan daftar parfum yang disukai.

* **Lokasi Komentar Penjelasan:**
  * File 1: `lib/ui/katalog_page.dart`
    * Cari keyword: `// === POIN 6:` (Tepat di atas widget `Positioned` tempat tombol `IconButton` Hati berada pada item Grid).
  * File 2: `lib/ui/katalog_favorite_page.dart`
  * **Penjelasan Singkat:** Menunjukkan cara kerja tombol ikon hati dalam memicu event `ToggleKatalogFavorite` di BLoC, yang selanjutnya memperbarui statusnya secara langsung di Hive (*cache*). Jika ikon Hati di *AppBar* ditekan, user akan dibawa ke halaman baru yang memfilter state BLoC khusus untuk item yang difavoritkan.

---

> **Tips Saat Presentasi/Review:**
> `CTRL + F` lalu cari kata kunci **"POIN 1"**, **"POIN 2"**, dan seterusnya untuk melompat langsung ke baris kode.
