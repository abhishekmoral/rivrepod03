import 'package:flutter/material.dart';

import 'WeatherScreen.dart';
class Homescreen extends StatelessWidget {
  const Homescreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) => const WeatherScreen(),
              ),
            );
          },
          child: const Text("Go to Weather Screen"),
        ),
      ),
    );
  }
}
