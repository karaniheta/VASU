import 'package:flutter/material.dart';
import 'package:vasu/screens/home_screen.dart';
import 'package:vasu/screens/login.dart';
import 'package:vasu/screens/splashscreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(

        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),

      ),
      debugShowCheckedModeBanner: false,
      home:  SplashScreen(),
    );
  }
}

