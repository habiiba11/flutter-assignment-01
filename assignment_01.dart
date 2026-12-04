import 'dart:io';
import 'dart:math' as math;

String readText(String label) {
  stdout.write('$label: ');
  final value = stdin.readLineSync();
  if (value == null) throw const FormatException('Input ended early');
  return value.trim();
}

num number(String label) => num.parse(readText(label));
int integer(String label) => int.parse(readText(label));

String evenOdd(int n) => n % 2 == 0 ? 'yes' : 'no';
List<double> sortThree(double a, double b, double c) {

  if (a > b) {
    final t = a;
    a = b;
    b = t;
  }
  if (a > c) {
    final t = a;
    a = c;
    c = t;
  }
  if (b > c) {
    final t = b;
    b = c;
    c = t;
  }
  return [a, b, c];
}

bool isLeapYear(int year) =>
    year % 400 == 0 || (year % 4 == 0 && year % 100 != 0);
bool canVote(int age) {
  if (age < 0) throw ArgumentError('Age cannot be negative');
  return age >= 21;
}

String classifyLetter(String letter) {
  if (!RegExp(r'^[a-zA-Z]$').hasMatch(letter)) return 'invalid alphabet';
  return 'aeiou'.contains(letter.toLowerCase()) ? 'vowel' : 'consonant';
}

List<num> minMaxTernary(num a, num b, num c) {

  final minimum = a < b ? (a < c ? a : c) : (b < c ? b : c);
  final maximum = a > b ? (a > c ? a : c) : (b > c ? b : c);
  return [minimum, maximum];
}

String gradeMessage(String grade) {
  switch (grade.toUpperCase()) {
    case 'A':
      return 'Excellent';
    case 'B':
      return 'Outstanding';
    case 'C':
      return 'Good';
    case 'D':
      return 'Can Do Better';
    case 'F':
      return 'Failed !';
    default:
      return 'invalid grade';
  }
}

List<double> cylinder(double radius, double length) {
  if (radius < 0 || length < 0)
    throw ArgumentError('Dimensions cannot be negative');
  final area = radius * radius * math.pi;
  return [area, area * length];
}

String signOf(num n) => n < 0 ? 'negative' : (n > 0 ? 'positive' : 'zero');
void check(bool ok) {
  if (!ok) throw StateError('Self-test failed');
}

void selfTest() {
  check(evenOdd(0) == 'yes' && evenOdd(-3) == 'no');
  for (final input in [
    [1.0, 2.0, 3.0],
    [3.0, 2.0, 1.0],
    [2.0, 3.0, 1.0],
    [1.0, 3.0, 2.0],
    [2.0, 1.0, 3.0],
    [3.0, 1.0, 2.0],
    [2.0, 2.0, 2.0],
    [-1.0, 3.0, -1.0],
  ]) {
    final expected = [...input]..sort();
    check(
      sortThree(input[0], input[1], input[2]).join(',') == expected.join(','),
    );
  }
  check(
    !isLeapYear(1900) &&
        isLeapYear(2000) &&
        isLeapYear(2024) &&
        !isLeapYear(2023),
  );
  check(!canVote(20) && canVote(21));
  check(
    classifyLetter('E') == 'vowel' &&
        classifyLetter('z') == 'consonant' &&
        classifyLetter('7') == 'invalid alphabet',
  );
  check(minMaxTernary(3, 1, 2).join(',') == '1,3');
  check(minMaxTernary(2, 2, 2).join(',') == '2,2');
  check(
    gradeMessage('f') == 'Failed !' && gradeMessage('X') == 'invalid grade',
  );
  check((cylinder(2, 3)[1] - 12 * math.pi).abs() < 1e-10);
  check(
    cylinder(0, 3)[1] == 0 && signOf(0) == 'zero' && signOf(-2) == 'negative',
  );
  print('Assignment 1 self-tests passed');
}

void main(List<String> args) {
  if (args.contains('--self-test')) {
    selfTest();
    return;
  }
  try {
    final q = args.isEmpty ? integer('Question 1-10') : int.parse(args.first);
    switch (q) {
      case 1:
        print(evenOdd(integer('Integer')));
        break;
      case 2:
        print(
          sortThree(
            number('a').toDouble(),
            number('b').toDouble(),
            number('c').toDouble(),
          ).join(' '),
        );
        break;
      case 3:
        print(isLeapYear(integer('Year')) ? 'Leap year' : 'Not a leap year');
        break;
      case 4:
        print(canVote(integer('Age')) ? 'Eligible' : 'Not eligible');
        break;
      case 5:
        print('The alphabet is ${classifyLetter(readText('Letter'))}');
        break;
      case 6:
        final r = minMaxTernary(number('a'), number('b'), number('c'));
        print('Max = ${r[1]}\nMin = ${r[0]}');
        break;
      case 7:
        print('See Q7 mental-trace comments in this file.');
        break;
      case 8:
        print(gradeMessage(readText('Grade')));
        break;
      case 9:
        final r = cylinder(
          number('Radius').toDouble(),
          number('Length').toDouble(),
        );
        print('Area = ${r[0]}\nVolume = ${r[1]}');
        break;
      case 10:
        print(signOf(integer('Integer')));
        break;
      default:
        print('Choose a question from 1 to 10.');
    }
  } on FormatException catch (e) {
    stderr.writeln('Invalid input: ${e.message}');
    exitCode = 1;
  } on ArgumentError catch (e) {
    stderr.writeln('Invalid input: ${e.message}');
    exitCode = 1;
  }
}
