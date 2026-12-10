import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';

import 'package:simple_campus_facility_report/config.dart';
import 'package:simple_campus_facility_report/models/facility_report.dart';
import 'package:simple_campus_facility_report/report_controller.dart';
import 'package:simple_campus_facility_report/services/location_service.dart';
import 'package:simple_campus_facility_report/services/report_api.dart';
import 'package:simple_campus_facility_report/services/report_store.dart';

/// Penyimpanan sementara untuk pengujian.
/// Tes tidak membaca atau mengubah berkas laporan pengguna.
class MemoryStore implements ReportStore {
  List<FacilityReport>? data;

  // Jika true, penyimpanan sengaja dibuat gagal untuk menguji penanganan masalah.
  bool failWrites = false;

  @override
  Future<List<FacilityReport>?> load() async {
    // null berarti belum ada data yang pernah disimpan.
    if (data == null) {
      return null;
    }

    // Mengembalikan salinan daftar agar daftar asli tidak diubah tanpa save.
    return List.of(data!);
  }

  @override
  Future<void> save(List<FacilityReport> reports) async {
    // Simulasi kegagalan penyimpanan.
    if (failWrites) {
      throw StateError('Storage failure');
    }

    data = List.of(reports);
  }
}

void main() {
  late MemoryStore store;
  late ReportController controller;

  // Mencatat permintaan jaringan untuk diperiksa dalam pengujian.
  late List<http.Request> requests;

  // Membuat lingkungan baru sebelum setiap tes agar tes saling independen.
  setUp(() {
    store = MemoryStore();
    requests = [];

    // Respons pengganti membuat tes tidak bergantung pada internet asli.
    final client = MockClient((request) async {
      requests.add(request);

      // Simulasi respons pengambilan lima laporan awal.
      if (request.method == 'GET') {
        return http.Response(
          jsonEncode(
            List.generate(
              5,
              (index) => {
                'id': index + 1,
                'name': 'Room $index',
                'body': 'Issue $index',
              },
            ),
          ),
          200,
        );
      }

      // Simulasi server yang memberikan identitas sama pada setiap laporan baru.
      if (request.method == 'POST') {
        return http.Response('{"id":501}', 201);
      }

      // Respons sukses untuk permintaan lainnya, termasuk penghapusan.
      return http.Response('{}', 200);
    });

    controller = ReportController(
      api: ReportApi(client: client),
      store: store,
    );
  });

  // Melepaskan controller setelah setiap tes selesai.
  tearDown(() {
    controller.dispose();
  });

  /// Data laporan yang digunakan berulang kali dalam beberapa tes.
  Future<void> submit() {
    return controller.submit(
      title: 'Room 304',
      detail: 'Air conditioner is not cooling',
      type: 'Electricity',
      location: const ReportLocation(-6.17, 106.99, isFallback: true),
    );
  }

  // Tes 1: pembukaan pertama mengambil lima contoh dan menyimpannya.
  test('first launch GETs exactly 5 examples and saves locally', () async {
    await controller.initialize();

    expect(controller.reports.length, 5);

    expect(
      requests.single.url.toString(),
      'https://jsonplaceholder.typicode.com/comments?_limit=5',
    );

    expect(store.data!.length, 5);
    expect(controller.loadFailed, isFalse);
  });

  // Tes 2: daftar kosong yang sudah tersimpan tidak diisi ulang otomatis.
  test(
    'saved empty list is kept empty without downloading examples again',
    () async {
      store.data = [];

      await controller.initialize();

      expect(controller.reports, isEmpty);
      expect(requests, isEmpty);
    },
  );

  // Tes 3: nomor mahasiswa ada di deskripsi dan identitas lokal tetap unik.
  test('POST includes student id in body and unique local ids', () async {
    await controller.initialize();

    // Dua laporan sengaja dibuat untuk memeriksa benturan identitas.
    await submit();
    await submit();

    final posts = requests.where((request) => request.method == 'POST');

    final payload = jsonDecode(posts.first.body) as Map;

    expect(posts.length, 2);
    expect(payload['body'], contains(AppConfig.studentId));
    expect(payload['name'], 'Room 304');
    expect(payload['status'], 'Pending');
    expect(payload['facilityType'], 'Electricity');
    expect(payload['latitude'], -6.17);

    // Lima contoh ditambah dua laporan baru harus menjadi tujuh data unik.
    expect(controller.reports.map((report) => report.id).toSet().length, 7);

    // Identitas server boleh sama, sedangkan identitas lokal tetap berbeda.
    expect(
      controller.reports.take(2).every((report) => report.remoteId == 501),
      isTrue,
    );
  });

  // Tes 4: perubahan status tetap ada setelah data dimuat kembali.
  test('status persists and survives loading from saved data', () async {
    await controller.initialize();

    await controller.updateStatus(1, 'Handling');
    expect(controller.counts['Handling'], 1);

    await controller.updateStatus(1, 'Done');
    await controller.initialize();

    expect(controller.counts, {'Pending': 4, 'Handling': 0, 'Done': 1});

    // Pemuatan ulang menggunakan data tersimpan, bukan mengambil contoh lagi.
    expect(requests.length, 1);
  });

  // Tes 5: hanya laporan yang dipilih yang dihapus dari penyimpanan lokal.
  test(
    'DELETE uses remote id and only removes the chosen local report',
    () async {
      await controller.initialize();

      await submit();
      await submit();

      final report = controller.reports.first;

      await controller.delete(report);

      expect(requests.last.method, 'DELETE');
      expect(requests.last.url.path, '/comments/501');
      expect(controller.reports.length, 6);

      expect(controller.reports.any((item) => item.id == report.id), isFalse);

      // Laporan baru lainnya tetap ada walaupun remoteId keduanya sama.
      expect(
        controller.reports.where((item) => item.remoteId == 501).length,
        1,
      );
    },
  );

  // Tes 6: kegagalan menyimpan tidak boleh menampilkan perubahan palsu.
  test(
    'failed write does not change displayed data or leave busy true',
    () async {
      await controller.initialize();

      // Buat penyimpanan gagal pada perubahan berikutnya.
      store.failWrites = true;

      await expectLater(controller.updateStatus(1, 'Done'), throwsStateError);

      expect(controller.counts['Done'], 0);
      expect(controller.busy, isFalse);
    },
  );

  // Tes 7: gangguan server menghasilkan status gagal yang dapat dicoba ulang.
  test(
    'network failure exposes retry state and never saves false success',
    () async {
      final failing = ReportController(
        api: ReportApi(
          client: MockClient((_) async => http.Response('Unavailable', 503)),
        ),
        store: store,
      );

      try {
        await failing.initialize();

        expect(failing.loadFailed, isTrue);
        expect(failing.loading, isFalse);
        expect(store.data, isNull);
      } finally {
        // Tetap bersihkan controller walaupun salah satu pemeriksaan gagal.
        failing.dispose();
      }
    },
  );

  // Tes 8: deskripsi berisi spasi saja harus ditolak sebelum dikirim.
  test('blank description is rejected before POST', () async {
    await controller.initialize();

    await expectLater(
      controller.submit(
        title: 'A',
        detail: '   ',
        type: 'Cleanliness',
        location: const ReportLocation(0, 0, isFallback: true),
      ),
      throwsArgumentError,
    );

    expect(requests.where((request) => request.method == 'POST'), isEmpty);
  });
}
