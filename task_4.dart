class Human {
  String fullName;
  int _personAge;

  Human(this.fullName, this._personAge);

  int get personAge => _personAge;

  set personAge(int newAge) {
    if (newAge > 0) {
      _personAge = newAge;
    } else {
      print("Age must be greater than zero.");
    }
  }

  static String collegeName = "Sohag University";
}

class Worker extends Human {
  double monthlySalary;

  Worker(String fullName, int age, this.monthlySalary)
      : super(fullName, age);

  void displayInfo() {
    print("University: ${Human.collegeName}");
    print("Name: $fullName");
    print("Age: $personAge");
    print("Salary: $monthlySalary");
  }
}

abstract class Abilities {
  void coding();
  void teamwork();
}

class Programmer extends Worker implements Abilities {
  Programmer(String fullName, int age, double monthlySalary)
      : super(fullName, age, monthlySalary);

  @override
  void coding() {
    print("Programming skill: Dart developer");
  }

  @override
  void teamwork() {
    print("Communication skill: Strong team collaboration");
  }
}

void main() {
  Programmer developer = Programmer("Wael", 25, 8000);

  developer.displayInfo();
  developer.coding();
  developer.teamwork();
}