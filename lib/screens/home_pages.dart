import 'package:material_ui/material_ui.dart';

import '../config.dart';
import '../l10n/generated/app_localizations.dart';
import '../models/facility_report.dart';
import '../report_controller.dart';
import '../widgets/report_widgets.dart';
import 'report_pages.dart';

/// Halaman pembuka yang menampilkan identitas mahasiswa
/// dan tombol untuk masuk ke layanan pelaporan.
class WelcomePage extends StatelessWidget {
  const WelcomePage({
    super.key,
    required this.controller,
    required this.settings,
  });

  // Pengelola data laporan.
  final ReportController controller;

  // Pengaturan bahasa dan tema aplikasi.
  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    // Mengambil teks sesuai bahasa yang sedang dipilih.
    final l = AppLocalizations.of(context);

    return Scaffold(
      appBar: reportAppBar(context, l.appTitle, settings),
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(28),
          child: ConstrainedBox(
            // Membatasi lebar isi agar nyaman dibaca di layar besar.
            constraints: const BoxConstraints(maxWidth: 560),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(
                  Icons.apartment_rounded,
                  size: 88,
                  color: Theme.of(context).colorScheme.primary,
                ),
                const SizedBox(height: 24),

                // Judul dan penjelasan singkat aplikasi.
                Text(
                  l.welcomeTitle,
                  style: Theme.of(context).textTheme.headlineMedium
                      ?.copyWith(fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 16),
                Text(
                  l.welcomeBody,
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
                const SizedBox(height: 24),

                // Identitas mahasiswa diambil dari satu berkas konfigurasi.
                const Text(
                  AppConfig.studentName,
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                Text('${l.studentId}: ${AppConfig.studentId}'),
                Text('${l.classLabel}: ${AppConfig.className}'),
                Text('${l.packageLabel}: ${AppConfig.examPackage}'),
                Text(l.evenId),
                const SizedBox(height: 28),

                // Halaman pembuka diganti dengan halaman utama.
                FilledButton.icon(
                  key: const Key('enter-app'),
                  onPressed: () => Navigator.pushReplacement(
                    context,
                    MaterialPageRoute<void>(
                      builder: (_) =>
                          HomeShell(controller: controller, settings: settings),
                    ),
                  ),
                  icon: const Icon(Icons.arrow_forward),
                  label: Text(l.enterApp),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Wadah halaman utama dan navigasi bawah.
/// Indeks 0 menampilkan laporan, sedangkan indeks 1 menampilkan pengaturan.
class HomeShell extends StatefulWidget {
  const HomeShell({
    super.key,
    required this.controller,
    required this.settings,
  });

  final ReportController controller;
  final AppSettings settings;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  // Halaman yang pertama kali ditampilkan adalah daftar laporan.
  int selected = 0;

  /// Membuka form dan menunggu hasil penyimpanannya.
  Future<void> _openForm() async {
    final success = await Navigator.push<bool>(
      context,
      MaterialPageRoute<bool>(
        builder: (_) => ReportFormPage(
          controller: widget.controller,
          settings: widget.settings,
        ),
      ),
    );

    // mounted memastikan halaman masih tersedia setelah proses menunggu.
    if (success == true && mounted) {
      showMessage(context, AppLocalizations.of(context).saved);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return AnimatedBuilder(
      // Tampilan diperbarui ketika controller memberi tahu perubahan data.
      animation: widget.controller,
      builder: (context, _) {
        final c = widget.controller;

        // Form hanya dapat dibuka ketika data siap dan tidak sedang diproses.
        final ready = !c.loading && !c.loadFailed && !c.busy;

        return Scaffold(
          appBar: reportAppBar(
            context,
            selected == 0 ? l.appTitle : l.reportSummary,
            widget.settings,
          ),
          body: Column(
            children: [
              // Indikator proses saat ada perubahan data yang sedang disimpan.
              if (c.busy) const LinearProgressIndicator(),
              Expanded(
                child: selected == 0
                    ? ReportsList(controller: c, settings: widget.settings)
                    : SummaryPage(controller: c, settings: widget.settings),
              ),
            ],
          ),

          // Tombol tambah hanya ditampilkan pada halaman daftar laporan.
          floatingActionButton: selected == 0
              ? FloatingActionButton.extended(
                  key: const Key('submit-report'),
                  onPressed: ready ? _openForm : null,
                  icon: const Icon(Icons.add),
                  label: Text(l.submitReport),
                )
              : null,

          // Navigasi bawah sesuai ketentuan nomor mahasiswa genap.
          bottomNavigationBar: BottomNavigationBar(
            currentIndex: selected,
            onTap: (index) => setState(() => selected = index),
            items: [
              BottomNavigationBarItem(
                icon: const Icon(Icons.view_list_outlined),
                label: l.reports,
              ),
              BottomNavigationBarItem(
                icon: const Icon(Icons.insights_outlined),
                label: l.settings,
              ),
            ],
          ),
        );
      },
    );
  }
}

/// Halaman daftar laporan dengan kartu berbingkai.
class ReportsList extends StatelessWidget {
  const ReportsList({
    super.key,
    required this.controller,
    required this.settings,
  });

  final ReportController controller;
  final AppSettings settings;

  /// Meminta konfirmasi sebelum menghapus laporan.
  Future<void> _delete(BuildContext context, FacilityReport report) async {
    // Hentikan proses jika pengguna membatalkan atau halaman sudah ditutup.
    if (!await confirmDelete(context) || !context.mounted) {
      return;
    }

    try {
      await controller.delete(report);

      // Kurung kurawal membuat isi kondisi menjadi blok yang jelas.
      if (context.mounted) {
        showMessage(context, AppLocalizations.of(context).deleted);
      }
    } catch (_) {
      // Tampilkan pesan kegagalan hanya jika halaman masih tersedia.
      if (context.mounted) {
        showMessage(context, AppLocalizations.of(context).operationError);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    // Tampilan ketika data masih dimuat.
    if (controller.loading) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const CircularProgressIndicator(),
            const SizedBox(height: 16),
            Text(l.loading),
          ],
        ),
      );
    }

    // Tampilan ketika pemuatan data gagal.
    if (controller.loadFailed) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(l.loadError, textAlign: TextAlign.center),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: controller.initialize,
                child: Text(l.retry),
              ),
            ],
          ),
        ),
      );
    }

    // Tampilan ketika belum ada laporan atau semua laporan sudah dihapus.
    if (controller.reports.isEmpty) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Text(l.emptyReports),
        ),
      );
    }

    // Membangun kartu untuk setiap laporan.
    return ListView.builder(
      // Ruang bawah mencegah kartu terakhir tertutup tombol tambah.
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 100),
      itemCount: controller.reports.length,
      itemBuilder: (context, index) {
        final report = controller.reports[index];

        return Card(
          margin: const EdgeInsets.only(bottom: 12),
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: BorderSide(color: Theme.of(context).colorScheme.outline),
          ),
          child: InkWell(
            key: ValueKey('report-${report.id}'),

            // Menekan kartu membuka halaman detail laporan tersebut.
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (_) => ReportDetailPage(
                  reportId: report.id,
                  controller: controller,
                  settings: settings,
                ),
              ),
            ),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          report.locationTitle,
                          style: const TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),

                      // Tombol hapus dinonaktifkan selama proses data berjalan.
                      IconButton(
                        tooltip: l.delete,
                        onPressed: controller.busy
                            ? null
                            : () => _delete(context, report),
                        icon: const Icon(Icons.delete_outline),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Detail lengkap tetap dapat dibaca di halaman detail.
                  Text(
                    report.issueDetail,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                  const SizedBox(height: 12),

                  // Wrap memungkinkan label turun baris pada layar sempit.
                  Wrap(
                    spacing: 12,
                    runSpacing: 8,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    children: [
                      StatusBadge(status: report.status),
                      Text(typeLabel(l, report.facilityType)),
                    ],
                  ),

                  // Menandai laporan yang berasal dari layanan contoh.
                  if (report.isSample)
                    Padding(
                      padding: const EdgeInsets.only(top: 8),
                      child: Text(
                        l.sampleData,
                        style: Theme.of(context).textTheme.labelSmall,
                      ),
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

/// Halaman ringkasan status, bahasa, tema, dan profil pelapor.
class SummaryPage extends StatelessWidget {
  const SummaryPage({
    super.key,
    required this.controller,
    required this.settings,
  });

  final ReportController controller;
  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text(l.reportSummary, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text('${l.allReports}: ${controller.reports.length}'),

        // Menampilkan jumlah laporan untuk setiap status.
        for (final status in ReportValues.statuses)
          Card(
            child: ListTile(
              title: Row(children: [StatusBadge(status: status)]),
              trailing: Text(
                '${controller.counts[status]}',
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          ),

        const SizedBox(height: 20),
        Text(l.settings, style: Theme.of(context).textTheme.titleLarge),

        // Mengaktifkan atau menonaktifkan mode gelap.
        SwitchListTile(
          title: Text(l.darkMode),
          value: settings.dark,
          onChanged: (_) => settings.toggleTheme(),
        ),

        // Mengganti bahasa seluruh antarmuka aplikasi.
        DropdownButtonFormField<String>(
          key: ValueKey(settings.locale.languageCode),
          initialValue: settings.locale.languageCode,
          decoration: InputDecoration(labelText: l.language),
          items: const [
            DropdownMenuItem(value: 'en', child: Text('English')),
            DropdownMenuItem(value: 'id', child: Text('Bahasa Indonesia')),
          ],
          onChanged: (code) {
            // Nilai kosong tidak diteruskan ke pengaturan bahasa.
            if (code != null) {
              settings.changeLanguage(code);
            }
          },
        ),

        const SizedBox(height: 24),
        Text(l.profile, style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 12),

        // Informasi pelapor.
        Text('${l.fullName}: ${AppConfig.studentName}'),
        Text('${l.studentId}: ${AppConfig.studentId}'),
        Text('${l.classLabel}: ${AppConfig.className}'),
        Text('${l.packageLabel}: ${AppConfig.examPackage}'),
        Text(l.evenId),
        const Text(AppConfig.campus),

        const SizedBox(height: 24),
        Text(l.storageNote),
      ],
    );
  }
}
