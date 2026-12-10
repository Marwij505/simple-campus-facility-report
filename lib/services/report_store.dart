// Android/desktop memakai berkas. Browser memakai penyimpanan browser.
import 'store_native.dart'
    if (dart.library.js_interop) 'store_web.dart'
    as platform;
import '../models/facility_report.dart';

/// Antarmuka kecil ini membuat pengujian tidak perlu memakai penyimpanan asli.
abstract interface class ReportStore {
  Future<List<FacilityReport>?> load();
  Future<void> save(List<FacilityReport> reports);
}

ReportStore createReportStore() => platform.PlatformReportStore();
