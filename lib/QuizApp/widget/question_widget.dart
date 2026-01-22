import 'package:flutter/material.dart';
import 'package:quiz_app/QuizApp/style/colors_class.dart';

class QuestionWidget extends StatelessWidget {
  final String text;
  const QuestionWidget({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return SizedBox(
      height: size.height * 0.20,
      width: double.infinity,
      child: Card(
        color: ColorsClass.secondColor,
        elevation: 30,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        child: Center(
          child: Text(
            text,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: ColorsClass.questionColor,
              fontSize: 20,
              fontWeight: .bold,
            ),
          ),
        ),
      ),
    );
  }
}
