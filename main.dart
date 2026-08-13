import 'dart:io';

// Calculates the average score of the student
double getAverage(List<double> grades) {
  double sum = grades.reduce((a, b) => a + b);
  return sum / grades.length;
}

void main() {
  // Get the student's information
  stdout.write('Enter student name: ');
  String studentName = stdin.readLineSync() ?? '';

  int studentAge = 0;

  // Keep asking until a valid age is entered
  while (studentAge <= 0) {
    stdout.write('Enter age: ');
    String? ageValue = stdin.readLineSync();

    int? convertedAge = int.tryParse(ageValue ?? '');

    if (convertedAge != null && convertedAge > 0) {
      studentAge = convertedAge;
    } else {
      print('Please enter a valid number for age.');
    }
  }

  // List that will contain all three quiz results
  List<double> scores = [];

  for (int number = 1; number <= 3; number++) {
    while (true) {
      stdout.write('Enter quiz $number: ');
      String? scoreValue = stdin.readLineSync();

      double? quizScore = double.tryParse(scoreValue ?? '');

      if (quizScore != null) {
        scores.add(quizScore);
        break;
      }

      print('Invalid input. Please enter a number.');
    }
  }

  // Call the function to find the student's average
  double finalAverage = getAverage(scores);

  String result;
  String message;

  // Check the student's performance
  if (finalAverage >= 75) {
    result = 'Passed';

    if (finalAverage >= 90) {
      message = 'Excellent performance!';
    } else if (finalAverage >= 80) {
      message = 'Good job, keep it up!';
    } else {
      message = 'You passed. Keep improving!';
    }
  } else {
    result = 'Failed';
    message = 'Do not give up. Study harder and try again!';
  }

  // Show the student's final performance
  print('\n===== STUDENT PERFORMANCE =====');
  print('Name: $studentName');
  print('Age: $studentAge');
  print('Average: ${finalAverage.toStringAsFixed(2)}');
  print('Status: $result');
  print('Remark: $message');
  print('================================');
}