class Api {
  Api._();

  static const String baseUrl = 'https://your-api-url.com/api';

  static String destinations = '$baseUrl/destinations';
  static String packages = '$baseUrl/packages';
  static String hotels = '$baseUrl/hotels';
  static String bookings = '$baseUrl/bookings';
  static String login = '$baseUrl/auth/login';
  static String register = '$baseUrl/auth/register';
}
