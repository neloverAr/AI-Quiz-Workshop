import 'package:ai_quiz/screens/home_screen.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:get/get.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: 'Flutter Demo',
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
      theme: ThemeData(
        textTheme: GoogleFonts.poppinsTextTheme(),
        useMaterial3: false,
        appBarTheme: AppBarTheme(
          titleSpacing: 24,
          backgroundColor:Colors.transparent,
          foregroundColor: Colors.black,
          elevation: 0,
          centerTitle: false,
        ),
      ),
    );
  }
}