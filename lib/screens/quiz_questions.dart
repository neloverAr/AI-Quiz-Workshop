import 'package:ai_quiz/data/models/Question.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/ai_controller.dart';
import '../widgets/question_card.dart';

class QuizQuestions extends StatelessWidget {
  QuizQuestions({super.key});
  AiController aiController = Get.find();

  late final List<Question> questions = aiController.questions;


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(aiController.createQuizExplanation.text,style: const TextStyle(
            fontWeight: FontWeight.bold,fontSize: 20),),
        centerTitle: false,
      ),
      body: ListView.separated(
        padding: EdgeInsets.all(16),
        itemCount: questions.length,
        itemBuilder: (context, index) {
          return QuestionCard(
            index: index,
            question: questions[index],
            onTap: (){
             print(questions[index].showAnswer);
             questions[index].showAnswer.value = true;
            },
          );
        }, separatorBuilder: (BuildContext context, int index) {
        return SizedBox(height: 10);
      },
      )
    );
  }
}