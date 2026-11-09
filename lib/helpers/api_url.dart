import 'dart:io' show Platform;
import 'package:flutter/foundation.dart' show kIsWeb;

class ApiUrl {
  // Override this if using a physical device, e.g. "http://192.168.1.10/toko-api/public"
  static String? customBaseUrl;

  static String get baseUrl {
    if (customBaseUrl != null && customBaseUrl!.isNotEmpty) {
      return customBaseUrl!;
    }
    if (kIsWeb) {
      return "http://localhost/toko-api/public";
    }
    if (Platform.isAndroid) {
      // 10.0.2.2 is the default alias to host loopback (localhost) in Android Emulator
      return "http://10.0.2.2/toko-api/public";
    }
    // macOS desktop, iOS Simulator, Linux, Windows
    return "http://localhost/toko-api/public";
  }

  static String registrasi = "$baseUrl/registrasi";
  static String login = "$baseUrl/login";
  static String listProduk = "$baseUrl/produk";
  static String createProduk = "$baseUrl/produk";

  static String detailProduk(int id) {
    return "$baseUrl/produk/$id";
  }

  static String updateProduk(int id) {
    return "$baseUrl/produk/$id";
  }

  static String deleteProduk(int id) {
    return "$baseUrl/produk/$id";
  }
}
