import 'package:flutter/material.dart';
import 'package:quiz_app/QuizApp/quiz_app.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
       home: QuizApp());
  }
}
