import 'dart:convert';
import 'dart:io';

import 'package:path_provider/path_provider.dart';

import '../models/facility_report.dart';
import 'report_store.dart';

class PlatformReportStore implements ReportStore {
  Future<File> _file() async {
    final directory = await getApplicationDocumentsDirectory();
    return File('${directory.path}/facility_reports.json');
  }

  @override
  Future<List<FacilityReport>?> load() async {
    final file = await _file();
    // null berarti instalasi baru; [] berarti pengguna sudah menghapus semua.
    if (!await file.exists()) return null;
    final rows = jsonDecode(await file.readAsString()) as List<dynamic>;
    return rows
        .map(
          (row) =>
              FacilityReport.fromJson(Map<String, dynamic>.from(row as Map)),
        )
        .toList();
  }

  @override
  Future<void> save(List<FacilityReport> reports) async {
    final file = await _file();
    // Tulis ke berkas sementara dahulu agar berkas utama tidak terpotong
    // jika penulisan gagal. Setelah lengkap, gantikan berkas utamanya.
    final temporary = File('${file.path}.tmp');
    await temporary.writeAsString(
      jsonEncode(reports.map((report) => report.toJson()).toList()),
      flush: true,
    );
    await temporary.rename(file.path);
  }
}
