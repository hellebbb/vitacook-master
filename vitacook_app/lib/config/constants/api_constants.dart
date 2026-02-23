class ApiConstants {
  // Nota: en emulador Android, 'localhost' apunta al propio emulador.
  // Usa 10.0.2.2 para llegar al host donde corre el backend.
  static const String baseUrl = 'http://10.0.2.2:8000';
  static const String apiVersion = '/api/v1';

  static const int connectionTimeout = 30000;
  static const int receiveTimeout = 30000;

  static String get recipesEndpoint => '$baseUrl$apiVersion/recipes';
  static String get pantryEndpoint => '$baseUrl$apiVersion/pantry';
}
