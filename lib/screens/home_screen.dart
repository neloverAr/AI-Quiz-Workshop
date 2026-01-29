import 'package:flutter/material.dart';
import '../controllers/ai_controller.dart';
import 'package:get/get.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _formKey = GlobalKey<FormState>();
  AiController aiController = Get.put(AiController());
  bool isLoading = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("AI Quiz",
          style: TextStyle(fontSize: 32.0,
              color: Colors.black,
              fontWeight: FontWeight.w600),),
        centerTitle: false,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child:  Form(
            key: _formKey,
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("Create Quiz for",
                style: TextStyle(fontSize: 32.0,
                    color: Colors.black,
                    fontWeight: FontWeight.w600),),
              SizedBox(height: 61.0,),
                  Container(
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(10),
                      boxShadow: [
                        BoxShadow(
                          color: Color(0xFF000000).withOpacity(0.07),
                          spreadRadius: 0,
                          blurRadius: 16,
                          offset: Offset(0, 2),
                        ),
                      ],),
                    child: TextFormField(
                      controller: aiController.createQuizExplanation,
                      minLines: 8,
                      maxLines: 8,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return "This is Required";
                        }
                        return null; //valid
                      },
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.all(20.0),
                        hint: Text("Start typing here...",
                            style:TextStyle(color: Color(0xFFD1D1D6),
                            fontWeight: FontWeight.bold,
                            fontSize: 12)),
                        border: InputBorder.none,
                      ),
                                  ),
                  ),
              Spacer(),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                    onPressed: () async {
                      if (_formKey.currentState!.validate()) {
                        setState(() {
                          isLoading = true;
                        });
                        await aiController.createQuiz();
                        setState(() {
                          isLoading = false;
                        });

                      }
                    },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.black,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                    child: isLoading? CircularProgressIndicator(color: Colors.white,) :
                    Text("Generate",
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                            fontSize: 18)),),
              )
            ],
          ),
        ),
      ))
    );
  }
}
