import 'dart:convert';
import 'package:http/http.dart' as http;
import '../models/data.dart';

class ApiService {
  static const String baseUrl = 'https://bored-api.appbrewery.com';

  // 1️⃣ Random activity
  Future<Welcome> getRandomActivity() async {
    final uri = Uri.parse('$baseUrl/random');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return Welcome.fromJson(data);
    } else {
      throw Exception('Failed to fetch random activity');
    }
  }

  // 2️⃣ Activity by key
  Future<Welcome> getActivityByKey(String key) async {
    final uri = Uri.parse('$baseUrl/activity/$key');
    final response = await http.get(uri);

    if (response.statusCode == 200) {
      final data = json.decode(response.body);
      return Welcome.fromJson(data);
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

  final uri = Uri.https('bored-api.appbrewery.com', '/filter', query);
  final response = await http.get(uri);

  if (response.statusCode == 200) {
    final data = json.decode(response.body); // root is List<dynamic>
    if (data is List && data.isNotEmpty) {
      // Pick the first activity from the list
      final firstActivity = data.first as Map<String, dynamic>;
      return Welcome.fromJson(firstActivity);
    } else {
      throw Exception('No activity matches filters');
    }
  } else {
    throw Exception('Failed to fetch filtered activity');
  }
}
}