import 'dart:io';

class ApiConfig {
  static String get baseUrl {
    if (Platform.isAndroid) {
      return 'http://10.0.2.2:8000';
    } else if (Platform.isIOS) {
      return 'http://localhost:8000';
    } else {
      return 'http://localhost:8000';
    }
  }
  
  static String get baseUrlForPhysicalDevice {
    return 'http://YOUR_COMPUTER_IP:8000';
  }
}

