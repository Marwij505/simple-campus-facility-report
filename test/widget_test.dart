import 'package:material_ui/material_ui.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:simple_campus_facility_report/app.dart';
import 'package:simple_campus_facility_report/models/facility_report.dart';
import 'package:simple_campus_facility_report/report_controller.dart';
import 'package:simple_campus_facility_report/services/report_api.dart';
import 'package:simple_campus_facility_report/services/report_store.dart';

class WidgetStore implements ReportStore {
  @override
  Future<List<FacilityReport>?> load() async => List.generate(
    3,
    (index) => FacilityReport(
      id: index + 1,
      locationTitle: 'Room ${index + 1}',
      issueDetail: 'Fixture for interface testing.',
      facilityType: 'Cleanliness',
      status: ['Pending', 'Handling', 'Done'][index],
    ),
  );
  @override
  Future<void> save(List<FacilityReport> reports) async {}
}

Future<void> openApp(WidgetTester tester) async {
  // Tampilkan ketiga kartu sekaligus agar tes badge tidak bergantung scroll.
  tester.view.physicalSize = const Size(1080, 1600);
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);
  final controller = ReportController(
    api: ReportApi(client: MockClient((_) async => http.Response('{}', 200))),
    store: WidgetStore(),
  );
  await controller.initialize();
  await tester.pumpWidget(FacilityApp(controller: controller, autoLoad: false));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('onboarding shows student identity and English by default', (
    tester,
  ) async {
    await openApp(tester);
    expect(find.text('Campus Facility Report (#050)'), findsOneWidget);
    expect(find.textContaining('20240801050'), findsOneWidget);
    expect(find.byKey(const Key('enter-app')), findsOneWidget);
  });

  testWidgets('home shows all status badges, title and bottom navigation', (
    tester,
  ) async {
    await openApp(tester);
    await tester.tap(find.byKey(const Key('enter-app')));
    await tester.pumpAndSettle();
    expect(find.text('Campus Facility Report (#050)'), findsOneWidget);
    expect(find.byKey(const ValueKey('badge-Pending')), findsOneWidget);
    expect(find.byKey(const ValueKey('badge-Handling')), findsOneWidget);
    expect(find.byKey(const ValueKey('badge-Done')), findsOneWidget);
    expect(find.byType(BottomNavigationBar), findsOneWidget);
    expect(find.byKey(const Key('submit-report')), findsOneWidget);
  });

  testWidgets('empty form displays validation messages', (tester) async {
    await openApp(tester);
    await tester.tap(find.byKey(const Key('enter-app')));
    await tester.pumpAndSettle();
    await tester.tap(find.byKey(const Key('submit-report')));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.byKey(const Key('save-report')));
    await tester.tap(find.byKey(const Key('save-report')));
    await tester.pumpAndSettle();
    expect(find.text('This field cannot be empty.'), findsNWidgets(2));
  });

  testWidgets('language changes labels and theme switch changes brightness', (
    tester,
  ) async {
    await openApp(tester);
    await tester.tap(find.byKey(const Key('enter-app')));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    await tester.tap(find.byType(DropdownButtonFormField<String>));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bahasa Indonesia').last);
    await tester.pumpAndSettle();
    expect(find.text('Ringkasan Laporan (#050)'), findsOneWidget);
    expect(find.text('Menunggu'), findsOneWidget);
    await tester.tap(find.byKey(const Key('theme-switch')));
    await tester.pumpAndSettle();
    final context = tester.element(find.byType(BottomNavigationBar));
    expect(Theme.of(context).brightness, Brightness.dark);
    expect(tester.takeException(), isNull);
  });
}
