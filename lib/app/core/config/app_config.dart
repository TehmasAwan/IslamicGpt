/// ============================================================
/// ISLAMIC GPT - APP CONFIGURATION
/// ============================================================
///
/// 👤 FOR TESTING (Same WiFi):
/// 1. On Windows, open CMD and type: ipconfig
/// 2. Look for "IPv4 Address" (e.g., 192.168.1.3)
/// 3. Update the URL below with your IP
///
/// 🌐 FOR SHARING WITH OTHERS:
/// Deploy backend to Railway/Render, then use that URL
///
/// ============================================================
library;

class AppConfig {
  // ============ CHANGE YOUR IP HERE ============
  // Format: http://YOUR_IP:4566/api
  // Example: http://192.168.1.3:4566/api
  static const String baseUrl = 'http://192.168.1.3:4566/api';

  // For Cloud Deployment (uncomment and use this):
  // static const String baseUrl = 'https://your-app.railway.app/api';
}
