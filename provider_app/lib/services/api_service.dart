import 'dart:convert';
import 'package:http/http.dart' as http;

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:8000/api';

  Future<List<dynamic>> getMyBookings(String providerId) async {
    // To be implemented on backend: get bookings for a specific provider
    final url = Uri.parse('$baseUrl/bookings/provider/$providerId');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  Future<bool> updateJobStatus(String bookingId, String status) async {
    final url = Uri.parse('$baseUrl/bookings/$bookingId/status');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'status': status}),
      );
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}
