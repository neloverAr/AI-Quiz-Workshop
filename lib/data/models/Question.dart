
import '../../constants/model_constants/question_constants.dart';
import 'package:get/get.dart';

class Question {
  String questionId;
  String question;
  List<String> options;
  int answerIndex;
  String explanation;
  RxInt selectedAnswer = (-1).obs;
  RxBool showAnswer = false.obs;

  Question(
      {required this.questionId,
        required this.question,
        required this.options,
        required this.answerIndex,
        required this.explanation,
      });

  factory Question.fromJson(Map<String, dynamic> json) {
    return Question(
      questionId: json[QuizQuestionConstants.QUESTION_ID],
      question: json[QuizQuestionConstants.QUESTION],
      answerIndex:int.tryParse(json[QuizQuestionConstants.ANSWER_INDEX].toString()) ?? 0,// json[QuizQuestionConstants.ANSWER_INDEX],
      options: List<String>.from(json[QuizQuestionConstants.OPTIONS]),
      explanation: json[QuizQuestionConstants.EXPLANATION],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      QuizQuestionConstants.QUESTION: question,
      QuizQuestionConstants.ANSWER_INDEX: answerIndex,
      QuizQuestionConstants.OPTIONS: options,
      QuizQuestionConstants.EXPLANATION: explanation,
    };
  }
}