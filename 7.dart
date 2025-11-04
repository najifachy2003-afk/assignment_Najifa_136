import 'dart:io';

class Question {
  String questionText;
  List<String> options;
  int correctOption;

  Question(this.questionText, this.options, this.correctOption);
}

class Quiz {
  List<Question> questions;
  int score = 0;

  Quiz(this.questions);

  void start() {
    print('Welcome to the Quiz!\n');

    for (int i = 0; i < questions.length; i++) {
      print('Q${i + 1}: ${questions[i].questionText}');
      for (int j = 0; j < questions[i].options.length; j++) {
        print('${j + 1}. ${questions[i].options[j]}');
      }

      stdout.write('Your answer: ');
      int? answer = int.tryParse(stdin.readLineSync() ?? '');

      if (answer != null && answer == questions[i].correctOption) {
        print('Correct!\n');
        score++;
      } else {
        print('Wrong! The correct answer was ${questions[i].correctOption}\n');
      }
    }

    print('Your total score is $score/${questions.length}');
  }
}

void main() {
  List<Question> questionList = [
    Question('What is the capital of France?', [
      'Berlin',
      'Paris',
      'London',
    ], 2),
    Question('Which planet is known as the Red Planet?', [
      'Mars',
      'Earth',
      'Venus',
    ], 1),
    Question('What is 5 + 3?', ['6', '8', '10'], 2),
  ];

  Quiz quiz = Quiz(questionList);
  quiz.start();
}
