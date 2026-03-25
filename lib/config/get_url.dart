import 'dart:io';

class ApiConfig {
  static String get baseUrl {
    if (Platform.isAndroid) {
      return 'http://10.13.180.68:3009/person';
    } else {
      return 'http://localhost:3009/person';
    }
  }
}
