import 'package:equatable/equatable.dart';

/// Target deployment flavor matching Android product flavors.
enum AppFlavor { dev, staging, prod }

/// Validated non-secret HTTP client environment configuration.
final class ApiEnvironmentConfig extends Equatable {
  const ApiEnvironmentConfig._({
    required this.flavor,
    required this.baseUrl,
    required this.connectTimeout,
    required this.receiveTimeout,
    required this.sendTimeout,
  });

  /// Creates and validates an [ApiEnvironmentConfig].
  ///
  /// Remote hosts must use HTTPS. Plain HTTP is allowed only in [AppFlavor.dev]
  /// for local loopback/emulator hosts (`127.0.0.1`, `localhost`, `10.0.2.2`).
  factory ApiEnvironmentConfig({
    required AppFlavor flavor,
    required String baseUrl,
    Duration connectTimeout = const Duration(seconds: 15),
    Duration receiveTimeout = const Duration(seconds: 20),
    Duration sendTimeout = const Duration(seconds: 20),
  }) {
    final trimmed = baseUrl.trim();
    final uri = Uri.tryParse(trimmed);
    if (uri == null ||
        !uri.isAbsolute ||
        uri.host.isEmpty ||
        uri.hasQuery ||
        uri.hasFragment) {
      throw ArgumentError.value(
        baseUrl,
        'baseUrl',
        'Provide a valid absolute base URL without query or fragment.',
      );
    }

    final isHttps = uri.scheme == 'https';
    final isAllowedLocalHttp =
        flavor == AppFlavor.dev &&
        uri.scheme == 'http' &&
        const <String>{'127.0.0.1', 'localhost', '10.0.2.2'}.contains(uri.host);
    if (!isHttps && !isAllowedLocalHttp) {
      throw ArgumentError.value(
        baseUrl,
        'baseUrl',
        'Remote DareCare APIs must use HTTPS.',
      );
    }

    final normalizedPath = uri.path.endsWith('/') && uri.path.length > 1
        ? uri.path.substring(0, uri.path.length - 1)
        : (uri.path == '/' ? '' : uri.path);
    final normalizedUri = uri.replace(path: normalizedPath);

    return ApiEnvironmentConfig._(
      flavor: flavor,
      baseUrl: normalizedUri.toString(),
      connectTimeout: connectTimeout,
      receiveTimeout: receiveTimeout,
      sendTimeout: sendTimeout,
    );
  }

  /// Android emulator local development preset matching backend port 5208.
  factory ApiEnvironmentConfig.localDev() => ApiEnvironmentConfig(
    flavor: AppFlavor.dev,
    baseUrl: 'http://10.0.2.2:5208',
  );

  /// Render free staging demo preset (synthetic data only).
  factory ApiEnvironmentConfig.stagingDemo() => ApiEnvironmentConfig(
    flavor: AppFlavor.staging,
    baseUrl: 'https://project-kv53.onrender.com',
  );

  final AppFlavor flavor;
  final String baseUrl;
  final Duration connectTimeout;
  final Duration receiveTimeout;
  final Duration sendTimeout;

  @override
  List<Object?> get props => <Object?>[
    flavor,
    baseUrl,
    connectTimeout,
    receiveTimeout,
    sendTimeout,
  ];
}
