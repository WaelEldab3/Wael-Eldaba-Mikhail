void main() {
  Set<String> studentNames = {};

  void insertStudent(String studentName) {
    studentNames.add(studentName);
  }

  void displayStudentsRecursive(List<String> namesList, [int currentIndex = 0]) {
    if (currentIndex >= namesList.length) return;

    print(namesList[currentIndex]);
    displayStudentsRecursive(namesList, currentIndex + 1);
  }

  insertStudent("Wael");
  insertStudent("Kero");
  insertStudent("Toni");

  print("Students using recursion:");
  displayStudentsRecursive(studentNames.toList());

  print("\nStudents using lambda:");
  studentNames.forEach((name) => print(name));

  Set<String> extraStudents = {"Mona", "Omar"};

  studentNames = {...studentNames, ...extraStudents};

  print("\nAfter merging sets:");
  studentNames.forEach((student) => print(student));

  Map<String, Map<String, double>> studentCourses = {};

  void insertCourse(String studentName, String subjectName,
      [double mark = 0]) {
    studentCourses.putIfAbsent(studentName, () => {});
    studentCourses[studentName]![subjectName] = mark;
  }

  double calculateAverage(String studentName) {
    var subjects = studentCourses[studentName];

    if (subjects == null || subjects.isEmpty) {
      return 0;
    }

    double totalMarks =
        subjects.values.reduce((first, second) => first + second);

    return totalMarks / subjects.length;
  }

  void displayStudentCourses(String studentName) {
    var subjects = studentCourses[studentName];

    if (subjects == null || subjects.isEmpty) {
      print("No courses found for $studentName");
      return;
    }

    print("\nCourses for $studentName:");
    subjects.forEach((subject, grade) {
      print("$subject : $grade");
    });
  }

  insertCourse("Wael", "Math", 90);
  insertCourse("Wael", "Programming", 95);
  insertCourse("Toni", "Math", 80);

  displayStudentCourses("Wael");

  print("\nAverage grade of Wael:");
  print(calculateAverage("Wael"));
}