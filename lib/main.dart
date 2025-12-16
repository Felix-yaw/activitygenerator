import 'package:activitygen/provider/activityprovider.dart';
import 'package:flutter/material.dart';
import 'package:activitygen/screens/activity.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider<ActivityState>(
      create: (_) => ActivityState(),
      child:  MyApp(),
    ),
  );
}



class MyApp extends StatelessWidget {
  final TextEditingController keyController = TextEditingController();
  final TextEditingController typeController = TextEditingController();
  final TextEditingController participantController = TextEditingController();
   MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:  ActivityPage(
        keyController: keyController,
        typeController: typeController,
        participantController: participantController,
      ),
    );
  }
}
