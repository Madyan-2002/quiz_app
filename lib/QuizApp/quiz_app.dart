import 'package:flutter/material.dart';
import 'package:quiz_app/QuizApp/Data/data_base.dart';
import 'package:quiz_app/QuizApp/style/colors_class.dart';
import 'package:quiz_app/QuizApp/style/text_class.dart';
import 'package:quiz_app/QuizApp/widget/answer_widget.dart';
import 'package:quiz_app/QuizApp/widget/question_widget.dart';

class QuizApp extends StatefulWidget {
  @override
  State<QuizApp> createState() => _QuizApp();
}

class _QuizApp extends State<QuizApp> {
  int choiceIndex = -1;
  int index = 0;
  int score = 0;

  void resetQuiz() {
    setState(() {
      index = 0;
      score = 0;
      choiceIndex = -1;
    });
  }

  @override
  Widget build(BuildContext context) {
    //final size = MediaQuery.of(context).size;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: ColorsClass.primaryColor,
        title: Text("Quiz App", style: TextClass.headLineStyle),
        centerTitle: true,
      ),
      body: Padding(
        padding: const EdgeInsets.all(15),
        child: index == question.length
            ? questionScreen(score, resetQuiz)
            : Column(
                children: [
                  Text("Your score : $score", style: TextClass.score),
                  QuestionWidget(text: question[index].question),
                  SizedBox(height: 20),
                  Text(
                    "Select the correct answer",
                    style: TextStyle(color: ColorsClass.questionColor),
                  ),
                  Column(
                    children: question[index].answer.map((a) {
                      int tapIndex = question[index].answer.indexOf(a);

                      return AnswerWidget(
                        choice: a.choice,
                        color: ColorsClass.secondColor,
                        bgColor: choiceIndex == tapIndex
                            ? ColorsClass.thridColor
                            : ColorsClass.secondColor,
                        text: a.answer,
                        onTap: () {
                          setState(() {
                            choiceIndex = tapIndex;
                          });
                        },
                      );
                    }).toList(),
                  ),
                  SizedBox(height: 40),

                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      elevation: 15,
                      backgroundColor: ColorsClass.primaryColor,
                    ),
                    onPressed: () {
                      if (choiceIndex != -1) {
                        setState(() {
                          if (index < question.length - 1) {
                            index++;
                            score += 5;
                            choiceIndex = -1;
                          } else {
                            index++;
                            score += 5;
                          }
                        });
                      } else {
                        ScaffoldMessenger.of(context).showSnackBar(
                          SnackBar(content: Text("please select answer. ")),
                        );
                      }
                    },
                    child: Center(
                      child: Padding(
                        padding: const EdgeInsets.all(15),
                        child: Text(
                          'Next',
                          style: TextStyle(
                            color: ColorsClass.secondColor,
                            fontSize: 20,
                            fontWeight: .bold,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
      ),
      backgroundColor: Color.fromARGB(250, 230, 212, 239),
    );
  }
}

Widget questionScreen(int score, void Function() onReset) {
  return Center(
    child: Column(
      mainAxisAlignment: .spaceEvenly,
      children: [
        Text("Congratulations", style: TextClass.con),
        Icon(
          Icons.celebration_outlined,
          size: 80,
          color: ColorsClass.primaryColor,
        ),
        Text("Your Socre is : $score", style: TextClass.con),
        ElevatedButton(
          style: ElevatedButton.styleFrom(
            elevation: 15,
            backgroundColor: ColorsClass.primaryColor,
          ),
          onPressed: onReset,

          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(15),
              child: Text(
                'Reset Quiz',
                style: TextStyle(
                  color: ColorsClass.secondColor,
                  fontSize: 20,
                  fontWeight: .bold,
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
