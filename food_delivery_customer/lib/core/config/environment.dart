import 'package:flutter_dotenv/flutter_dotenv.dart';

enum EnvironmentType { development, production }

class Environment {
  static EnvironmentType _currentEnvironment = EnvironmentType.development;
  
  static EnvironmentType get current => _currentEnvironment;
  
  static Future<void> initialize(EnvironmentType env) async {
    _currentEnvironment = env;
    
    String envFile;
    switch (env) {
      case EnvironmentType.development:
        envFile = '.env.development';
        break;
      case EnvironmentType.production:
        envFile = '.env.production';
        break;
    }
    
    await dotenv.load(fileName: envFile);
  }
  
  // Environment variables
  static String get apiBaseUrl => dotenv.env['API_BASE_URL'] ?? '';
  static String get appName => dotenv.env['APP_NAME'] ?? 'Food Delivery';
  static bool get enableLogging => 
      dotenv.env['ENABLE_LOGGING']?.toLowerCase() == 'true';
  static String get firebaseProjectId => dotenv.env['FIREBASE_PROJECT_ID'] ?? '';
  
  // Helper methods
  static bool get isDevelopment => _currentEnvironment == EnvironmentType.development;
  static bool get isProduction => _currentEnvironment == EnvironmentType.production;
}
