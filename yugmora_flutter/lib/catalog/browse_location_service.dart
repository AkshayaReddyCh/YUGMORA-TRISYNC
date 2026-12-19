import 'dart:async';
import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:geolocator/geolocator.dart';
import 'package:http/http.dart' as http;

import 'catalog.dart';

enum LocationProblem implements Exception {
  disabled,
  denied,
  permanentlyDenied,
  unavailable,
}

abstract interface class BrowseLocationProvider {
  Future<BrowseLocation> locate();
  bool get supportsSettings;
  Future<bool> openSettings(LocationProblem problem);
}

abstract interface class DevicePosition {
  Future<bool> enabled();
  Future<LocationPermission> permission();
  Future<LocationPermission> requestPermission();
  Future<GeoPoint> currentPoint();
}

class GeolocatorDevicePosition implements DevicePosition {
  const GeolocatorDevicePosition();

  @override
  Future<bool> enabled() => Geolocator.isLocationServiceEnabled();

  @override
  Future<LocationPermission> permission() => Geolocator.checkPermission();

  @override
  Future<LocationPermission> requestPermission() =>
      Geolocator.requestPermission();

  @override
  Future<GeoPoint> currentPoint() async {
    final position = await Geolocator.getCurrentPosition(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        timeLimit: Duration(seconds: 15),
      ),
    );
    return GeoPoint(position.latitude, position.longitude);
  }
}

class CurrentLocationService implements BrowseLocationProvider {
  const CurrentLocationService({
    this.device = const GeolocatorDevicePosition(),
    this.reverse = reverseDeviceLocation,
  });

  final DevicePosition device;
  final Future<BrowseLocation> Function(GeoPoint point) reverse;

  @override
  bool get supportsSettings =>
      !kIsWeb &&
      (defaultTargetPlatform == TargetPlatform.android ||
          defaultTargetPlatform == TargetPlatform.iOS);

  @override
  Future<bool> openSettings(LocationProblem problem) async {
    if (!supportsSettings) return false;
    try {
      return problem == LocationProblem.disabled
          ? await Geolocator.openLocationSettings()
          : await Geolocator.openAppSettings();
    } on Exception {
      return false;
    }
  }

  @override
  Future<BrowseLocation> locate() async {
    final GeoPoint point;
    try {
      if (!await device.enabled()) throw LocationProblem.disabled;

      var permission = await device.permission();
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.unableToDetermine) {
        permission = await device.requestPermission();
      }
      if (permission == LocationPermission.deniedForever) {
        throw LocationProblem.permanentlyDenied;
      }
      if (permission == LocationPermission.denied) throw LocationProblem.denied;

      point = await device.currentPoint();
      if (!point.latitude.isFinite ||
          !point.longitude.isFinite ||
          point.latitude.abs() > 90 ||
          point.longitude.abs() > 180) {
        throw LocationProblem.unavailable;
      }
    } on PermissionDeniedException {
      throw LocationProblem.denied;
    } on LocationServiceDisabledException {
      throw LocationProblem.disabled;
    } on UnsupportedError {
      throw LocationProblem.unavailable;
    } on Exception catch (error) {
      if (error is LocationProblem) rethrow;
      throw LocationProblem.unavailable;
    }

    try {
      return await reverse(point);
    } on Exception {
      return BrowseLocation(point: point);
    }
  }
}

// Called only for a consenting user's freshly acquired position. The API
// otherwise falls back to IP geolocation, so always supply both coordinates.
Future<BrowseLocation> reverseDeviceLocation(GeoPoint point) async {
  final response = await http
      .get(
        Uri.https('api.bigdatacloud.net', '/data/reverse-geocode-client', {
          'latitude': point.latitude.toString(),
          'longitude': point.longitude.toString(),
          'localityLanguage': 'en',
        }),
      )
      .timeout(const Duration(seconds: 6));
  if (response.statusCode != 200) {
    throw const FormatException('Address lookup failed');
  }
  return parseLocationAddress(point, jsonDecode(response.body));
}

BrowseLocation parseLocationAddress(GeoPoint point, Object? response) {
  if (response is! Map<String, dynamic>) {
    throw const FormatException('Invalid address response');
  }
  String? text(String key) {
    final value = response[key];
    return value is String && value.trim().isNotEmpty ? value.trim() : null;
  }

  final state = text('principalSubdivision');
  final code = text('principalSubdivisionCode')?.toUpperCase();
  final country = text('countryCode')?.toUpperCase();
  return BrowseLocation(
    point: point,
    locality: text('locality'),
    city: text('city'),
    state: state,
    isTelangana:
        code == 'IN-TS' ||
        code == 'IN-TG' ||
        (country == 'IN' && state?.toLowerCase() == 'telangana'),
  );
}
