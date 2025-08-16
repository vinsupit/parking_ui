import 'dart:async';

import 'package:flutter/material.dart';
import 'package:parking/style/color/color.dart';
import 'package:parking/style/font%20style/fontstyle.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 3),
            () => Navigator.pushNamed(context,'/loginscreen'));
  }
  @override
  Widget build(BuildContext context) {

    return Scaffold(
      backgroundColor: ParkingColors.secondary,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            'Welcome To',
            style: ParkingStyle.heading(
                color: Colors.white, fntweight: FontWeight.bold),
          ),
          SizedBox(
            height: 5,
          ),
          Text(
            'Vinsup Parking',
            style: ParkingStyle.splashheading(
                color: Colors.white, fntweight: FontWeight.bold),
          ),
          SizedBox(
            height: 20,
          ),
          Center(
              child: CircleAvatar(
                  backgroundColor: Colors.white,
                  radius: 150,
                  child: Image(
                    image: AssetImage('assets/images/c1.png'),
                    height: 250,
                  ))),
        ],
      ),
    );
  }
}
