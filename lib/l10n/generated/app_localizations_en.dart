// ignore_for_file: deprecated_member_use

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get appTitle => 'Campus Facility Report';

  @override
  String get welcomeTitle => 'A better campus starts with a report.';

  @override
  String get welcomeBody =>
      'Report campus cleanliness and facility issues, then follow their progress.';

  @override
  String get enterApp => 'Enter reporting service';

  @override
  String get reports => 'Reports';

  @override
  String get submitReport => 'Submit Report';

  @override
  String get newReport => 'New Report';

  @override
  String get reportDetail => 'Report Detail';

  @override
  String get reportSummary => 'Report Summary';

  @override
  String get settings => 'Settings';

  @override
  String get locationTitle => 'Location Title';

  @override
  String get issueDetail => 'Issue Detail';

  @override
  String get facilityType => 'Facility Type';

  @override
  String get cleanliness => 'Cleanliness';

  @override
  String get electricity => 'Electricity & Air Conditioning';

  @override
  String get classroom => 'Classroom Facilities';

  @override
  String get pending => 'Pending';

  @override
  String get handling => 'Handling';

  @override
  String get done => 'Done';

  @override
  String get location => 'Location';

  @override
  String get captureLocation => 'Capture coordinates';

  @override
  String get locationRequired => 'Capture coordinates before submitting.';

  @override
  String get deviceLocation => 'Device coordinates captured.';

  @override
  String get campusFallback =>
      'Location unavailable. Using the campus reference point, not a device measurement.';

  @override
  String get unknownLocation =>
      'No coordinates supplied by the sample service.';

  @override
  String get campusLocation => 'Campus reference point (fallback)';

  @override
  String get darkMode => 'Dark Mode';

  @override
  String get language => 'Language';

  @override
  String get delete => 'Delete';

  @override
  String get cancel => 'Cancel';

  @override
  String get deleteQuestion =>
      'Delete this report? This removes the local record after the server responds.';

  @override
  String get emptyReports => 'No reports yet. Create your first report.';

  @override
  String get loading => 'Loading reports...';

  @override
  String get loadError =>
      'Could not load reports. Check the connection and retry. Stored data has not been overwritten.';

  @override
  String get operationError =>
      'The operation failed. Check the connection or storage, then retry.';

  @override
  String get retry => 'Retry';

  @override
  String get saved => 'Report submitted and saved.';

  @override
  String get deleted => 'Report deleted.';

  @override
  String get statusSaved => 'Report status saved.';

  @override
  String get requiredField => 'This field cannot be empty.';

  @override
  String get enterLocationTitle => 'Example: Air conditioner in Room 304';

  @override
  String get enterIssueDetail =>
      'Describe the issue. Your student ID is added automatically.';

  @override
  String get status => 'Status';

  @override
  String get updateStatus => 'Update Status';

  @override
  String get profile => 'Reporter Profile';

  @override
  String get studentId => 'Student ID';

  @override
  String get fullName => 'Full Name';

  @override
  String get classLabel => 'Class';

  @override
  String get packageLabel => 'Exam Package';

  @override
  String get evenId => 'Even student ID';

  @override
  String get sampleData => 'Sample service data';

  @override
  String get storageNote =>
      'Reports and status changes are saved on this device. The online service simulates changes.';

  @override
  String get notFound => 'This report is no longer available.';

  @override
  String get processing => 'Processing...';

  @override
  String get allReports => 'Total Reports';

  @override
  String get locationPrivacy =>
      'Coordinates are requested only when you press the location button.';
}
