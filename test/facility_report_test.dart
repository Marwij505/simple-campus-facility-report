import 'package:flutter_test/flutter_test.dart';
import 'package:simple_campus_facility_report/models/facility_report.dart';

void main() {
  test('fromJson maps /comments and supplies default values', () {
    final report = FacilityReport.fromJson({
      'id': 1,
      'postId': 1,
      'name': 'Room 304',
      'body': 'The floor is dirty.',
    });
    expect(report.id, 1);
    expect(report.remoteId, 1);
    expect(report.locationTitle, 'Room 304');
    expect(report.issueDetail, 'The floor is dirty.');
    expect(report.facilityType, 'Cleanliness');
    expect(report.status, 'Pending');
    expect(report.latitude, 0.0);
    expect(report.longitude, 0.0);
    expect(report.isSample, isTrue);
    expect(report.locationSource, 'unknown');
  });

  test('toJson and fromJson preserve local data and separate server id', () {
    const original = FacilityReport(
      id: 6,
      remoteId: 501,
      locationTitle: 'Library',
      issueDetail: 'Broken chair',
      facilityType: 'Classroom',
      status: 'Handling',
      latitude: -6.17,
      longitude: 106.99,
      locationSource: 'device',
    );
    final restored = FacilityReport.fromJson(original.toJson());
    expect(restored.toJson(), original.toJson());
  });

  test('countStatuses calculates Pending, Handling and Done', () {
    final reports = List.generate(
      4,
      (index) => FacilityReport(
        id: index + 1,
        locationTitle: 'Room',
        issueDetail: 'Issue',
        facilityType: 'Cleanliness',
        status: ['Pending', 'Handling', 'Done', 'Pending'][index],
      ),
    );
    expect(countStatuses(reports), {'Pending': 2, 'Handling': 1, 'Done': 1});
    expect(countStatuses([]), {'Pending': 0, 'Handling': 0, 'Done': 0});
  });

  test('copyWith updates status without changing original', () {
    const original = FacilityReport(
      id: 1,
      locationTitle: 'A',
      issueDetail: 'B',
      facilityType: 'Electricity',
    );
    expect(original.copyWith(status: 'Done').status, 'Done');
    expect(original.status, 'Pending');
  });

  test('corrupt status is rejected instead of silently counted', () {
    expect(
      () => FacilityReport.fromJson({
        'id': 1,
        'name': 'A',
        'body': 'B',
        'status': 'Invalid',
      }),
      throwsFormatException,
    );
  });
}
