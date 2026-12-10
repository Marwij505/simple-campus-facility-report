// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Indonesian (`id`).
class AppLocalizationsId extends AppLocalizations {
  AppLocalizationsId([String locale = 'id']) : super(locale);

  @override
  String get appTitle => 'Laporan Fasilitas Kampus';

  @override
  String get welcomeTitle => 'Kampus yang nyaman dimulai dari laporan.';

  @override
  String get welcomeBody =>
      'Laporkan kendala kebersihan dan fasilitas kampus, lalu pantau tindak lanjutnya.';

  @override
  String get enterApp => 'Masuk ke layanan pelaporan';

  @override
  String get reports => 'Laporan';

  @override
  String get submitReport => 'Kirim Laporan';

  @override
  String get newReport => 'Laporan Baru';

  @override
  String get reportDetail => 'Detail Laporan';

  @override
  String get reportSummary => 'Ringkasan Laporan';

  @override
  String get settings => 'Pengaturan';

  @override
  String get locationTitle => 'Judul Lokasi';

  @override
  String get issueDetail => 'Detail Kendala';

  @override
  String get facilityType => 'Kategori Fasilitas';

  @override
  String get cleanliness => 'Kebersihan';

  @override
  String get electricity => 'Listrik & AC';

  @override
  String get classroom => 'Sarana Kelas';

  @override
  String get pending => 'Menunggu';

  @override
  String get handling => 'Ditangani';

  @override
  String get done => 'Selesai';

  @override
  String get location => 'Lokasi';

  @override
  String get captureLocation => 'Ambil koordinat';

  @override
  String get locationRequired => 'Ambil koordinat sebelum mengirim laporan.';

  @override
  String get deviceLocation => 'Koordinat perangkat berhasil diambil.';

  @override
  String get campusFallback =>
      'Lokasi tidak tersedia. Menggunakan titik acuan kampus, bukan hasil pengukuran perangkat.';

  @override
  String get unknownLocation => 'Layanan contoh tidak menyediakan koordinat.';

  @override
  String get campusLocation => 'Titik acuan kampus (cadangan)';

  @override
  String get darkMode => 'Mode Gelap';

  @override
  String get language => 'Bahasa';

  @override
  String get delete => 'Hapus';

  @override
  String get cancel => 'Batal';

  @override
  String get deleteQuestion =>
      'Hapus laporan ini? Data lokal dihapus setelah server merespons.';

  @override
  String get emptyReports => 'Belum ada laporan. Buat laporan pertamamu.';

  @override
  String get loading => 'Memuat laporan...';

  @override
  String get loadError =>
      'Gagal memuat laporan. Periksa koneksi lalu coba lagi. Data tersimpan tidak ditimpa.';

  @override
  String get operationError =>
      'Proses gagal. Periksa koneksi atau penyimpanan, lalu coba lagi.';

  @override
  String get retry => 'Coba Lagi';

  @override
  String get saved => 'Laporan berhasil dikirim dan disimpan.';

  @override
  String get deleted => 'Laporan berhasil dihapus.';

  @override
  String get statusSaved => 'Status laporan berhasil disimpan.';

  @override
  String get requiredField => 'Kolom ini tidak boleh kosong.';

  @override
  String get enterLocationTitle => 'Contoh: AC Ruang 304';

  @override
  String get enterIssueDetail =>
      'Jelaskan kendalanya. NIM ditambahkan secara otomatis.';

  @override
  String get status => 'Status';

  @override
  String get updateStatus => 'Ubah Status';

  @override
  String get profile => 'Profil Pelapor';

  @override
  String get studentId => 'Nomor Induk Mahasiswa';

  @override
  String get fullName => 'Nama Lengkap';

  @override
  String get classLabel => 'Kelas';

  @override
  String get packageLabel => 'Paket Soal';

  @override
  String get evenId => 'NIM genap';

  @override
  String get sampleData => 'Data contoh layanan';

  @override
  String get storageNote =>
      'Laporan dan perubahan status disimpan pada perangkat ini. Layanan daring menyimulasikan perubahan.';

  @override
  String get notFound => 'Laporan ini sudah tidak tersedia.';

  @override
  String get processing => 'Memproses...';

  @override
  String get allReports => 'Total Laporan';

  @override
  String get locationPrivacy =>
      'Koordinat hanya diminta saat tombol lokasi ditekan.';
}
