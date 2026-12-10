import 'package:flutter/foundation.dart';

import 'config.dart';
import 'models/facility_report.dart';
import 'services/location_service.dart';
import 'services/report_api.dart';
import 'services/report_store.dart';

/// Menghubungkan tampilan, layanan jaringan, dan penyimpanan.
class ReportController extends ChangeNotifier {
  ReportController({required this.api, required this.store});
  final ReportApi api;
  final ReportStore store;
  List<FacilityReport> _reports = [];
  bool loading = false;
  bool busy = false;
  bool loadFailed = false;

  List<FacilityReport> get reports => List.unmodifiable(_reports);
  Map<String, int> get counts => countStatuses(_reports);

  Future<void> initialize() async {
    if (loading) return;
    loading = true;
    loadFailed = false;
    notifyListeners();
    try {
      final saved = await store.load();
      if (saved != null) {
        _reports = saved;
      } else {
        // Ambil lima contoh hanya saat belum ada berkas penyimpanan.
        final initial = await api.fetchInitial();
        await store.save(initial);
        _reports = initial;
      }
    } catch (_) {
      // Jangan menimpa data tersimpan yang rusak dengan data contoh.
      loadFailed = true;
    } finally {
      loading = false;
      notifyListeners();
    }
  }

  Future<void> submit({
    required String title,
    required String detail,
    required String type,
    required ReportLocation location,
  }) => _mutate(() async {
    if (title.trim().isEmpty ||
        detail.trim().isEmpty ||
        !ReportValues.types.contains(type)) {
      throw ArgumentError('Invalid report input');
    }
    // Aturan NIM genap: NIM masuk ke kolom deskripsi yang dikirim ke server.
    final description = '${detail.trim()}\nNIM: ${AppConfig.studentId}';
    final nextId =
        _reports.fold<int>(
          0,
          (maxId, item) => item.id > maxId ? item.id : maxId,
        ) +
        1;
    final draft = FacilityReport(
      id: nextId,
      locationTitle: title.trim(),
      issueDetail: description,
      facilityType: type,
      latitude: location.latitude,
      longitude: location.longitude,
      locationSource: location.isFallback ? 'campus' : 'device',
    );
    final remoteId = await api.create(draft);
    // Server contoh dapat mengembalikan id yang sama untuk beberapa POST.
    // Karena itu identitas lokal dan identitas server disimpan terpisah.
    final updated = [draft.copyWith(remoteId: remoteId), ..._reports];
    await store.save(updated);
    _reports = updated;
  });

  Future<void> updateStatus(int id, String status) => _mutate(() async {
    if (!ReportValues.statuses.contains(status) ||
        !_reports.any((report) => report.id == id)) {
      throw ArgumentError('Invalid report status or id');
    }
    final updated = _reports
        .map(
          (report) =>
              report.id == id ? report.copyWith(status: status) : report,
        )
        .toList();
    await store.save(updated);
    _reports = updated;
  });

  Future<void> delete(FacilityReport report) => _mutate(() async {
    await api.delete(report.remoteId ?? report.id);
    final updated = _reports.where((item) => item.id != report.id).toList();
    await store.save(updated);
    _reports = updated;
  });

  /// Cegah dua penulisan bersamaan dan selalu hentikan indikator proses.
  Future<void> _mutate(Future<void> Function() operation) async {
    if (busy || loading || loadFailed) throw StateError('App is not ready');
    busy = true;
    notifyListeners();
    try {
      await operation();
    } finally {
      busy = false;
      notifyListeners();
    }
  }

  @override
  void dispose() {
    api.close();
    super.dispose();
  }
}
