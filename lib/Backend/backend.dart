import 'package:flutter/material.dart';

class Age extends ChangeNotifier {
  int age = 30;
  void Increment() {
    age++;
    notifyListeners();
  }

  void Decrement() {
    if (age > 0) {
      age--;
      notifyListeners();
    }
  }
}

class Weight extends ChangeNotifier {
  int weight = 30;
  void Increment() {
    weight++;
    notifyListeners();
  }

  void Decrement() {
    if (weight > 0) {
      weight--;
      notifyListeners();
    }
  }
}

class Height extends ChangeNotifier {
  int height = 175;
  void setHeight(int value) {
    height = value;
    notifyListeners();
  }
}

class Gender extends ChangeNotifier {
  String selectedGender = "Male";

  void setGender(String value) {
    selectedGender = value;
    notifyListeners();
  }
}


class Calculate extends ChangeNotifier {
  double bmi = 0;
  String resultText = "";
  void calculate(int weight, int height) {
    double h = height / 100;
    bmi = weight / (h * h);

    if (bmi < 18.5) {
      resultText = "UNDERWEIGHT";
    } else if (bmi >= 18.5 && bmi <= 24.9) {
      resultText = "NORMAL BMI";
    } else if (bmi >= 25 && bmi <= 29.9) {
      resultText = "OVERWEIGHT";
    } else {
      resultText = "OBESITY";
    }
    notifyListeners();
  }
}
