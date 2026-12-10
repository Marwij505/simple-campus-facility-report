import 'package:material_ui/material_ui.dart';

import '../l10n/generated/app_localizations.dart';
import '../models/facility_report.dart';
import '../report_controller.dart';
import '../services/location_service.dart';
import '../widgets/report_widgets.dart';

/// Halaman untuk mengisi laporan baru.
class ReportFormPage extends StatefulWidget {
  const ReportFormPage({
    super.key,
    required this.controller,
    required this.settings,
  });

  final ReportController controller;
  final AppSettings settings;

  @override
  State<ReportFormPage> createState() => _ReportFormPageState();
}

class _ReportFormPageState extends State<ReportFormPage> {
  // Menghubungkan tombol kirim dengan pemeriksaan seluruh kolom form.
  final _formKey = GlobalKey<FormState>();

  // Menyimpan teks yang sedang diketik pengguna.
  final _title = TextEditingController();
  final _detail = TextEditingController();

  // Kategori awal ketika form dibuka.
  String _type = 'Cleanliness';

  // Belum ada koordinat sebelum pengguna menekan tombol lokasi.
  ReportLocation? _location;

  // Penanda proses untuk mencegah penekanan tombol berulang.
  bool _locating = false;
  bool _submitting = false;

  @override
  void dispose() {
    // Melepaskan pengelola teks ketika halaman ditutup.
    _title.dispose();
    _detail.dispose();
    super.dispose();
  }

  /// Mengambil koordinat perangkat atau titik cadangan kampus.
  Future<void> _capture() async {
    setState(() => _locating = true);

    final result = await LocationService().capture();

    // Jangan memperbarui tampilan jika pengguna sudah meninggalkan halaman.
    if (!mounted) {
      return;
    }

    setState(() {
      _location = result;
      _locating = false;
    });

    final l = AppLocalizations.of(context);

    // Pesan membedakan lokasi perangkat dari titik cadangan.
    showMessage(
      context,
      result.isFallback ? l.campusFallback : l.deviceLocation,
    );
  }

