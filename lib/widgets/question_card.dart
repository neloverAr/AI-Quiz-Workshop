import 'package:ai_quiz/data/models/Question.dart';
import 'package:ai_quiz/widgets/option.dart';
import 'package:flutter/material.dart';

class QuestionCard extends StatelessWidget {
  const QuestionCard({super.key, required this.index,
     required this.onTap, required this.question});
  final int index;
  final Question question;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Container(
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            border: Border(
                left: BorderSide(
                    color: Colors.black,
                    width: 3
                )
            )
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("${index+1}. ${question.question}",style: TextStyle(fontSize: 18),),
              SizedBox(height: 12,),
              Option(optionText: question.options[0], questionIndex: index, optionIndex: 0, question:question ,),
              SizedBox(height: 12,),
              Option(optionText: question.options[1], questionIndex: index, optionIndex: 1, question:question ,),
              SizedBox(height: 12,),
              Option(optionText: question.options[2], questionIndex: index, optionIndex: 2, question:question ,),
              SizedBox(height: 12,),
              Option(optionText: question.options[3], questionIndex: index, optionIndex: 3, question:question ,),
              SizedBox(height: 12,),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  GestureDetector(
                    onTap: onTap,
                  child: Text("Show the answer",style: TextStyle(
                      fontSize: 12,
                      decoration: TextDecoration.underline,
                      fontWeight: FontWeight.bold),),
                )
              ],),

            ],
          ),
        ),
      ),
    );
  }
}