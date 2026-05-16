import 'dart:io';

void main() {
  List<String> studentNames = [];
  List<List<double>> studentMarks = [];

  print("Enter number of students: ");
  int totalStudents = int.parse(stdin.readLineSync()!);

  for (int x = 0; x < totalStudents; x++) {
    print("Enter student name: ");
    String studentName = stdin.readLineSync()!;
    studentNames.add(studentName);

    print("Enter number of subjects: ");
    int totalSubjects = int.parse(stdin.readLineSync()!);

    List<double> marks = [];

    for (int y = 0; y < totalSubjects; y++) {
      print("Enter grade: ");
      double mark = double.parse(stdin.readLineSync()!);
      marks.add(mark);
    }

    studentMarks.add(marks);
  }

  while (true) {
    print("\n1- Show Results");
    print("2- Search Student");
    print("3- Exit");

    print("Choose: ");
    int option = int.parse(stdin.readLineSync()!);

    if (option == 1) {
      for (int i = 0; i < studentNames.length; i++) {
        double total = 0;

        for (double mark in studentMarks[i]) {
          total += mark;
        }

        double average = total / studentMarks[i].length;

        String finalGrade;

        if (average >= 90) {
          finalGrade = "A";
        } else if (average >= 75) {
          finalGrade = "B";
        } else if (average >= 60) {
          finalGrade = "C";
        } else {
          finalGrade = "F";
        }

        print(
            "${studentNames[i]} - Average: ${average.toStringAsFixed(2)} - Grade: $finalGrade");
      }
    } else if (option == 2) {
      print("Enter student name: ");
      String targetName = stdin.readLineSync()!;

      int foundIndex = studentNames.indexOf(targetName);

      if (foundIndex == -1) {
        print("Student not found");
      } else {
        double total = 0;

        for (double mark in studentMarks[foundIndex]) {
          total += mark;
        }

        double average = total / studentMarks[foundIndex].length;

        print("${studentNames[foundIndex]} Average: ${average.round()}");
      }
    } else if (option == 3) {
      break;
    }
  }
}