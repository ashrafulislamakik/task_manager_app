import 'dart:async';

import 'package:flutter/material.dart';

import 'auth/login.dart';


class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() =>
      _SplashScreenState();
}

class _SplashScreenState
    extends State<SplashScreen> {

  @override
  void initState() {

    super.initState();

    Timer(
      const Duration(seconds: 2),

          () {

        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) =>
            const LoginScreen(),
          ),
        );

      },

    );

  }

  @override
  Widget build(BuildContext context) {

    return const Scaffold(

      body: Center(

        child: Column(

          mainAxisAlignment:
          MainAxisAlignment.center,

          children: [

            Icon(
              Icons.menu_book,
              size: 100,
            ),

            SizedBox(height: 20),

            Text(
              'Task Manager',
              style: TextStyle(
                fontSize: 28,
                fontWeight:
                FontWeight.bold,
              ),
            ),

          ],

        ),

      ),

    );
  }
}