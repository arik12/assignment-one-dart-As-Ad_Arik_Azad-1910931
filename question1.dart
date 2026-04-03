// Question 1: Basic Data Types & Functions (Difficulty: 1/5) ⭐
/**
 * EXPECTED OUTPUT:
 * Name: John Doe, Age: 25, Height: 5.9, Is Student: true
 * BMI: 22.5
 * Grade: B
 */

// 1. Variables
String name = "John Doe";
int age = 25;
double height = 1.75; // meters
bool isStudent = true;

// 2. BMI Function
double calculateBMI(double weight, double height) {
  return weight / (height * height);
}

// 3. Grade Function
String getGrade(int score) {
  if (score >= 90 && score <= 100) {
    return "A";
  } else if (score >= 80) {
    return "B";
  } else if (score >= 70) {
    return "C";
  } else if (score >= 60) {
    return "D";
  } else {
    return "F";
  }
}

void main() {
  // Sample values
  double weight = 69.0; // kg
  int score = 85;

  // Calculate BMI & Grade
  double bmi = calculateBMI(weight, height);
  String grade = getGrade(score);

  // Output
  print("Name: $name, Age: $age, Height: $height, Is Student: $isStudent");
  print("BMI: ${bmi.toStringAsFixed(1)}");
  print("Grade: $grade");
}
