import 'dart:io';
import 'dart:math';

void main() {
  stdout.write('Question number (1-10): ');
  int q = int.parse(stdin.readLineSync()!);

  if (q == 1) {
    stdout.write('Enter an integer: ');
    int n = int.parse(stdin.readLineSync()!);
    if (n % 2 == 0) {
      print('Even');
    } else {
      print('Odd');
    }
  } else if (q == 2) {
    stdout.write('Enter first number: ');
    double a = double.parse(stdin.readLineSync()!);
    stdout.write('Enter second number: ');
    double b = double.parse(stdin.readLineSync()!);
    stdout.write('Enter third number: ');
    double c = double.parse(stdin.readLineSync()!);
    double temp;
    if (a > b) {
      temp = a;
      a = b;
      b = temp;
    }
    if (a > c) {
      temp = a;
      a = c;
      c = temp;
    }
    if (b > c) {
      temp = b;
      b = c;
      c = temp;
    }
    print('$a $b $c');
  } else if (q == 3) {
    stdout.write('Enter a year: ');
    int year = int.parse(stdin.readLineSync()!);
    if (year % 400 == 0 || (year % 4 == 0 && year % 100 != 0)) {
      print('Leap year');
    } else {
      print('Not a leap year');
    }
  } else if (q == 4) {
    stdout.write('Enter your age: ');
    int age = int.parse(stdin.readLineSync()!);
    if (age >= 21) {
      print('Eligible');
    } else {
      print('Not eligible');
    }
  } else if (q == 5) {
    stdout.write('Enter a letter: ');
    String letter = stdin.readLineSync()!.toLowerCase();
    if (letter == 'a' ||
        letter == 'e' ||
        letter == 'i' ||
        letter == 'o' ||
        letter == 'u') {
      print('The alphabet is vowel');
    } else if (letter.length == 1 &&
        letter.codeUnitAt(0) >= 97 &&
        letter.codeUnitAt(0) <= 122) {
      print('The alphabet is consonant');
    } else {
      print('invalid alphabet');
    }
  } else if (q == 6) {
    stdout.write('Enter a: ');
    double a = double.parse(stdin.readLineSync()!);
    stdout.write('Enter b: ');
    double b = double.parse(stdin.readLineSync()!);
    stdout.write('Enter c: ');
    double c = double.parse(stdin.readLineSync()!);
    double max = (a > b) ? ((a > c) ? a : c) : ((b > c) ? b : c);
    double min = (a < b) ? ((a < c) ? a : c) : ((b < c) ? b : c);
    print('Max = $max');
    print('Min = $min');
  } else if (q == 7) {
    int x = 3;
    int y = 2;
    int z = x++;
    int w = ++y;
    print('x=$x y=$y z=$z w=$w');
  } else if (q == 8) {
    stdout.write('Enter a grade: ');
    String grade = stdin.readLineSync()!.toUpperCase();
    switch (grade) {
      case 'A':
        print('Excellent');
        break;
      case 'B':
        print('Outstanding');
        break;
      case 'C':
        print('Good');
        break;
      case 'D':
        print('Can Do Better');
        break;
      case 'F':
        print('Failed !');
        break;
      default:
        print('invalid grade');
    }
  } else if (q == 9) {
    stdout.write('Enter radius: ');
    double radius = double.parse(stdin.readLineSync()!);
    stdout.write('Enter length: ');
    double length = double.parse(stdin.readLineSync()!);
    double area = radius * radius * pi;
    double volume = area * length;
    print('Area = $area');
    print('Volume = $volume');
  } else if (q == 10) {
    stdout.write('Enter an integer: ');
    int n = int.parse(stdin.readLineSync()!);
    if (n > 0) {
      print('positive');
    } else if (n < 0) {
      print('negative');
    } else {
      print('zero');
    }
  } else {
    print('Choose a question from 1 to 10.');
  }
}
