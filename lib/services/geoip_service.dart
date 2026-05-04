import 'dart:convert';
import 'package:http/http.dart' as http;

class GeoIpService {
  static const String token = "25980|x90QIB5FkL5iUlWjwCFC5HC2owIwqk3b";

  static Future<Map<String, dynamic>?> fetchIp(String ip) async {
    try {
      final response = await http.get(
        Uri.parse("https://api.invertexto.com/v1/geoip/$ip?token=$token"),
      );
      if (response.statusCode == 200) {
        return jsonDecode(response.body);
      }
      return null;
    } catch (e) {
      print("Erro IP API: $e");
      return null;
    }
  }
}