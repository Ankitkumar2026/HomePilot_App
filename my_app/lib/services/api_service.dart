import 'package:http/http.dart' as http;

class ApiService {
  static const String base =
      "https://parachute-curliness-deliverer.ngrok-free.dev";

  static const String token = "12345SECRET";

  static Map<String, String> headers = {
    "Authorization": token,
    "ngrok-skip-browser-warning": "true"
  };

  static Future<bool> toggle() async {
    try {
      final res = await http.get(
        Uri.parse("$base/toggle"),
        headers: headers,
      );
      return res.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  static Future<bool> brightness(int val) async {
    try {
      final res = await http.get(
        Uri.parse("$base/brightness?val=$val"),
        headers: headers,
      );
      return res.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  static Future<String> getStatus() async {
    try {
      final res = await http.get(
        Uri.parse("$base/status"),
        headers: headers,
      );
      return res.body;
    } catch (e) {
      return "error";
    }
  }
}