import 'package:flutter/material.dart';
import 'package:plantdesease/home_screen.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'dart:async';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Supabase.initialize(
    url: 'https://bkaohaiedpoghvrmsbam.supabase.co/',
    anonKey: 'eyJhbGciOiJIUzI1NiIsInR5cCI6IkpXVCJ9.eyJpc3MiOiJzdXBhYmFzZSIsInJlZiI6ImJrYW9oYWllZHBvZ2h2cm1zYmFtIiwicm9sZSI6ImFub24iLCJpYXQiOjE3NDI5MzU3MjgsImV4cCI6MjA1ODUxMTcyOH0.3-l8ZPxVneVnASCHSYJJBT37B-SNXnXfCTuLj4E3ofg',
  );
  runApp(const PlantDisease());
}

class PlantDisease extends StatelessWidget {
  const PlantDisease({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Plant Disease Detection',
      theme: ThemeData(
        primarySwatch: Colors.green,
      ),
      home: const SplashScreen(),
    );
  }
}

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Timer(const Duration(seconds: 5), () {
      Navigator.of(context).pushReplacement(
        MaterialPageRoute(builder: (context) => const HomeScreen()),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.green,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/splash.gif'
            ),
          ],
        ),
      ),
    );
  }
}
