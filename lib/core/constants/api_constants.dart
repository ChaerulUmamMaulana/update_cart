class ApiConstants {
  static const String baseUrl = 'http://10.144.140.136:8080/v1';
 
  // Auth endpoints
  static const String verifyToken = '/auth/verify-token';
 
  // Product endpoints
  static const String products = '/products';
 
  // Timeoutq
  static const int connectTimeout = 15000;
  static const int receiveTimeout = 15000;
}

