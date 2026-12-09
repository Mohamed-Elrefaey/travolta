import 'dart:async';

import 'package:flutter/material.dart';
import 'package:travolta_nti/auth/login_page.dart';

class Splashscreen extends StatefulWidget {
  const new({super.key});

  @override
  State<Splashscreen> createState() => _SplashscreenState();
}

class _SplashscreenState extends State<Splashscreen> {
  @override
  void initState() {
    super.initState();

    Timer(Duration(seconds: 3), () {
      if (!mounted) return;
      Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute(builder: (context) => LoginPage()));
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFF3951),
      body: Center(
        child: Column(
          spacing: 22,
          mainAxisAlignment: .center,
          children: [
            Image.asset('assets/images/logo.png'),
            Image.asset('assets/images/icon-name.png'),
          ],
        ),
      ),
    );
  }
}
