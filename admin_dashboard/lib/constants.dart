class AppConstants {
  static const String appName = 'ServiceHub';
  
  // API Endpoints (Placeholders)
  static const String baseUrl = 'https://api.servicehub.com/v1'; // To be updated once backend is live
  static const String loginEndpoint = '$baseUrl/auth/login';
  static const String verifyOtpEndpoint = '$baseUrl/auth/verify-otp';
  static const String fetchServicesEndpoint = '$baseUrl/services';
  static const String createBookingEndpoint = '$baseUrl/bookings';
  
  // Storage Keys
  static const String tokenKey = 'auth_token';
  static const String userDataKey = 'user_data';
  
  // Assets
  static const String logoPath = 'assets/images/logo.png';
  static const String loginIllustration = 'assets/images/login_illustration.png';
}
