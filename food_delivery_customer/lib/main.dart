import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'core/config/environment.dart';
import 'app.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  // Initialize environment (change to EnvironmentType.production for production)
  try {
    await Environment.initialize(EnvironmentType.development);
  } catch (e) {
    debugPrint('Error initializing environment: $e');
    // Continue with default values if initialization fails
  }
  
  // TODO: Initialize Firebase
  // await Firebase.initializeApp();
  
  // TODO: Initialize Hive for local storage
  // await Hive.initFlutter();
  
  runApp(
    const ProviderScope(
      child: MyApp(),
    ),
  );
}
