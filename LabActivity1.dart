import 'dart:io';

void main() {
  bool running = true;

  while (running) {
    print('\n==== Main Menu ====');
    print('1. Budget Tracker');
    print('2. Grade Calculator');
    print('3. Exit');

    stdout.write('Choose an option: ');
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        budgetTracker();
        break;

      case '2':
        gradeCalculator();
        break;

      case '3':
        running = false;
        print('Thank you for using the program.');
        break;

      default:
        print('Invalid option!');
    }
  }
}

void budgetTracker() {
  stdout.write('Enter your monthly allowance: ');
  double? allowance = double.tryParse(stdin.readLineSync() ?? '');

  if (allowance == null || allowance <= 0) {
    print('Invalid allowance.');
    return;
  }

  stdout.write('Food expense: ');
  double? food = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Transportation expense: ');
  double? transport = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('School materials expense: ');
  double? school = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Other expense: ');
  double? others = double.tryParse(stdin.readLineSync() ?? '');

  if (food == null || transport == null || school == null || others == null) {
    print('Invalid input.');
    return;
  }

  double totalExpenses = food + transport + school + others;
  double remaining = allowance - totalExpenses;
  double percentFood = (food / allowance) * 100;
  double percentTransport = (transport / allowance) * 100;
  double percentSchool = (school / allowance) * 100;
  double percentOthers = (others / allowance) * 100;

  print('\n===== Budget Result =====');
  print('Allowance: $allowance');
  print('Total Expenses: $totalExpenses');
  print('Remaining: $remaining');
  print('\nExpense Percentage');
  print('Food: ${percentFood.toStringAsFixed(2)}%');
  print('Transportation: ${percentTransport.toStringAsFixed(2)}%');
  print('School Materials: ${percentSchool.toStringAsFixed(2)}%');
  print('Others: ${percentOthers.toStringAsFixed(2)}%');

  if (totalExpenses > allowance) {
    print('\nWarning: Your plan exceeds your allowance!');
  } 
  else if (totalExpenses == allowance) {
    print('\nYou are spending exactly your allowance. No savings left.');
  } 
  else if (totalExpenses < allowance &&
      remaining >= allowance * 0.20) {
    print('\nGreat! You are saving at least 20% of your allowance.');
  } 
  else {
    print('\nYou are within budget, but your savings are less than 20%.');
  }

  print('\n==== Choose Again ====');
    print('1. Budget Tracker');
    print('2. Grade Calculator');
    print('2. Exit');

    stdout.write('Choose an option: ');
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        budgetTracker();
        break;

      case '2':
        gradeCalculator();
        break;

      case '3':
        print('Thank you for using the program.');
        exit;
        break;

    }


}

void gradeCalculator() {
  stdout.write('How many quizzes? ');
  int? numberOfQuizzes = int.tryParse(stdin.readLineSync() ?? '');

  if (numberOfQuizzes == null || numberOfQuizzes <= 0) {
    print('Invalid number.');
    return;
  }

  double totalQuiz = 0;
  int count = 0;

  for (int i = 1; i <= numberOfQuizzes; i++) {
    stdout.write('Enter Quiz $i score: ');
    double? score = double.tryParse(stdin.readLineSync() ?? '');

    if (score == null || score < 0 || score > 100) {
      print('Invalid score.');
      return;
    }

    totalQuiz += score;
    count++;
  }

  double quizAverage = totalQuiz / numberOfQuizzes;

  stdout.write('Enter Midterm Score: ');
  double? midtermScore = double.tryParse(stdin.readLineSync() ?? '');

  stdout.write('Enter Final Score: ');
  double? finalScore = double.tryParse(stdin.readLineSync() ?? '');

  if (midtermScore == null || finalScore == null || midtermScore < 0 || midtermScore > 100 || finalScore < 0 || finalScore > 100) {
    print('Invalid score.');
    return;
  }

  double finalGrade = quizAverage * 0.30 + midtermScore * 0.30 + finalScore * 0.40;

  print('\n===== Grade Result =====');
  print('Quiz Average: ${quizAverage.toStringAsFixed(2)}');
  print('Final Grade: ${finalGrade.toStringAsFixed(2)}');
  print('Valid Quiz Entries: $count');

  if (finalGrade >= 90) {
    print('Excellent, Aliah! Grade: A');
  } 
  else if (finalGrade >= 80) {
    print('Very good, Aliah! Grade: B');
  } 
  else if (finalGrade >= 70) {
    print('Good, Aliah! Grade: C');
  } 
  else if (finalGrade >= 60) {
    print('Needs improvement. Grade: D');
  } 
  else {
    print('At risk, Aliah. Grade: F');
  }

  print('\n==== Choose Again ====');
    print('1. Budget Tracker');
    print('2. Grade Calculator');
    print('2. Exit');

    stdout.write('Choose an option: ');
    String? choice = stdin.readLineSync();

    switch (choice) {
      case '1':
        budgetTracker();
        break;

      case '2':
        gradeCalculator();
        break;

      case '3':
        print('Thank you for using the program.');
        exit;
        print('Invalid option!');

        break;
    }

}