void main() {
  // 1. Define Variables
  int age = 25;
  double height = 5.9;
  String name = "Alice";
  bool isStudent = true;
  List<int> numbers = [2, 15, 101, 7, 56, 120];

  print('int: $age');
  print('double: $height');
  print('String: $name');
  print('bool: $isStudent');
  print('List<int>: $numbers');
  print('---');

  // 2. Type Conversion Functions
  print("String to int: ${stringToInt('123')}");
  print("String to double: ${stringToDouble('123.45')}");
  print("Int to String: ${intToString(99)}");
  print("Int to double: ${intToDouble(99)}");
  print('---');

  // 3. Conversion Function
  convertAndDisplay("42");
  print('---');

  // 4. Control Flow
  // If-Else: positive, negative, zero
  checkNumber(10);
  checkNumber(-3);
  checkNumber(0);

  // Voting eligibility
  checkVotingEligibility(16);
  checkVotingEligibility(21);

  // Switch Case: Day of week
  print(getDayOfWeek(3));
  print(getDayOfWeek(7));
  print(getDayOfWeek(9)); // Out of range

  // Loops
  print('For loop 1 to 10:');
  for (int i = 1; i <= 10; i++) {
    print(i);
  }

  print('While loop 10 to 1:');
  int j = 10;
  while (j >= 1) {
    print(j);
    j--;
  }

  print('Do-while loop 1 to 5:');
  int k = 1;
  do {
    print(k);
    k++;
  } while (k <= 5);

  print('---');

  // 5. Combine Data & Control Flow
  print('Iterate List<int>:');
  for (var num in numbers) {
    print('Number: $num');
    print(num % 2 == 0 ? 'Even' : 'Odd');
    switch (getCategory(num)) {
      case 'Small':
        print('Category: Small (1-10)');
        break;
      case 'Medium':
        print('Category: Medium (11-100)');
        break;
      case 'Large':
        print('Category: Large (101+)');
        break;
      default:
        print('Category: Unknown');
    }
    print('---');
  }
}

// 2. Type Conversion Functions
int stringToInt(String s) {
  return int.tryParse(s) ?? 0;
}

double stringToDouble(String s) {
  return double.tryParse(s) ?? 0.0;
}

String intToString(int n) {
  return n.toString();
}

double intToDouble(int n) {
  return n.toDouble();
}

// 3. Conversion Function
void convertAndDisplay(String number) {
  int intValue = int.tryParse(number) ?? 0;
  double doubleValue = double.tryParse(number) ?? 0.0;
  print('Converted to int: $intValue');
  print('Converted to double: $doubleValue');
}

// 4. Control Flow Functions
void checkNumber(int n) {
  if (n > 0) {
    print('$n is positive');
  } else if (n < 0) {
    print('$n is negative');
  } else {
    print('$n is zero');
  }
}

void checkVotingEligibility(int age) {
  if (age >= 18) {
    print('Age $age: Eligible to vote');
  } else {
    print('Age $age: Not eligible to vote');
  }
}

String getDayOfWeek(int day) {
  switch (day) {
    case 1:
      return 'Monday';
    case 2:
      return 'Tuesday';
    case 3:
      return 'Wednesday';
    case 4:
      return 'Thursday';
    case 5:
      return 'Friday';
    case 6:
      return 'Saturday';
    case 7:
      return 'Sunday';
    default:
      return 'Invalid day';
  }
}

// 5. Categorize numbers
String getCategory(int n) {
  if (n >= 1 && n <= 10) {
    return 'Small';
  } else if (n >= 11 && n <= 100) {
    return 'Medium';
  } else if (n >= 101) {
    return 'Large';
  } else {
    return 'Unknown';
  }
}