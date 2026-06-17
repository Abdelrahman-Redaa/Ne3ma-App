import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

import '../../../../core/constants/map_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/location_service.dart';

class LocationMapPicker extends StatefulWidget {
  const LocationMapPicker({
    super.key,
    this.onLocationChanged,
  });

  final ValueChanged<LatLng>? onLocationChanged;

  @override
  State<LocationMapPicker> createState() => _LocationMapPickerState();
}

class _LocationMapPickerState extends State<LocationMapPicker> {
  final _locationService = LocationService();
  GoogleMapController? _mapController;
  LatLng _selectedPosition = const LatLng(
    MapConstants.defaultLatitude,
    MapConstants.defaultLongitude,
  );
  bool _isLoading = true;

  @override
  void initState() {
    super.initState();
    _initLocation();
  }

  Future<void> _initLocation() async {
    final position = await _locationService.getCurrentPosition();
    if (!mounted) return;

    setState(() {
      _selectedPosition = position;
      _isLoading = false;
    });

    widget.onLocationChanged?.call(position);
    await _mapController?.animateCamera(
      CameraUpdate.newLatLngZoom(position, MapConstants.defaultZoom),
    );
  }

  Future<void> _goToCurrentLocation() async {
    setState(() => _isLoading = true);
    final position = await _locationService.getCurrentPosition();
    if (!mounted) return;

    setState(() {
      _selectedPosition = position;
      _isLoading = false;
    });

    widget.onLocationChanged?.call(position);
    await _mapController?.animateCamera(
      CameraUpdate.newLatLngZoom(position, MapConstants.defaultZoom),
    );
  }

  void _onCameraIdle() async {
    if (_mapController == null) return;
    final bounds = await _mapController!.getVisibleRegion();
    final center = LatLng(
      (bounds.northeast.latitude + bounds.southwest.latitude) / 2,
      (bounds.northeast.longitude + bounds.southwest.longitude) / 2,
    );

    setState(() => _selectedPosition = center);
    widget.onLocationChanged?.call(center);
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.center,
      children: [
        GoogleMap(
          initialCameraPosition: CameraPosition(
            target: _selectedPosition,
            zoom: MapConstants.defaultZoom,
          ),
          myLocationEnabled: true,
          myLocationButtonEnabled: false,
          zoomControlsEnabled: false,
          mapToolbarEnabled: false,
          compassEnabled: false,
          onMapCreated: (controller) => _mapController = controller,
          onCameraIdle: _onCameraIdle,
        ),
        const Icon(
          Icons.location_on,
          size: 44,
          color: AppColors.primary,
        ),
        Positioned(
          bottom: 12,
          right: 12,
          child: FloatingActionButton.small(
            heroTag: 'current_location',
            backgroundColor: AppColors.cardBackground,
            onPressed: _isLoading ? null : _goToCurrentLocation,
            child: const Icon(
              Icons.my_location,
              color: AppColors.primary,
            ),
          ),
        ),
        if (_isLoading)
          Container(
            color: Colors.black.withValues(alpha: 0.08),
            child: const Center(
              child: CircularProgressIndicator(color: AppColors.primary),
            ),
          ),
      ],
    );
  }

  @override
  void dispose() {
    _mapController?.dispose();
    super.dispose();
  }
}
