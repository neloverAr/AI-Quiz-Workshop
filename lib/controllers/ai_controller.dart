import 'dart:convert';
import 'dart:developer';

import 'package:ai_quiz/constants/gemini_constants.dart';
import 'package:ai_quiz/constants/questions_list_json.dart';
import 'package:ai_quiz/screens/quiz_questions.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:genai/genai.dart';

import '../data/models/Question.dart';

class AiController extends GetxController {
  TextEditingController createQuizExplanation = TextEditingController();
  List<Question> questions = [];


  Future createQuiz() async {
    try {
      log("AiController :: createQuiz()");
      // final request = AIRequestModel(
      //   modelApiProvider: ModelAPIProvider.gemini,
      //   model: "gemini-2.0-flash-lite",
      //   apiKey: GeminiConstants.API_KEY,
      //   url: kGeminiUrl,
      //   systemPrompt: "You are a professional JSON generator. You output raw JSON only. Output strictly raw JSON. Do not include markdown formatting or any text before/after the JSON object.",
      //   userPrompt: generatePrompt(15),
      //   stream: false, // set true for streaming
      // );
      // final answer = await executeGenAIRequest(request);
      // print("AI Answer: $answer");
      // String? responseText = answer;


///////////ReadyMade//////////////
      var responseText;
      await Future.delayed(const Duration(seconds: 3));
      responseText = questionsList[createQuizExplanation.text.toLowerCase()];

 ////////
      if (responseText != null) {
        responseText = responseText.trim();
        responseText = responseText
            .replaceAll('```json', '')
            .replaceAll('```', '')
            .trim();
        // responseText =
        //     responseText.substring(7, responseText.length - 3).trim();
        Map<String, dynamic> map = jsonDecode(responseText);
        questions =
            (map["questions"] as List<dynamic>)
                .map((q) => Question.fromJson(q))
                .toList();
        log(questions.toString());

        Get.to(() => QuizQuestions());
      }


    } catch (e) {
      log("AiController :: createQuiz() :: Error:$e");
    }
  }

  String generatePrompt(int numberOfMCQ) {
    return '''
        You are a professional test agency that specializes in generating high-quality multiple-choice questions (MCQs). Given a topic by the user, you will create a JSON-formatted output containing a list of $numberOfMCQ MCQs. Each question should include four answer choices, one correct answer, and an explanation.

        Generate questions that vary in difficulty (easy, medium, and hard). Ensure they are clear, concise, and relevant to the given topic.

        Output Format (JSON):
        {
          "questions": [
            {
             "questionId": "<unique question id>",
              "question": "<MCQ question text>",
              "options": ["option A", "option B", "option C", "option D"],
              "correct_answer": "<correct option list index>",
              "explanation": "<brief explanation>"
            },
            ...
          ]
        }
        Now, generate $numberOfMCQ MCQs for the topic: '${createQuizExplanation.text.trim()}'."
      ''';
  }
}