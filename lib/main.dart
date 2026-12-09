import 'package:flutter/material.dart';
import 'package:travolta_nti/Screens/splash_screen.dart';

void main() {
  runApp(TravelloApp());
}

class TravelloApp extends StatelessWidget {
  const TravelloApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: Splashscreen());
  }
}
