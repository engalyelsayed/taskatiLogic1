// ignore_for_file: unused_import

import 'package:flutter/material.dart';
import 'package:taskati_app/screens/auth_screen.dart';
import 'package:taskati_app/screens/home_screen.dart';
import 'package:taskati_app/screens/splash_screen.dart';

import 'package:taskati_app/widgets/custom_card.dart';

class TaskatiApp extends StatelessWidget {
  const TaskatiApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:AuthScreen()
    );
  }
}