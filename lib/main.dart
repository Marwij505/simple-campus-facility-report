import 'package:flutter/widgets.dart';

import 'app.dart';
import 'report_controller.dart';
import 'services/report_api.dart';
import 'services/report_store.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  runApp(
    FacilityApp(
      controller: ReportController(
        api: ReportApi(),
        store: createReportStore(),
      ),
    ),
  );
}
