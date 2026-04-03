import 'dart:math';

void main() {
  runTest("Question 1", testQuestion1);
  runTest("Question 2", testQuestion2);
  runTest("Question 3", testQuestion3);
  runTest("Question 4", testQuestion4);
  runTest("Question 5", testQuestion5);
}

void runTest(String name, bool Function() testFunc) {
  try {
    bool result = testFunc();
    if (result) {
      print("✅ $name: PASSED");
    } else {
      print("❌ $name: FAILED");
    }
  } catch (e) {
    print("⚠️ $name: ERROR - $e");
  }
}

// -------------------- Question 1 --------------------
bool testQuestion1() {
  String name = "John Doe";
  int age = 25;
  double height = 1.75;
  bool isStudent = true;

  double calculateBMI(double weight, double height) =>
      weight / (height * height);

  String getGrade(int score) {
    if (score >= 90) return "A";
    if (score >= 80) return "B";
    if (score >= 70) return "C";
    if (score >= 60) return "D";
    return "F";
  }

  double bmi = calculateBMI(69, height);
  String grade = getGrade(85);

  return bmi.toStringAsFixed(1) == "22.5" &&
      grade == "B" &&
      name == "John Doe" &&
      age == 25 &&
      isStudent == true;
}

// -------------------- Question 2 --------------------
bool testQuestion2() {
  List<String> names = ["Alice", "Bob", "Charlie", "Diana", "Eve"];
  Map<String, int> scores = {};
  Random rnd = Random();

  for (var n in names) {
    scores[n] = rnd.nextInt(41) + 60; // 60-100
  }

  int highest = scores.values.reduce(max);
  int lowest = scores.values.reduce(min);
  double avg = scores.values.reduce((a, b) => a + b) / scores.length;

  return scores.length == 5 &&
      highest <= 100 &&
      lowest >= 60 &&
      avg >= 60 &&
      avg <= 100;
}

// -------------------- Question 3 --------------------
class BankAccount {
  String accountNumber;
  String accountHolder;
  String accountType;
  double balance = 0.0;

  BankAccount(this.accountNumber, this.accountHolder, this.accountType);

  void deposit(double amount) => balance += amount;
  void withdraw(double amount) {
    if (balance >= amount) balance -= amount;
  }

  double getBalance() => balance;
}

bool testQuestion3() {
  var a1 = BankAccount("12345", "Alice", "Savings");
  var a2 = BankAccount("67890", "Bob", "Checking");
  var a3 = BankAccount("11111", "Charlie", "Savings");

  a1.deposit(1000);
  a2.deposit(500);
  a3.deposit(2000);
  a1.withdraw(200);
  a2.withdraw(100);

  a2.withdraw(1000); // Insufficient funds test

  return a1.getBalance() == 800 &&
      a2.getBalance() == 400 &&
      a3.getBalance() == 2000;
}

// -------------------- Question 4 --------------------
abstract class Vehicle {
  String brand, model;
  int year;
  Vehicle(this.brand, this.model, this.year);
  void start();
  void stop();
  int age() => 2026 - year;
}

class Car extends Vehicle {
  int doors;
  Car(String brand, String model, int year, this.doors)
    : super(brand, model, year);
  @override
  void start() {}
  @override
  void stop() {}
}

class Motorcycle extends Vehicle {
  bool windshield;
  Motorcycle(String brand, String model, int year, this.windshield)
    : super(brand, model, year);
  @override
  void start() {}
  @override
  void stop() {}
}

bool testQuestion4() {
  var car = Car("Toyota", "Camry", 2020, 4);
  var moto = Motorcycle("Honda", "CBR", 2021, true);
  return car.age() == 6 && moto.age() == 5;
}

// -------------------- Question 5 --------------------
mixin Payable {
  double calculateSalary(double base, double bonus) => base + bonus;
}

mixin Reportable {
  String generateReport(String name, String dept) =>
      "Report: Monthly report for $name in $dept department";
}

abstract class Employee {
  String name, id, dept;
  Employee(this.name, this.id, this.dept);
  String getJobTitle();
  double getBaseSalary();
}

class Manager extends Employee with Payable, Reportable {
  int team;
  Manager(String name, String id, String dept, this.team)
    : super(name, id, dept);
  @override
  String getJobTitle() => "Manager";
  @override
  double getBaseSalary() => 8000;
}

class Developer extends Employee with Payable {
  String lang;
  Developer(String name, String id, String dept, this.lang)
    : super(name, id, dept);
  @override
  String getJobTitle() => "Senior Developer";
  @override
  double getBaseSalary() => 6000;
}

bool testQuestion5() {
  var m = Manager("John Smith", "M001", "IT", 5);
  var d = Developer("Alice Johnson", "D001", "IT", "Dart");

  double mSal = m.calculateSalary(m.getBaseSalary(), 1000);
  double dSal = d.calculateSalary(d.getBaseSalary(), 500);

  return mSal == 9000 && dSal == 6500;
}
