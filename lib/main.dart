import 'package:flutter/material.dart';
import 'package:flutter_gricplant_project_ui/pages/welcome_page.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'App Gricplant',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        textTheme: GoogleFonts.mulishTextTheme(),
        useMaterial3: true,
      ),
      home: WelcomePage(),
    );
  }
}
