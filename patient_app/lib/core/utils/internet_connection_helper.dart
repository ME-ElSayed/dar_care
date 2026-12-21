import 'dart:async';
import 'dart:io';

import 'package:app_core/app_core.dart';

/// Callback that checks whether the device currently has network reachability.
typedef ConnectivityProbe = Future<bool> Function();

/// Lightweight network reachability helper returning Dar Care's [Result] type.
final class InternetConnectionHelper {
  InternetConnectionHelper({ConnectivityProbe? probe})
    : _probe = probe ?? _defaultDnsProbe;

  final ConnectivityProbe _probe;

  /// Checks reachability and returns [Success] or [FailureResult] with
  /// [NetworkFailure].
  Future<Result<void>> checkConnection() async {
    try {
      final hasAccess = await _probe();
      if (hasAccess) {
        return const Success<void>(null);
      }
      return const FailureResult<void>(
        NetworkFailure(
          message: 'No internet connection. Check your network and try again.',
        ),
      );
    } on Object catch (error) {
      return FailureResult<void>(
        NetworkFailure(
          message:
              'Unable to verify network connectivity (${error.runtimeType}).',
        ),
      );
    }
  }

  static Future<bool> _defaultDnsProbe() async {
    final result = await InternetAddress.lookup('example.com')
        .timeout(const Duration(seconds: 3));
    return result.isNotEmpty && result.first.rawAddress.isNotEmpty;
  }
}

/// Convenience helper matching NutriVision's `checkInternetConnection()` API
/// using Dar Care's [Result] and [NetworkFailure] primitives.
Future<Result<void>> checkInternetConnection({ConnectivityProbe? probe}) {
  return InternetConnectionHelper(probe: probe).checkConnection();
}
