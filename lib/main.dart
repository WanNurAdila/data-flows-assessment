import 'package:data_flows_assessment/screens/screens.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MyApp());
}

final ThemeData _themeData = ThemeData(
  scaffoldBackgroundColor: Colors.white,
  textTheme: GoogleFonts.robotoTextTheme(),
);

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: const MainShell(), theme: _themeData);
  }
}
