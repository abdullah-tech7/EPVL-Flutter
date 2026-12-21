import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';

enum NetworkType { wifi, mobile, ethernet, vpn, bluetooth, other, none }

class NetworkChecker {
  /// Returns all reported connection types. This does not verify internet access.
  static Future<Set<NetworkType>> connectionTypes() async {
    final results = await Connectivity().checkConnectivity();
    final types = results
        .map(_mapType)
        .where((type) => type != NetworkType.none)
        .toSet();
    return types.isEmpty ? {NetworkType.none} : types;
  }

  /// Checks whether [endpoint] responds to a HEAD request.
  ///
  /// A connection type alone cannot confirm that an internet service is reachable.
  static Future<bool> canReach(
    Uri endpoint, {
    Duration timeout = const Duration(seconds: 3),
  }) async {
    final client = HttpClient()..connectionTimeout = timeout;
    try {
      final response = await () async {
        final request = await client.headUrl(endpoint).timeout(timeout);
        return request.close().timeout(timeout);
      }().timeout(timeout);
      return response.statusCode >= 200 && response.statusCode < 400;
    } catch (_) {
      return false;
    } finally {
      client.close(force: true);
    }
  }

  static NetworkType _mapType(ConnectivityResult result) {
    switch (result) {
      case ConnectivityResult.wifi:
        return NetworkType.wifi;
      case ConnectivityResult.mobile:
        return NetworkType.mobile;
      case ConnectivityResult.ethernet:
        return NetworkType.ethernet;
      case ConnectivityResult.vpn:
        return NetworkType.vpn;
      case ConnectivityResult.bluetooth:
        return NetworkType.bluetooth;
      case ConnectivityResult.none:
        return NetworkType.none;
      default:
        // Keeps this helper compatible with newer connectivity_plus values.
        return NetworkType.other;
    }
  }
}
