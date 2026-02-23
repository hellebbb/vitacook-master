class ApiConstants {
  static const String baseUrl = 'http://localhost:8000';
  static const String apiVersion = '/api/v1';
  
  static const int connectionTimeout = 30000;
  static const int receiveTimeout = 30000;
  
  static String get recipesEndpoint => '$baseUrl$apiVersion/recipes';
  static String get pantryEndpoint => '$baseUrl$apiVersion/pantry';
}
