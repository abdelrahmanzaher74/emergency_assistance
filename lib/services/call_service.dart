import 'package:flutter/services.dart';
import 'package:url_launcher/url_launcher.dart';

class CallService {
  /// Opens the phone dialer. Returns false on a device that has no dialer.
  static Future<bool> call(String number) async {
    try {
      return await launchUrl(Uri(scheme: 'tel', path: number));
    } on PlatformException {
      return false;
    }
  }
}
