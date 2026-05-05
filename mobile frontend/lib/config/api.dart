class ApiConfig {
  static const String baseUrl = 'http://localhost:5000/api';
  
  // Auth endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String verifyEmail = '/auth/verify-email';
  static const String forgotPassword = '/auth/forgot-password';
  static const String resetPassword = '/auth/reset-password';
  static const String me = '/auth/me';

  // Diagnosis endpoints
  static const String diagnosis = '/diagnosis';
  static const String diagnosisHistory = '/diagnosis/history';

  // Dashboard & Weather
  static const String dashboard = '/dashboard';
  static const String weather = '/weather';
}
