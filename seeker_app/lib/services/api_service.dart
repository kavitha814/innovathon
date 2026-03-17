import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/service_model.dart';

class ApiService {
  static const String baseUrl = 'http://10.0.2.2:8000/api'; // For Android emulator

  Future<List<ServiceProvider>> getProviders({String? category}) async {
    final url = category != null 
      ? Uri.parse('$baseUrl/providers/?category=$category')
      : Uri.parse('$baseUrl/providers/');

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
      } else {
        throw Exception('Failed to load providers');
      }
    } catch (e) {
      throw Exception('Error: $e');
    }
  }

  Future<bool> createBooking(String seekerId, String providerId, double amount) async {
    final url = Uri.parse('$baseUrl/bookings/');
    try {
      final response = await http.post(
        url,
        headers: {'Content-Type': 'application/json'},
        body: json.encode({
          'seeker_id': seekerId,
          'provider_id': providerId,
          'service_type': 'General',
          'booking_time': DateTime.now().toIso8601String(),
          'total_amount': amount,
        }),
      );
      return response.statusCode == 200;
    } catch (e) {
      return false;
    }
  }
}
