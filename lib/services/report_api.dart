import 'dart:convert';

import 'package:http/http.dart' as http;

import '../models/facility_report.dart';

/// Mengurus komunikasi jaringan, bukan mengatur tampilan aplikasi.
class ReportApi {
  ReportApi({http.Client? client}) : _client = client ?? http.Client();
  final http.Client _client;
  static const _base = 'https://jsonplaceholder.typicode.com/comments';
  static const _timeout = Duration(seconds: 25);

  Future<List<FacilityReport>> fetchInitial() async {
    final response = await _client
        .get(Uri.parse('$_base?_limit=5'))
        .timeout(_timeout);
    _check(response);
    final rows = jsonDecode(utf8.decode(response.bodyBytes)) as List<dynamic>;
    return rows
        .map(
          (row) =>
              FacilityReport.fromJson(Map<String, dynamic>.from(row as Map)),
        )
        .toList();
  }

  Future<int> create(FacilityReport report) async {
    final response = await _client
        .post(
          Uri.parse(_base),
          headers: {'Content-Type': 'application/json; charset=UTF-8'},
          body: jsonEncode({
            'name': report.locationTitle,
            'body': report.issueDetail,
            'facilityType': report.facilityType,
            'status': report.status,
            'latitude': report.latitude,
            'longitude': report.longitude,
            'postId': 1,
          }),
        )
        .timeout(_timeout);
    _check(response);
    final result = jsonDecode(utf8.decode(response.bodyBytes)) as Map;
    return (result['id'] as num).toInt();
  }

  Future<void> delete(int remoteId) async {
    final response = await _client
        .delete(Uri.parse('$_base/$remoteId'))
        .timeout(_timeout);
    _check(response);
  }

  void _check(http.Response response) {
    if (response.statusCode < 200 || response.statusCode >= 300) {
      throw http.ClientException('Server returned ${response.statusCode}');
    }
  }

  void close() => _client.close();
}
