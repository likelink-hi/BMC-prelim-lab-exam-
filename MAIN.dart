
// Ang program na ito ay nagta-track ng performance ng estudyante sa pamamagitan ng pagkuha ng pangalan, edad, at mga quiz scores.
import 'dart:io';
// Ang `calculateAverage` function ay nagko-compute ng average ng mga quiz scores na ibinigay sa isang listahan.
// Ang `trackStudentPerformance` function ay nagta-track ng performance ng estudyante sa pamamagitan ng pagkuha ng pangalan, edad, at mga quiz scores.
// Kinakalkula nito ang average score, tinutukoy ang pass/fail status, at nagbibigay ng remarks base sa average score. Ang `main` function ay nagbibigay
// ng menu para sa user upang pumili kung magta-track ng estudyante o lalabas sa programa.

double calculateAverage(List<double> scores) {
  double sum = 0;
  for (double score in scores) {
    sum += score;
  }
  return sum / scores.length;
}

// Ang `trackStudentPerformance` function ay nagta-track ng performance ng estudyante sa pamamagitan ng pagkuha ng pangalan, edad, at mga quiz scores.
// Kinakalkula nito ang average score, tinutukoy ang pass/fail status, at nagbibigay ng remarks base sa average score.
// Ang `main` function ay nagbibigay ng menu para sa user upang pumili kung magta-track ng estudyante o lalabas sa programa.

void trackStudentPerformance() {
  stdout.write('Enter student name: ');
  String? name = stdin.readLineSync();

  if (name == null || name.isEmpty) {
    print('Invalid name.');
    return;
  }
  stdout.write('Enter age: ');
  int? age = int.tryParse(stdin.readLineSync() ?? '');
  if (age == null || age <= 0) {
    print('Invalid age input.');
    return;
  }
  List<double> quizScores = [];
  for (int i = 1; i <= 3; i++) {
    stdout.write('Enter quiz $i: ');
    double? score = double.tryParse(stdin.readLineSync() ?? '');

    if (score == null || score < 0) {
      print('Invalid score input.');
      return;
    }
    quizScores.add(score);
  }
  // Kinakalkula ang average ng mga quiz scores at tinutukoy ang status ng estudyante batay sa average score.
  // at nagbibigay ng mga puna batay sa karaniwang marka at sa status ng estudyante.

  double average = calculateAverage(quizScores);
  String status;
  if (average >= 75) {
    status = 'Passed';
  } else {
    status = 'Failed';
  }

  // Magbigay ng mga puna batay sa karaniwang marka at sa status ng estudyante 
  // at ipakita ang lahat ng impormasyon sa console.
  // Magbigay ng mga puna batay sa karaniwang marka at sa status ng estudyante

  String remark;
  if (average >= 90) {
    remark = 'Good job, keep it up!';
  } else if (average >= 80) {
    remark = 'Excellent work, Aliah! Outstanding performance!!';
  } else if (average >= 75) {
    remark = 'You passed! Try to improve more.';
  } else if (average >= 60) {
    remark = 'You need to study more.';
  } else {
    remark = 'You failed. Please seek help.';
  }
  print('\nStudent: $name');
  print('Age: $age');
  print('Quiz Scores: $quizScores');
  print('Average: ${average.toStringAsFixed(2)}');
  print('Status: $status');
  print('Remark: $remark');
}


// Natapos ko na ang code snippet na ibinigay mo. Ngayon, kinokolekta ng `trackStudentPerformance` 
// function ang pangalan ng estudyante, edad, at mga quiz scores, kinakalkula ang average score, 
// tinutukoy ang pass/fail status, at nagbibigay ng remarks base sa average score. Pinapayagan naman
// ng `main` function ang mga user na pumili kung magta-track ng estudyante o lalabas sa programa.


void main() {
  bool running = true;

  while (running) {
    print('1. Track Student');
    print('2. Exit');
    stdout.write('Enter your choice: ');
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        trackStudentPerformance();
        break;
      case '2':
        running = false;
        print('Exiting the program. Goodbye!');
        break;
      default:
        print('Invalid choice.');
    }
  }
}
