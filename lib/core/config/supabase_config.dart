import 'dart:developer' as developer;
import 'package:flutter/foundation.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Configuration manager for Supabase.
///
/// Connects DoctorHub Mobile to the existing DoctorDashboard Web Supabase backend.
/// Supports development and production environments through compile-time
/// environment variables (`--dart-define`), with default production credentials.
///
/// IMPORTANT:
/// - Never place the Supabase `service_role` or secret key in this application.
/// - Only use the public publishable key for client applications.
class SupabaseConfig {
  SupabaseConfig._();

  /// DoctorDashboard Web Supabase Project Credentials
  static const String _defaultUrl = 'https://txgnetvpapytckcagxgw.supabase.co';
  static const String _defaultPublishableKey =
      'sb_publishable_QV2_PAqU24FAIjwZUqtB3Q_KoyUkDnt';

  /// Compile-time environment configuration with safe fallbacks
  static String get supabaseUrl {
    const fromEnv = String.fromEnvironment('SUPABASE_URL');
    return fromEnv.isNotEmpty ? fromEnv : _defaultUrl;
  }

  /// Supports both SUPABASE_PUBLISHABLE_KEY and SUPABASE_ANON_KEY dart-defines
  static String get supabasePublishableKey {
    const fromPub = String.fromEnvironment("SUPABASE_PUBLISHABLE_KEY");
    if (fromPub.isNotEmpty) return fromPub;
    const fromAnon = String.fromEnvironment("SUPABASE_ANON_KEY");
    if (fromAnon.isNotEmpty) return fromAnon;
    return _defaultPublishableKey;
  }

  /// Environment mode (development / production)
  static const String environment = String.fromEnvironment(
    'APP_ENV',
    defaultValue: kReleaseMode ? 'production' : 'development',
  );

  static bool _isInitialized = false;

  /// Validates whether a URL has a valid HTTP/HTTPS scheme and a host
  static bool _isValidUrl(String url) {
    final uri = Uri.tryParse(url.trim());
    if (uri == null) return false;
    return (uri.scheme == 'http' || uri.scheme == 'https') &&
        uri.host.isNotEmpty;
  }

  /// Check whether valid credentials have been provided
  static bool get isConfigured =>
      _isValidUrl(supabaseUrl) && supabasePublishableKey.isNotEmpty;

  /// Safe accessor for the SupabaseClient instance
  static SupabaseClient get client {
    if (!_isInitialized) {
      throw StateError(
        'Supabase has not been initialized. Ensure SupabaseConfig.initialize() '
        'is called in main() before accessing the client.',
      );
    }
    return Supabase.instance.client;
  }

  /// Initialize Supabase only once before runApp()
  static Future<void> initialize({
    String? customUrl,
    String? customPublishableKey,
  }) async {
    if (_isInitialized) {
      developer.log(
        'Supabase is already initialized. Skipping re-initialization.',
        name: 'SupabaseConfig',
      );
      return;
    }

    final url = (customUrl ?? supabaseUrl).trim();
    final publishableKey = (customPublishableKey ?? supabasePublishableKey)
        .trim();

    if (!_isValidUrl(url) || publishableKey.isEmpty) {
      developer.log(
        '⚠️ Supabase credentials have not been configured properly.\n'
        'URL: "$url", Key length: ${publishableKey.length}\n'
        'Please verify the URL and Publishable Key from your DoctorDashboard Web Supabase project.',
        name: 'SupabaseConfig',
        level: 900,
      );
      return;
    }

    try {
      await Supabase.initialize(
        url: url,
        publishableKey: publishableKey,
        authOptions: const FlutterAuthClientOptions(
          authFlowType: AuthFlowType.pkce,
        ),
        debug: !kReleaseMode,
      );
      _isInitialized = true;
      developer.log(
        '✅ Supabase connected to DoctorDashboard backend ($url)',
        name: 'SupabaseConfig',
      );
    } catch (e, stackTrace) {
      developer.log(
        '❌ Failed to initialize Supabase: $e',
        name: 'SupabaseConfig',
        error: e,
        stackTrace: stackTrace,
        level: 1000,
      );
    }
  }

  /// Check whether Supabase is successfully initialized
  static bool get isInitialized => _isInitialized;
}
