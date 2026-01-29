import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../data/models/Question.dart';

class Option extends StatelessWidget {
  const Option({super.key, required this.optionText,
    required this.questionIndex,
    required this.optionIndex, required this.question});

  final String optionText;
  final Question question;
  final int questionIndex;
  final int optionIndex;


  @override
  Widget build(BuildContext context) {
    return Obx(()=>InkWell(
      borderRadius:BorderRadius.circular(10),
      onTap: (){
        if (!question.showAnswer.value) {
          question.selectedAnswer.value=optionIndex;
          // controller.selectAnswer(questionIndex, optionIndex);
        }
      },
      child: Container(
        width: double.infinity,
        decoration: BoxDecoration(
            color: getOptionColor(question,optionIndex),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: Color(0xFFEEEEEE))
        ),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 17.0,vertical:13 ),
          child: Text(optionText,style: TextStyle(
            fontSize: 16,
          ),),
        ),
      ),
    )
    );
  }
}

Color getOptionColor(Question question, int optionIndex) {
  if (question.showAnswer.value) {
    if (optionIndex == question.answerIndex) {
      return const Color(0xFFD0FFD1); // correct
    }
    if (optionIndex == question.selectedAnswer.value) {
      return const Color(0xFFFFE1E1); // wrong
    }
  }

  if (optionIndex == question.selectedAnswer.value) {
    return const Color(0xFFEEEEEE); // selected
  }

  return Colors.white;
}
//
// question.showAnswer.value ?
// (optionIndex == question.answerIndex?
// Color(0xFFD0FFD1) :
// optionIndex == question.selectedAnswer.value ?Color(0xFFFFE1E1) :Colors.white
// ) :
// optionIndex == question.selectedAnswer.value ? Color(0xFFEEEEEE) : Colors.white,