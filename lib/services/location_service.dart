import 'package:geolocator/geolocator.dart';

import '../config.dart';

class ReportLocation {
  const ReportLocation(
    this.latitude,
    this.longitude, {
    required this.isFallback,
  });
  final double latitude;
  final double longitude;
  final bool isFallback;
}

class LocationService {
  /// Lokasi hanya diminta saat tombol ditekan, bukan terus dilacak.
  Future<ReportLocation> capture() async {
    try {
      if (!await Geolocator.isLocationServiceEnabled()) return _campus;
      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return _campus;
      }
      final position = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(
          accuracy: LocationAccuracy.high,
          timeLimit: Duration(seconds: 15),
        ),
      );
      return ReportLocation(
        position.latitude,
        position.longitude,
        isFallback: false,
      );
    } catch (_) {
      // Izin ditolak, waktu habis, atau lokasi tidak tersedia: gunakan kampus.
      return _campus;
    }
  }

  static const _campus = ReportLocation(
    AppConfig.campusLatitude,
    AppConfig.campusLongitude,
    isFallback: true,
  );
}
