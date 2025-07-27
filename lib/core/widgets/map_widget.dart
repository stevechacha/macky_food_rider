import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import '../theme/app_theme.dart';

class MapWidget extends StatefulWidget {
  final double height;
  final double? latitude;
  final double? longitude;
  final String? routeName;

  const MapWidget({
    super.key,
    this.height = 150,
    this.latitude,
    this.longitude,
    this.routeName,
  });

  @override
  State<MapWidget> createState() => _MapWidgetState();
}

class _MapWidgetState extends State<MapWidget> {
  GoogleMapController? _mapController;
  
  // Default coordinates for Abuja, Nigeria
  static const CameraPosition _defaultPosition = CameraPosition(
    target: LatLng(9.0820, 8.6753), // Abuja coordinates
    zoom: 12.0,
  );

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.height,
      width: double.infinity,
      child: ClipRRect(
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppTheme.radius12),
        ),
        child: GoogleMap(
          initialCameraPosition: _defaultPosition,
          onMapCreated: (GoogleMapController controller) {
            _mapController = controller;
          },
          markers: _createMarkers(),
          zoomControlsEnabled: false,
          mapToolbarEnabled: false,
          myLocationEnabled: false,
          myLocationButtonEnabled: false,
          compassEnabled: false,
          mapType: MapType.normal,
        ),
      ),
    );
  }

  Set<Marker> _createMarkers() {
    if (widget.latitude != null && widget.longitude != null) {
      return {
        Marker(
          markerId: MarkerId(widget.routeName ?? 'route'),
          position: LatLng(widget.latitude!, widget.longitude!),
          infoWindow: InfoWindow(
            title: widget.routeName ?? 'Route Location',
          ),
        ),
      };
    }
    return {};
  }
}

class MapPlaceholder extends StatelessWidget {
  final double height;
  final String? routeName;

  const MapPlaceholder({
    super.key,
    this.height = 150,
    this.routeName,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height,
      width: double.infinity,
      decoration: BoxDecoration(
        color: AppTheme.divider,
        borderRadius: const BorderRadius.vertical(
          top: Radius.circular(AppTheme.radius12),
        ),
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.map,
            size: 40,
            color: AppTheme.textSecondary,
          ),
          const SizedBox(height: AppTheme.spacing8),
          Text(
            routeName ?? 'Map View',
            style: AppTheme.body2.copyWith(
              color: AppTheme.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
} 