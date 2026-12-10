# Campus Facility Report - Paket 5 Set B - 20240801050

Aplikasi simulasi pelaporan kebersihan dan fasilitas kampus untuk praktikum Pemrograman Mobile.

## Identitas

| Informasi | Nilai |
|---|---|
| Nama | MARCELL JUNIAR WIJAYA |
| Nomor Induk Mahasiswa (NIM) | 20240801050 |
| Kategori NIM | Genap |
| Kelas | KH002 |
| Paket | 5 - Set B |
| Kampus | Universitas Esa Unggul Bekasi, Harapan Indah |
| Nama repository pengumpulan | simple-campus-facility-report |

Pilihan project sesuai dengan arahan dosen dan implementasi ini menggunakan Paket/soal 5 set B.

## Kebutuhan perangkat pengembangan

- Flutter 3.50 atau lebih baru dan Dart 3.13 atau lebih baru.
- Paket `material_ui` untuk komponen tampilan Flutter terbaru.
- Android: konfigurasi Android bawaan proyek Flutter yang sudah dibuat.
- `compileSdk` minimal 35 dan `minSdk` minimal 24; nilai bawaan Flutter 3.50 adalah 36/24.
- Internet untuk pengambilan contoh pertama, pengiriman laporan, dan penghapusan.
- Pembacaan laporan tersimpan dan perubahan status lokal tetap dapat berjalan tanpa internet.

## Lima halaman inti

1. Onboarding: identitas mahasiswa dan tombol masuk.
2. Daftar laporan: `ListView`, `Card` berbingkai, badge status, dan hapus.
3. Form laporan: judul lokasi, detail kendala, kategori, dan koordinat.
4. Detail laporan: informasi lengkap, koordinat, dan perubahan status.
5. Ringkasan/pengaturan: jumlah tiap status, bahasa, tema, dan profil.

Aturan NIM genap: tema ungu, `BottomNavigationBar`, bahasa awal Inggris,
judul `Campus Facility Report (#050)`, dan NIM otomatis ditambahkan ke deskripsi POST.
Bahasa Indonesia dapat dipilih melalui halaman pengaturan.

## Menjalankan

Jalankan dari folder utama repository, tempat `pubspec.yaml` berada:

```powershell
flutter pub get
flutter gen-l10n
dart format lib test
flutter analyze
flutter test
flutter devices
```

Setelah seluruh pemeriksaan berhasil, jalankan aplikasi pada Android:

```powershell
flutter run -d ID_PERANGKAT_ANDROID
```

Ganti `ID_PERANGKAT_ANDROID` dengan identitas dari `flutter devices`.
Untuk pratinjau Chrome:

```powershell
flutter run -d chrome --web-port=8080
```

Untuk memakai profil browser biasa dengan alamat tetap, alternatifnya:

```powershell
flutter run -d web-server --web-port=8080
```

Kemudian buka http://localhost:8080 pada Chrome. Gunakan alamat yang sama saat membuka ulang.

## Data dan jaringan

Representational State Transfer Application Programming Interface (REST API)
yang digunakan adalah layanan simulasi JSONPlaceholder. Format data disimpan
dalam JavaScript Object Notation (JSON).

| Operasi | Alamat | Perilaku lokal |
|---|---|---|
| GET | https://jsonplaceholder.typicode.com/comments?_limit=5 | Lima contoh diambil hanya sebelum penyimpanan lokal pertama tersedia |
| POST | https://jsonplaceholder.typicode.com/comments | Setelah respons sukses, laporan disimpan lokal |
| DELETE | https://jsonplaceholder.typicode.com/comments/{remoteId} | Setelah respons sukses, hanya laporan lokal yang dipilih dihapus |
| Update status | Tidak memakai endpoint tambahan | Pending/Handling/Done disimpan lokal sesuai opsi Local JSON pada soal |

Layanan ini tidak benar-benar menyimpan perubahan di server. Karena itu sumber data
setelah pemakaian pertama adalah penyimpanan lokal. `id` lokal dan `remoteId` disimpan
terpisah supaya respons POST dengan identitas server yang berulang tidak membuat
laporan baru saling menimpa.

Jika seluruh laporan dihapus, daftar kosong disimpan dan tetap kosong saat dibuka ulang.
Data contoh tidak dimasukkan ulang tanpa permintaan pengguna. Jika pembacaan data
tersimpan gagal, aplikasi menampilkan pilihan mencoba ulang dan tidak sengaja menimpanya.

