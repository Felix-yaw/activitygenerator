import 'package:flutter/material.dart';
import 'package:activitygen/models/data.dart';

class ActivityState extends ChangeNotifier {
  Welcome? activity;
  bool isLoading = false;
  String? error;

  Future<void> fetchActivity() async {
    isLoading = true;
    notifyListeners();

    try {
      // API call will go here
      await Future.delayed(const Duration(seconds: 2)); // mock

      activity = Welcome(
        activity: 'Go cycling',
        availability: 0.9,
        type: 'Outdoor',
        participants: 2,
        price: 0.0,
        accessibility: 'High',
        duration: '45 min',
        kidFriendly: true,
        link: '',
        key: 'api_key',
      );
    } catch (e) {
      error = 'Failed to load activity';
    }

    isLoading = false;
    notifyListeners();
  }
}
 
