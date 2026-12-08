class ApiConfig {
  ApiConfig._();

  // Mengarah langsung ke URL ngrok backend kamu
  static const String baseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://primary-graduate-quail.ngrok-free.dev/api',
  );

  static const Duration timeout = Duration(seconds: 15);
}