- Android/desktop: berkas `facility_reports.json` pada direktori dokumen aplikasi melalui `path_provider`.
- Browser: teks JSON pada penyimpanan browser melalui `shared_preferences`.
- Data browser berbeda dari data Android dan bergantung alamat/profil browser.
- Pratinjau Chrome dari Flutter dapat memakai profil sementara; pemeriksaan persistensi utama dilakukan pada Android.
- Hapus data aplikasi, uninstall, atau hapus penyimpanan browser dapat menghilangkan data lokal.
- Status tema dan bahasa berlaku selama sesi; setiap pembukaan baru dimulai dalam Inggris sesuai aturan NIM genap.

## Layanan lokasi

Location Based Service (LBS), yaitu layanan berbasis lokasi, memakai `geolocator`.
Koordinat hanya diminta saat tombol ditekan. Izin ditolak, layanan lokasi mati,
atau kegagalan pengambilan lokasi akan memakai titik acuan area kampus:

`-6.1584869, 106.9723170`

Titik acuan diambil dari objek universitas di OpenStreetMap, bukan pengukuran lokasi
perangkat atau ketepatan ruangan. Aplikasi memberi label cadangan secara jelas.
Sumber: https://www.openstreetmap.org/way/1230248638 - © OpenStreetMap contributors, ODbL.
Ubah titik acuan di `lib/config.dart` jika dosen menentukan titik gedung lain.
Data contoh GET tidak memiliki koordinat; aplikasi menampilkan keterangan belum tersedia.

## Lokalisasi

Application Resource Bundle (ARB) terdapat di `lib/l10n/app_en.arb` dan `app_id.arb`.
Kelas `AppLocalizations` dihasilkan oleh `flutter gen-l10n` ke `lib/l10n/generated`.
File hasil generator tidak perlu ditulis manual.

Internationalization (i18n) adalah persiapan dukungan bahasa; localization (l10n)
adalah penerapan terjemahan. Label statis diterjemahkan; teks masukan dan data layanan
tetap mengikuti data aslinya dan menggunakan data local JSON.

Untuk Flutter 3.50, daftar delegate memakai `AppLocalizations.delegate` dan
`GlobalMaterialLocalizations.delegates` dari `material_ui`, sesuai panduan migrasi resmi.
`l10n.yaml` memberi header pengabaian deprecation khusus kode hasil generator.

## Bukti pengujian dan tangkapan layar di dalam laporan

**Status: Siap dikumpulkan setelah bukti di lampirkan ke dalam laporan dan hasil build dilampirkan di laporan juga.**
Kode pengujian disediakan, tetapi hasil `flutter analyze`, `flutter test`, dan build
sudah diverifikasi pada perangkat pengembangan. Mengganti status diganti menjadi berhasil dan, perintahnya sudah benar-benar berhasil.

| Bukti wajib | Lokasi berkas yang disarankan | Status |
|---|---|---|
| Onboarding | docs/screenshots/01-onboarding.png | Dilampirkan Dalam Laporan |
| Daftar laporan | docs/screenshots/02-reports.png | Dilampirkan Dalam Laporan |
| Form laporan | docs/screenshots/03-form.png | Dilampirkan Dalam Laporan |
| Detail dan status | docs/screenshots/04-detail.png | Dilampirkan Dalam Laporan |
| Ringkasan/pengaturan | docs/screenshots/05-settings.png | Dilampirkan Dalam Laporan |
| Mode gelap | docs/screenshots/06-dark-mode.png | Dilampirkan Dalam Laporan |
| Bahasa Indonesia | docs/screenshots/07-indonesian.png | Dilampirkan Dalam Laporan |
| Terminal flutter test | docs/screenshots/08-flutter-test.png | Dilampirkan Dalam Laporan |

# Bukti pengujian dan tangkapan layar

Pengujian manual dilakukan melalui Chrome pada Windows untuk memeriksa
navigasi, validasi formulir, pembuatan laporan, pengambilan lokasi,
perubahan status, penghapusan, bahasa, dan tema.

Hasil pemeriksaan otomatis yang telah dijalankan:

- `flutter analyze`: **No issues found**.
- `flutter test`: **17 tes lulus — All tests passed**.

Screenshot berikut ditampilkan utuh dari gambar asli yang digunakan
dalam laporan. Klik gambar untuk melihatnya lebih jelas.
Nama folder lama yang terlihat pada beberapa screenshot merupakan
rekaman kondisi proyek saat pengujian dilakukan.

### 1. Halaman pembuka

Menampilkan identitas mahasiswa, paket soal, dan tombol masuk ke aplikasi.

