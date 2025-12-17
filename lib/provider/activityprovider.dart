import 'package:flutter/material.dart';
import 'package:activitygen/models/data.dart';
import 'package:activitygen/services/api_service.dart';

class ActivityState extends ChangeNotifier {
  final ApiService _api = ApiService();

  Welcome activity = Welcome(
    activity: '',
    availability: 0.0,
    type: '',
    participants: 0,
    price: 0.0,
    accessibility: '',
    duration: '',
    kidFriendly: false,
    link: '',
    key: '',
  );

  bool isLoading = false;
  String? error;

  Future<void> fetchActivity({
    String? key,
    String? type,
    int? participants,
  }) async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
       final trimmedKey = key?.trim();
    final trimmedType = type?.trim();

    if (trimmedKey != null && trimmedKey.isNotEmpty) {
      activity = await _api.getActivityByKey(trimmedKey);
    } else if ((trimmedType != null && trimmedType.isNotEmpty) || participants != null) {
      activity = await _api.getActivityByFilter(
        type: trimmedType,
        participants: participants,
      );
    } else {
      // All fields empty -> get random
      activity = await _api.getRandomActivity();
    }
    } catch (e) {
       debugPrint('ERROR: $e');
  error = e.toString();
    }

    isLoading = false;
    notifyListeners();
  }
}
