import 'dart:convert';
import 'package:http/http.dart' as http;
import '../service_model.dart';

class ApiService {
  static const String baseUrl = 'http://localhost:8000/api'; // For Web

  Future<List<ServiceProvider>> getAllProviders() async {
    final url = Uri.parse('$baseUrl/providers/');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        List<dynamic> data = json.decode(response.body);
        return data.map((json) => ServiceProvider(
          id: json['id'],
          name: json['name'],
          category: json['category'],
          rating: json['rating'].toDouble(),
          reviews: json['reviews'] ?? 0,
          pricePerHour: json['price_per_hour'].toDouble(),
          imageUrl: json['image_url'] ?? '',
          experience: '${json['experience_years']} Years',
          experienceYears: json['experience_years'],
          location: json['location'],
          isVerified: json['is_verified'],
        )).toList();
      }
      return [];
    } catch (e) {
      return [];
    }
  }

  Future<bool> verifyProvider(String providerId) async {
    final url = Uri.parse('$baseUrl/providers/$providerId/verify');
    try {
      final response = await http.patch(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({'is_verified': true}),
      );
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }

  Future<Map<String, dynamic>> getAdminStats() async {
    final url = Uri.parse('$baseUrl/admin/stats');
    try {
      final response = await http.get(url);
      if (response.statusCode == 200) {
        return json.decode(response.body);
      }
      return {};
    } catch (e) {
      return {};
    }
  }
}
