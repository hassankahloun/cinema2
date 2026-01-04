import 'package:flutter/material.dart';
import 'home.dart';
void main() {
  runApp(const CinemaApp());
}
class CinemaApp extends StatelessWidget {
  const CinemaApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}
