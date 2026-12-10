import 'dart:async';

import 'package:material_ui/material_ui.dart';

import 'l10n/generated/app_localizations.dart';
import 'report_controller.dart';
import 'screens/home_pages.dart';
import 'widgets/report_widgets.dart';

class FacilityApp extends StatefulWidget {
  const FacilityApp({
    super.key,
    required this.controller,
    this.autoLoad = true,
  });
  final ReportController controller;
  // Pengujian dapat memakai data siap pakai tanpa memanggil layanan asli.
  final bool autoLoad;

  @override
  State<FacilityApp> createState() => _FacilityAppState();
}

class _FacilityAppState extends State<FacilityApp> {
  final settings = AppSettings();

  @override
  void initState() {
    super.initState();
    if (widget.autoLoad) unawaited(widget.controller.initialize());
  }

  @override
  void dispose() {
    settings.dispose();
    widget.controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AnimatedBuilder(
    animation: settings,
    builder: (context, _) => MaterialApp(
      debugShowCheckedModeBanner: false,
      onGenerateTitle: (context) => AppLocalizations.of(context).appTitle,
      locale: settings.locale,
      localizationsDelegates: const [
        AppLocalizations.delegate,
        ...GlobalMaterialLocalizations.delegates,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      theme: _theme(Brightness.light),
      darkTheme: _theme(Brightness.dark),
      themeMode: settings.dark ? ThemeMode.dark : ThemeMode.light,
      home: WelcomePage(controller: widget.controller, settings: settings),
    ),
  );

  ThemeData _theme(Brightness brightness) => ThemeData(
    useMaterial3: true,
    colorScheme: ColorScheme.fromSeed(
      seedColor: Colors.deepPurple,
      brightness: brightness,
    ),
    inputDecorationTheme: const InputDecorationTheme(
      border: OutlineInputBorder(),
      alignLabelWithHint: true,
    ),
    appBarTheme: const AppBarTheme(centerTitle: false),
  );
}
