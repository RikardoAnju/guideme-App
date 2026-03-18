class ApiEndpoints {
  // ─── Auth ────────────────────────────────────────────────────────────────
  static String get register           => '/auth/register';
  static String get login              => '/auth/login';
  static String get verifyEmail        => '/auth/verify-email';
  static String get resendVerification => '/auth/resend-verification';
  static String get resetPassword      => '/auth/reset-password';
  static String get changePassword     => '/auth/change-password';

  // ─── User ────────────────────────────────────────────────────────────────
  static String get userProfile   => '/user/profile';
  static String get updateProfile => '/user/profile';
}