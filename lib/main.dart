import 'package:flutter/material.dart';

void main() {
  runApp(QuizApp());
}

class QuizApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: QuizScreen(),
    );
  }
}

class QuizScreen extends StatefulWidget {
  @override
  _QuizScreenState createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestion = 0;
  int score = 0;
  String feedback = "";

  final List<Map<String, Object>> questions = [
    {
      "question": "What is the capital of India?",
      "options": ["Delhi", "Mumbai", "Kolkata", "Chennai"],
      "answer": "Delhi"
    },
    {
      "question": "Which planet is known as the Red Planet?",
      "options": ["Earth", "Mars", "Jupiter", "Venus"],
      "answer": "Mars"
    },
    {
      "question": "Who wrote the national anthem of India?",
      "options": ["Rabindranath Tagore", "Bankim Chandra", "Sarojini Naidu", "Mahatma Gandhi"],
      "answer": "Rabindranath Tagore"
    },
  ];

  void checkAnswer(String selectedOption) {
    String correctAnswer = questions[currentQuestion]["answer"] as String;

    setState(() {
      if (selectedOption == correctAnswer) {
        score++;
        feedback = "✅ Correct!";
      } else {
        feedback = "❌ Wrong! Correct: $correctAnswer";
      }

      // Move to next question after short delay
      Future.delayed(Duration(seconds: 1), () {
        setState(() {
          if (currentQuestion < questions.length - 1) {
            currentQuestion++;
            feedback = "";
          } else {
            feedback = "🎉 Quiz Finished! Your Score: $score/${questions.length}";
          }
        });
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Flutter Quiz App")),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(
              questions[currentQuestion]["question"] as String,
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ...(questions[currentQuestion]["options"] as List<String>).map((option) {
              return ElevatedButton(
                onPressed: () => checkAnswer(option),
                child: Text(option),
              );
            }).toList(),
            SizedBox(height: 20),
            Text(feedback, style: TextStyle(fontSize: 18)),
          ],
        ),
      ),
    );
  }
}
