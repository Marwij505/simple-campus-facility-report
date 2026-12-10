import 'package:material_ui/material_ui.dart';

import '../config.dart';
import '../l10n/generated/app_localizations.dart';

/// Pengaturan selama aplikasi berjalan. Setiap awal membuka aplikasi: Inggris.
class AppSettings extends ChangeNotifier {
  bool dark = false;
  Locale locale = const Locale('en');

  void toggleTheme() {
    dark = !dark;
    notifyListeners();
  }

  void changeLanguage(String code) {
    locale = Locale(code);
    notifyListeners();
  }
}

AppBar reportAppBar(BuildContext context, String title, AppSettings settings) {
  return AppBar(
    title: Text(
      '$title (#${AppConfig.studentSuffix})',
      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700),
      maxLines: 2,
    ),
    actions: [
      Semantics(
        label: AppLocalizations.of(context).darkMode,
        child: Switch(
          key: const Key('theme-switch'),
          value: settings.dark,
          onChanged: (_) => settings.toggleTheme(),
        ),
      ),
    ],
  );
}

String statusLabel(AppLocalizations l, String status) => switch (status) {
  'Handling' => l.handling,
  'Done' => l.done,
  _ => l.pending,
};

String typeLabel(AppLocalizations l, String type) => switch (type) {
  'Electricity' => l.electricity,
  'Classroom' => l.classroom,
  _ => l.cleanliness,
};

class StatusBadge extends StatelessWidget {
  const StatusBadge({super.key, required this.status});
  final String status;

  @override
  Widget build(BuildContext context) {
    final color = switch (status) {
      'Handling' => Colors.blue.shade800,
      'Done' => Colors.green.shade800,
      _ => Colors.orange.shade900,
    };
    return Container(
      key: ValueKey('badge-$status'),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        statusLabel(AppLocalizations.of(context), status),
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }
}

/// Notifikasi singkat sesudah berhasil atau gagal melakukan tindakan.
void showMessage(BuildContext context, String text) {
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(text)));
}

Future<bool> confirmDelete(BuildContext context) async {
  final l = AppLocalizations.of(context);
  return await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(l.delete),
          content: Text(l.deleteQuestion),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context, false),
              child: Text(l.cancel),
            ),
            FilledButton(
              onPressed: () => Navigator.pop(context, true),
              child: Text(l.delete),
            ),
          ],
        ),
      ) ??
      false;
}
