class UrlService {
  // Base URL
  static const String baseUrl = 'https://api.example.com';

  // API Endpoints
  static const String login = '/auth/login';
  static const String register = '/auth/register';
  static const String fetchUser = '/user/profile';

  // Future support for multiple environments can be added here
  // Example:
  // static const String devBaseUrl = 'https://dev.api.example.com';
  // static const String prodBaseUrl = 'https://api.example.com';
}
