import 'package:flutter/material.dart';
import 'package:quiz_app/QuizApp/style/colors_class.dart';

class TextClass {
  static TextStyle headLineStyle = TextStyle(
    fontSize: 30,
    fontWeight: .bold,
    color: ColorsClass.secondColor,
  );

  static TextStyle con = TextStyle(
    fontSize: 25,
    fontWeight: .bold,
    color: ColorsClass.primaryColor,
  );

  static TextStyle score = TextStyle(
    fontSize: 15,
    fontWeight: .bold,
    color: ColorsClass.questionColor,
  );
}
