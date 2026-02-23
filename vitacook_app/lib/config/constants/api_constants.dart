import 'package:flutter/foundation.dart';

class ApiConstants {
  // Nota: en emulador Android, 'localhost' apunta al propio emulador.
  // Usa 10.0.2.2 para llegar al host donde corre el backend.
  static String get baseUrl {
    const envBaseUrl = String.fromEnvironment(
      'API_BASE_URL',
      defaultValue: '',
    );

    if (envBaseUrl.isNotEmpty) {
      if (kDebugMode) {
        print('🌐 Usando API_BASE_URL desde variable de entorno: $envBaseUrl');
      }
      return envBaseUrl;
    }

    if (kDebugMode) {
      return 'http://10.0.2.2:8000';
    }

    return 'https://api.vitacook.com';
  }

  static const String apiVersion = '/api/v1';

  static const int connectionTimeout = 30000;
  static const int receiveTimeout = 30000;

  static String get recipesEndpoint => '$baseUrl$apiVersion/recipes';
  static String get pantryEndpoint => '$baseUrl$apiVersion/pantry';
}