  /// Memeriksa form, lalu mengirim dan menyimpan laporan.
  Future<void> _submit() async {
    // Pemeriksaan berhenti jika judul atau detail belum valid.
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final l = AppLocalizations.of(context);

    // Koordinat harus diambil sebelum laporan dikirim.
    if (_location == null) {
      showMessage(context, l.locationRequired);
      return;
    }

    setState(() => _submitting = true);

    try {
      // Controller mengurus pengiriman serta penyimpanan laporan.
      await widget.controller.submit(
        title: _title.text,
        detail: _detail.text,
        type: _type,
        location: _location!,
      );

      // Nilai true memberi tahu halaman utama bahwa laporan berhasil dibuat.
      if (mounted) {
        Navigator.pop(context, true);
      }
    } catch (_) {
      // Form tetap terbuka jika proses gagal.
      if (mounted) {
        showMessage(context, AppLocalizations.of(context).operationError);
      }
    } finally {
      // Selalu hentikan indikator proses jika halaman masih tersedia.
      if (mounted) {
        setState(() => _submitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);

    // Form diblokir sementara ketika lokasi atau pengiriman sedang diproses.
    final blocked = _locating || _submitting;

    // Mengembalikan pesan kesalahan jika kolom kosong atau hanya berisi spasi.
    String? validate(String? value) {
      if (value == null || value.trim().isEmpty) {
        return l.requiredField;
      }

      return null;
    }

    return PopScope(
      // Mencegah halaman ditutup ketika laporan sedang dikirim.
      canPop: !_submitting,
      child: Scaffold(
        appBar: reportAppBar(context, l.newReport, widget.settings),
        body: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 720),
            child: Form(
              key: _formKey,
              child: ListView(
                padding: const EdgeInsets.all(20),
                children: [
                  // Kolom judul atau nama lokasi kendala.
                  TextFormField(
                    key: const Key('location-title'),
                    controller: _title,
                    enabled: !blocked,
                    maxLength: 120,
                    decoration: InputDecoration(
                      labelText: l.locationTitle,
                      hintText: l.enterLocationTitle,
                    ),
                    validator: validate,
                  ),
                  const SizedBox(height: 16),

                  // Kolom penjelasan kendala yang ditemukan.
                  TextFormField(
                    key: const Key('issue-detail'),
                    controller: _detail,
                    enabled: !blocked,
                    minLines: 4,
                    maxLines: 8,
                    maxLength: 2000,
                    decoration: InputDecoration(
                      labelText: l.issueDetail,
                      hintText: l.enterIssueDetail,
                    ),
                    validator: validate,
                  ),
                  const SizedBox(height: 16),

                  // Daftar pilihan kategori fasilitas.
                  DropdownButtonFormField<String>(
                    initialValue: _type,
                    decoration: InputDecoration(labelText: l.facilityType),
                    isExpanded: true,
                    items: ReportValues.types
                        .map(
                          (type) => DropdownMenuItem(
                            value: type,
                            child: Text(typeLabel(l, type)),
                          ),
                        )
                        .toList(),
                    onChanged: blocked
                        ? null
                        : (value) => setState(() => _type = value!),
                  ),

                  const SizedBox(height: 20),
                  Text(l.locationPrivacy),
                  const SizedBox(height: 12),

                  // Meminta koordinat hanya ketika tombol ditekan.
                  OutlinedButton.icon(
                    onPressed: blocked ? null : _capture,
                    icon: _locating
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.my_location),
                    label: Text(_locating ? l.processing : l.captureLocation),
                  ),

                  // Koordinat ditampilkan setelah proses lokasi selesai.
                  if (_location != null)
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SelectableText(
                            '${_location!.latitude.toStringAsFixed(6)}, '
                            '${_location!.longitude.toStringAsFixed(6)}',
                          ),
                          const SizedBox(height: 8),
                          Text(
                            _location!.isFallback
                                ? l.campusFallback
                                : l.deviceLocation,
                          ),
                        ],
                      ),
                    ),

                  const SizedBox(height: 24),

                  // Tombol pengiriman laporan.
                  FilledButton.icon(
                    key: const Key('save-report'),
                    onPressed: blocked ? null : _submit,
                    icon: _submitting
                        ? const SizedBox(
                            width: 18,
                            height: 18,
                            child: CircularProgressIndicator(strokeWidth: 2),
                          )
                        : const Icon(Icons.send_outlined),
                    label: Text(_submitting ? l.processing : l.submitReport),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Halaman detail laporan dan pengubahan status tindak lanjut.
class ReportDetailPage extends StatelessWidget {
  const ReportDetailPage({
    super.key,
    required this.reportId,
    required this.controller,
    required this.settings,
  });

  // Identitas laporan yang dipilih dari daftar.
  final int reportId;

  final ReportController controller;
  final AppSettings settings;

  /// Menyimpan status baru dan menampilkan hasilnya.
  Future<void> _update(BuildContext context, String status) async {
    try {
      await controller.updateStatus(reportId, status);

      if (context.mounted) {
        showMessage(context, AppLocalizations.of(context).statusSaved);
      }
    } catch (_) {
      if (context.mounted) {
        showMessage(context, AppLocalizations.of(context).operationError);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      // Tampilan detail ikut berubah ketika status tersimpan.
      animation: controller,
      builder: (context, _) {
        final l = AppLocalizations.of(context);

        // Cari laporan menggunakan identitas lokalnya.
        final matching = controller.reports.where(
          (item) => item.id == reportId,
        );

        final report = matching.isEmpty ? null : matching.first;

        return Scaffold(
          appBar: reportAppBar(context, l.reportDetail, settings),
          body: report == null
              ? Center(child: Text(l.notFound))
              : ListView(
                  padding: const EdgeInsets.all(24),
                  children: [
                    // Judul lokasi.
                    Text(
                      report.locationTitle,
                      style: Theme.of(context).textTheme.headlineSmall
                          ?.copyWith(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 12),

                    // Label berwarna sesuai status laporan.
                    Wrap(children: [StatusBadge(status: report.status)]),
                    const SizedBox(height: 20),

                    // Rincian masalah.
                    Text(
                      l.issueDetail,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),
                    SelectableText(report.issueDetail),
                    const SizedBox(height: 20),

                    // Kategori dan penanda laporan contoh.
                    Text(
                      '${l.facilityType}: '
                      '${typeLabel(l, report.facilityType)}',
                    ),
                    if (report.isSample) Text(l.sampleData),

                    const Divider(height: 32),

                    // Informasi koordinat.
                    Text(
                      l.location,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 8),

                    // Data contoh dari server tidak mempunyai lokasi perangkat.
                    if (report.locationSource == 'unknown')
                      Text(l.unknownLocation)
                    else ...[
                      SelectableText(
                        '${report.latitude.toStringAsFixed(6)}, '
                        '${report.longitude.toStringAsFixed(6)}',
                      ),
                      Text(
                        report.locationSource == 'campus'
                            ? l.campusLocation
                            : l.deviceLocation,
                      ),
                    ],

                    const Divider(height: 32),

                    Text(
                      l.updateStatus,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 12),

                    // Pilihan Pending, Handling, dan Done.
                    Wrap(
                      spacing: 10,
                      runSpacing: 10,
                      children: ReportValues.statuses
                          .map(
                            (status) => ChoiceChip(
                              label: Text(statusLabel(l, status)),
                              selected: report.status == status,

                              // Status aktif dan proses berjalan tidak
                              // dapat dipilih kembali.
                              onSelected:
                                  controller.busy || report.status == status
                                  ? null
                                  : (_) => _update(context, status),
                            ),
                          )
                          .toList(),
                    ),

                    // Indikator selama perubahan sedang disimpan.
                    if (controller.busy)
                      const Padding(
                        padding: EdgeInsets.only(top: 16),
                        child: LinearProgressIndicator(),
                      ),
                  ],
                ),
        );
      },
    );
  }
}
