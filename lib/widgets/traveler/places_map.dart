import 'package:flutter/material.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import '../../models/place.dart';
import '../../theme/app_colors.dart';

/// Shows a map with a pin for every place that has coordinates set.
/// Places without lat/long are silently skipped (no crash, no empty pin).
class PlacesMap extends StatelessWidget {
  final List<Place> places;
  final double? height;

  const PlacesMap({super.key, required this.places, this.height = 260});

  @override
  Widget build(BuildContext context) {
    final withCoords = places
        .where((p) => p.latitude != null && p.longitude != null)
        .toList();

    // Default center: roughly the middle of Cambodia, in case nothing
    // has coordinates yet.
    final center = withCoords.isEmpty
        ? const LatLng(12.5657, 104.9910)
        : LatLng(withCoords.first.latitude!, withCoords.first.longitude!);

    final map = FlutterMap(
      options: MapOptions(
        initialCenter: center,
        initialZoom: withCoords.isEmpty ? 6.5 : 11,
      ),
      children: [
        TileLayer(
          urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
          userAgentPackageName: 'com.angkorgo.app',
        ),
        MarkerLayer(
          markers: withCoords.map((p) {
            return Marker(
              point: LatLng(p.latitude!, p.longitude!),
              width: 36,
              height: 36,
              child: const Icon(
                Icons.location_on,
                color: AppColors.saffron400,
                size: 36,
              ),
            );
          }).toList(),
        ),
      ],
    );

    // If a fixed height is given, size it explicitly (phone use case).
    // If not, assume a parent like Expanded is already giving bounded
    // constraints (tablet use case) and just fill that.
    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: height != null ? SizedBox(height: height, child: map) : map,
    );
  }
}
