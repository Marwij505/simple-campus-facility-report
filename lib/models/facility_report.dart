/// Nilai disimpan dalam bahasa yang tetap. Hanya label tampilannya diterjemahkan.
abstract final class ReportValues {
  static const statuses = ['Pending', 'Handling', 'Done'];
  static const types = ['Cleanliness', 'Electricity', 'Classroom'];
}

/// Satu objek mewakili satu laporan fasilitas.
/// id adalah identitas lokal unik; remoteId adalah identitas dari layanan contoh.
class FacilityReport {
  const FacilityReport({
    required this.id,
    required this.locationTitle,
    required this.issueDetail,
    required this.facilityType,
    this.status = 'Pending',
    this.latitude = 0,
    this.longitude = 0,
    this.remoteId,
    this.isSample = false,
    this.locationSource = 'unknown',
  });

  final int id;
  final int? remoteId;
  final String locationTitle;
  final String issueDetail;
  final String facilityType;
  final String status;
  final double latitude;
  final double longitude;
  final bool isSample;
  // device = lokasi perangkat, campus = titik cadangan, unknown = belum tersedia.
  final String locationSource;

  /// Bisa membaca format komentar dari server maupun format berkas lokal.
  factory FacilityReport.fromJson(Map<String, dynamic> json) {
    final id = (json['id'] as num).toInt();
    final type =
        json['facilityType'] as String? ??
        ReportValues.types[(id - 1).abs() % ReportValues.types.length];
    final status = json['status'] as String? ?? 'Pending';
    if (!ReportValues.types.contains(type) ||
        !ReportValues.statuses.contains(status)) {
      throw const FormatException('Invalid report category or status');
    }
    return FacilityReport(
      id: id,
      remoteId:
          (json['remoteId'] as num?)?.toInt() ??
          (json.containsKey('locationTitle') ? null : id),
      locationTitle: (json['locationTitle'] ?? json['name']) as String,
      issueDetail: (json['issueDetail'] ?? json['body']) as String,
      facilityType: type,
      status: status,
      latitude: (json['latitude'] as num?)?.toDouble() ?? 0,
      longitude: (json['longitude'] as num?)?.toDouble() ?? 0,
      isSample: json['isSample'] as bool? ?? !json.containsKey('locationTitle'),
      locationSource: json['locationSource'] as String? ?? 'unknown',
    );
  }

  /// Format ini mempertahankan semua informasi saat aplikasi ditutup.
  Map<String, dynamic> toJson() => {
    'id': id,
    'remoteId': remoteId,
    'locationTitle': locationTitle,
    'issueDetail': issueDetail,
    'facilityType': facilityType,
    'status': status,
    'latitude': latitude,
    'longitude': longitude,
    'isSample': isSample,
    'locationSource': locationSource,
  };

  FacilityReport copyWith({int? id, int? remoteId, String? status}) =>
      FacilityReport(
        id: id ?? this.id,
        remoteId: remoteId ?? this.remoteId,
        locationTitle: locationTitle,
        issueDetail: issueDetail,
        facilityType: facilityType,
        status: status ?? this.status,
        latitude: latitude,
        longitude: longitude,
        isSample: isSample,
        locationSource: locationSource,
      );
}

/// Fungsi murni: tidak membutuhkan internet atau tampilan untuk diuji.
Map<String, int> countStatuses(Iterable<FacilityReport> reports) {
  final counts = {for (final status in ReportValues.statuses) status: 0};
  for (final report in reports) {
    counts[report.status] = (counts[report.status] ?? 0) + 1;
  }
  return counts;
}
