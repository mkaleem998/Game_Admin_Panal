class AppConstants {
  // ===== API BASE URL =====
  // Apna domain yahan set karein
  static const String baseUrl = 'https://wt2.42web.io/admin_api';

  // Endpoints
  static const String loginUrl = '$baseUrl/auth/login.php';
  static const String logoutUrl = '$baseUrl/auth/logout.php';
  static const String menuUrl = '$baseUrl/menu.php';
  static const String dashboardUrl = '$baseUrl/dashboard.php';

  // Storage keys
  static const String tokenKey = 'admin_token';
  static const String adminKey = 'admin_data';
}
