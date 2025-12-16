import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/data.dart';




class ApiService {
  static const String baseUrl =
      'https://bored-api.appbrewery.com';

  // 1️⃣ Random activity
  Future<Welcome> getRandomActivity() async {
    final uri = Uri.parse('$baseUrl/random');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return Welcome.fromJson(json.decode(response.body));
    } else {
      throw Exception('Failed to fetch random activity');
    }
  }

  // 2️⃣ Activity by key
  Future<Welcome> getActivityByKey(String key) async {
    final uri = Uri.parse('$baseUrl/activity/$key');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return Welcome.fromJson(json.decode(response.body));
    } else {
      throw Exception('Activity not found');
    }
  }

  // 3️⃣ Activity by filters
  Future<Welcome> getActivityByFilter({
    String? type,
    int? participants,
  }) async {
    final query = <String, String>{};

    if (type != null && type.isNotEmpty) {
      query['type'] = type;
    }
    if (participants != null) {
      query['participants'] = participants.toString();
    }

    final uri = Uri.parse('$baseUrl/activity')
        .replace(queryParameters: query);

    final response = await http.get(uri);

    if (response.statusCode == 200) {
      return Welcome.fromJson(json.decode(response.body));
    } else {
      throw Exception('No activity matches filters');
    }
  }
}