![Halaman pembuka aplikasi](docs/screenshots/01-onboarding.png)

### 2. Daftar laporan awal

Menampilkan data contoh yang diperoleh dari layanan API.

![Daftar laporan awal](docs/screenshots/02-reports.png)

![Kelanjutan daftar laporan awal](docs/screenshots/03-reports-continuation.png)

### 3. Validasi formulir

Kolom wajib yang belum diisi menampilkan pesan validasi.

![Validasi kolom wajib pada formulir](docs/screenshots/04-form-validation.png)

### 4. Permintaan izin lokasi

Browser meminta izin ketika tombol pengambilan koordinat ditekan.

![Permintaan izin akses lokasi](docs/screenshots/05-location-permission.png)

### 5. Koordinat cadangan

Saat izin lokasi ditolak, aplikasi menggunakan titik acuan kampus
dan menampilkan keterangan bahwa koordinat tersebut adalah cadangan.

![Penggunaan koordinat cadangan kampus](docs/screenshots/06-location-fallback.png)

### 6. Koordinat perangkat

Saat akses lokasi tersedia, koordinat perangkat berhasil ditampilkan.

![Pengambilan koordinat perangkat](docs/screenshots/07-location-device.png)

### 7. Pembuatan laporan

Laporan baru tampil pada daftar dengan status Pending dan identitas NIM.

![Laporan baru berhasil ditambahkan](docs/screenshots/08-report-created.png)

### 8. Perubahan status menjadi Handling

Status laporan dapat diubah menjadi Handling melalui halaman detail.

![Status laporan Handling](docs/screenshots/09-status-handling.png)

### 9. Perubahan status menjadi Done

Status laporan dapat diubah menjadi Done dan muncul pemberitahuan penyimpanan.

![Status laporan Done](docs/screenshots/10-status-done.png)

### 10. Detail laporan dalam mode gelap

Halaman detail menampilkan isi laporan, kategori, koordinat, dan pilihan status.

![Detail laporan dalam mode gelap](docs/screenshots/11-report-detail-dark.png)

### 11. Konfirmasi penghapusan

Aplikasi menampilkan dialog konfirmasi sebelum laporan dihapus.

![Dialog konfirmasi penghapusan](docs/screenshots/12-delete-confirmation.png)

### 12. Hasil penghapusan

Laporan yang dipilih dihapus dari daftar dan muncul pemberitahuan keberhasilan.

![Laporan berhasil dihapus](docs/screenshots/13-report-deleted.png)

### 13. Bahasa Indonesia

Label antarmuka berubah mengikuti pilihan bahasa.
Judul dan isi laporan tetap mengikuti teks yang dimasukkan pengguna.

![Detail laporan berbahasa Indonesia](docs/screenshots/14-indonesian-detail.png)

### 14. Ringkasan dan tema terang

Halaman pengaturan menampilkan jumlah laporan berdasarkan status,
pilihan bahasa, tema, dan profil pelapor.

![Ringkasan dan pengaturan tema terang](docs/screenshots/15-settings-light.png)

### 15. Ringkasan dan tema gelap

Tema gelap dapat diterapkan melalui pengaturan aplikasi.

![Ringkasan dan pengaturan tema gelap](docs/screenshots/16-settings-dark.png)

### 16. Pengujian otomatis

Bukti terminal menunjukkan analisis kode tanpa temuan dan 17 tes lulus.

![Hasil flutter analyze dan flutter test](docs/screenshots/17-automated-tests.png)

Bukti pembuatan paket Android (APK) dan pengujian penyimpanan setelah
aplikasi ditutup lalu dibuka kembali belum dicantumkan dalam laporan ini.

## Android Package Kit (APK)

```powershell
flutter build apk --release
```

Hasilnya: `build/app/outputs/flutter-apk/app-release.apk`.
Pasang dan uji berkas ini di Android, termasuk POST, DELETE, lokasi, dan buka ulang.
Unggah melalui GitHub Releases, atau salin ke folder `release/` sebelum commit.

Ini build untuk demonstrasi praktikum; konfigurasi signing bawaan proyek digunakan.
Bukan paket penerbitan Play Store dengan pengelolaan kunci rilis pribadi.

## Referensi

- https://docs.flutter.dev/ui/internationalization
- https://docs.flutter.dev/release/breaking-changes/material-ui-and-cupertino-ui
- https://pub.dev/packages/http
- https://pub.dev/packages/geolocator
- https://pub.dev/packages/path_provider
- https://pub.dev/packages/shared_preferences
- https://jsonplaceholder.typicode.com/guide/
