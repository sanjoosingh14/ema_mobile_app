class AppConstants {
  // API Configuration
  static const String baseUrl = 'https://api.ycompany.com/v1';
  static const int connectTimeout = 30000; // ms
  static const int receiveTimeout = 30000; // ms

  // Hive Box Names
  static const String productsBoxName = 'products';
  static const String cartBoxName = 'cart';
  static const String usersBoxName = 'users';
  static const String cacheBoxName = 'cache';

  // Error Messages
  static const String noInternetMessage = 'No internet connection. Showing cached data.';
  static const String serverErrorMessage = 'Server error. Please try again later.';
  static const String unknownErrorMessage = 'Unknown error occurred.';

  // Cache Duration (in hours)
  static const int cacheDurationHours = 24;
}
