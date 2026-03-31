import 'dart:convert';
import 'package:http/http.dart' as http;

class PrayerService {
  Future<Map<String, dynamic>> getPrayerTimes() async {
    // API Jakarta, Indonesia
    const url = 'https://api.aladhan.com/v1/timingsByCity?city=Jakarta&country=Indonesia';
    
    try {
      final response = await http.get(Uri.parse(url));
      if (response.statusCode == 200) {
        return json.decode(response.body)['data']['timings'];
      }
      throw Exception('Gagal ambil data');
    } catch (e) {
      throw Exception('Koneksi Error: $e');
    }
  }
}