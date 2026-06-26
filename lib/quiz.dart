import 'package:first_app/data/questions.dart';
import 'package:first_app/result_screen.dart';
import 'package:flutter/material.dart';
import 'package:first_app/start_screen.dart';
import 'package:first_app/question_screen.dart';

class Quiz extends StatefulWidget{

  const Quiz({super.key});
  @override
  State <Quiz> createState(){
    return _QuizState();
  }
}


class _QuizState extends State<Quiz> {

  Widget ? activeScreen;
  List<String> selectedAnswer = [];
  @override  
  void initState(){
    activeScreen = StartScreen(switchScreen);
    super.initState();
  }

  void chooseAnswer(String answer){
    selectedAnswer.add(answer);
    if(selectedAnswer.length == questions.length){
      setState(() {
        activeScreen = ResultScreen(selectedAnswer: selectedAnswer,switchScreen:switchScreen,switchHomeScreen: switchHomeScreen);
        selectedAnswer = [];
      });
    }
  }

  void switchScreen(){
    setState(() {
      activeScreen = QuestionScreen(onSelectAnswer: chooseAnswer);
    });
  }

   void switchHomeScreen(){
    setState(() {
      activeScreen = StartScreen(switchScreen);
    });
  }

  @override  
  Widget build(context){
    return MaterialApp(
    home: Scaffold(
      body: Container(
        decoration:const BoxDecoration(
          gradient: LinearGradient(colors: [
             Color.fromARGB(255, 78, 13, 151),
             Color.fromARGB(255, 105, 15, 168)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight
          ),
        ),
        child:activeScreen,
      ),
    ),
  );
  }
}