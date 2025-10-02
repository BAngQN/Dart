// Lesson 04: Control Flow Statements
// This lesson covers all control flow statements in Dart

void main() {
  print('=== Lesson 04: Control Flow Statements ===\n');

  // 1. IF-ELSE STATEMENTS
  print('1. If-Else Statements:');

  int score = 85;

  if (score >= 90) {
    print('Grade: A');
  } else if (score >= 80) {
    print('Grade: B');
  } else if (score >= 70) {
    print('Grade: C');
  } else if (score >= 60) {
    print('Grade: D');
  } else {
    print('Grade: F');
  }

  // Ternary operator (conditional expression)
  String result = score >= 60 ? 'Pass' : 'Fail';
  print('Result: $result');

  // Null-aware conditional with null coalescing
  String? userName = null;
  String greeting = 'Hello, ${userName ?? 'stranger'}!';
  print('Greeting: $greeting');

  // 2. SWITCH STATEMENTS
  print('\n2. Switch Statements:');

  String day = 'Monday';

  switch (day) {
    case 'Monday':
      print('Start of the work week');
      break;
    case 'Tuesday':
    case 'Wednesday':
    case 'Thursday':
      print('Midweek');
      break;
    case 'Friday':
      print('TGIF!');
      break;
    case 'Saturday':
    case 'Sunday':
      print('Weekend!');
      break;
    default:
      print('Invalid day');
  }

  // Switch with enum
  Status taskStatus = Status.inProgress;

  switch (taskStatus) {
    case Status.pending:
      print('Task is waiting to be started');
      break;
    case Status.inProgress:
      print('Task is currently being worked on');
      break;
    case Status.completed:
      print('Task is finished');
      break;
    case Status.cancelled:
      print('Task was cancelled');
      break;
  }

  // 3. FOR LOOPS
  print('\n3. For Loops:');

  // Traditional for loop
  print('Traditional for loop:');
  for (int i = 0; i < 5; i++) {
    print('Count: $i');
  }

  // For-in loop with lists
  print('\nFor-in loop with list:');
  List<String> fruits = ['apple', 'banana', 'orange'];
  for (String fruit in fruits) {
    print('Fruit: $fruit');
  }

  // For-in loop with sets
  print('\nFor-in loop with set:');
  Set<int> numbers = {1, 2, 3, 4, 5};
  for (int number in numbers) {
    print('Number: $number');
  }

  // For-in loop with maps
  print('\nFor-in loop with map:');
  Map<String, int> ages = {'Alice': 25, 'Bob': 30, 'Charlie': 35};
  for (String name in ages.keys) {
    print('$name is ${ages[name]} years old');
  }

  // Using entries for both key and value
  for (MapEntry<String, int> entry in ages.entries) {
    print('${entry.key}: ${entry.value}');
  }

  // 4. WHILE LOOPS
  print('\n4. While Loops:');

  int count = 0;
  while (count < 3) {
    print('While count: $count');
    count++;
  }

  // Do-while loop
  print('\nDo-while loop:');
  int doCount = 0;
  do {
    print('Do-while count: $doCount');
    doCount++;
  } while (doCount < 3);

  // 5. BREAK AND CONTINUE
  print('\n5. Break and Continue:');

  print('Using break:');
  for (int i = 0; i < 10; i++) {
    if (i == 5) {
      break; // Exit the loop when i equals 5
    }
    print('Break example: $i');
  }

  print('\nUsing continue:');
  for (int i = 0; i < 10; i++) {
    if (i % 2 == 0) {
      continue; // Skip even numbers
    }
    print('Continue example (odd): $i');
  }

  // 6. LABELED STATEMENTS
  print('\n6. Labeled Statements:');

  // Example 1: Basic nested loop with labeled break
  print('Example 1 - Matrix search with labeled break:');
  List<List<int>> matrix = [
    [1, 2, 3],
    [4, 5, 6],
    [7, 8, 9],
  ];

  int target = 5;
  bool found = false;

  matrixSearch:
  for (int row = 0; row < matrix.length; row++) {
    for (int col = 0; col < matrix[row].length; col++) {
      print('Checking matrix[$row][$col] = ${matrix[row][col]}');
      if (matrix[row][col] == target) {
        print('Found $target at position [$row][$col]');
        found = true;
        break matrixSearch; // Exit both loops immediately
      }
    }
  }

  if (!found) {
    print('Target $target not found in matrix');
  }

  print('\nExample 2 - Processing nested data with labeled continue:');
  List<List<String>> departments = [
    ['HR', 'Alice', 'Bob'],
    ['IT', 'Charlie', 'David', 'Eve'],
    ['Finance', 'Frank'],
  ];

  departmentLoop:
  for (int i = 0; i < departments.length; i++) {
    String deptName = departments[i][0];
    print('\\nProcessing department: $deptName');

    // Skip departments with less than 3 people
    if (departments[i].length < 3) {
      print('Skipping $deptName - not enough staff');
      continue departmentLoop;
    }

    // Process employees (skip department name at index 0)
    for (int j = 1; j < departments[i].length; j++) {
      String employee = departments[i][j];
      print('  Processing employee: $employee');

      // If we find a specific employee, move to next department
      if (employee == 'Charlie') {
        print('  Found Charlie! Moving to next department');
        continue departmentLoop;
      }
    }
    print('Finished processing all employees in $deptName');
  }

  print('\nExample 3 - Game board traversal:');
  List<List<String>> gameBoard = [
    ['⬜', '⬜', '💎', '⬜'],
    ['⬜', '🕳️', '⬜', '⬜'],
    ['👾', '⬜', '⬜', '🏆'],
    ['⬜', '⬜', '⬜', '⬜'],
  ];

  // Find path avoiding holes
  pathFinding:
  for (int row = 0; row < gameBoard.length; row++) {
    for (int col = 0; col < gameBoard[row].length; col++) {
      String cell = gameBoard[row][col];
      print('Exploring [$row,$col]: $cell');

      if (cell == '🕳️') {
        print('Danger! Hole found at [$row,$col] - avoiding this area');
        continue pathFinding; // Skip to next row
      }

      if (cell == '🏆') {
        print('Victory! Found treasure at [$row,$col]');
        break pathFinding; // Mission accomplished
      }

      if (cell == '👾') {
        print('Enemy spotted at [$row,$col] - retreat!');
        break pathFinding; // Emergency exit
      }
    }
  }

  print('\nExample 4 - File processing with error handling:');
  List<String> fileNames = [
    'config.txt',
    'data.csv',
    'corrupt.bin',
    'report.pdf',
  ];
  List<String> validExtensions = ['txt', 'csv', 'pdf'];

  fileProcessing:
  for (String fileName in fileNames) {
    print('\\nProcessing file: $fileName');

    // Check file extension
    String extension = fileName.split('.').last;
    if (!validExtensions.contains(extension)) {
      print('Skipping $fileName - unsupported extension: $extension');
      continue fileProcessing;
    }

    // Simulate file processing
    for (int chunk = 1; chunk <= 3; chunk++) {
      print('  Processing chunk $chunk of $fileName');

      // Simulate corruption detection
      if (fileName.contains('corrupt') && chunk == 2) {
        print('  Corruption detected in $fileName at chunk $chunk');
        print('  Aborting file processing and moving to next file');
        continue fileProcessing; // Skip to next file
      }
    }
    print('Successfully processed: $fileName');
  }

  print('\nExample 5 - Triple nested loop with multiple labels:');
  buildingSearch:
  for (int building = 1; building <= 2; building++) {
    print('\\nSearching Building $building');

    floorSearch:
    for (int floor = 1; floor <= 3; floor++) {
      print('  Floor $floor');

      roomSearch:
      for (int room = 1; room <= 3; room++) {
        print('    Checking Room $room');

        // Different conditions for different control flow
        if (building == 1 && floor == 2 && room == 2) {
          print(
            '    Found target in Building $building, Floor $floor, Room $room!',
          );
          break buildingSearch; // Exit all three loops
        }

        if (floor == 1 && room == 3) {
          print('    Room 3 on floor 1 is always locked, skip to next floor');
          continue floorSearch; // Skip to next floor
        }

        if (room == 2) {
          print('    Room 2 needs special access, skipping');
          continue roomSearch; // Skip to next room
        }
      }
    }
  }

  print('\nExample 6 - Data validation with labeled loops:');
  List<Map<String, dynamic>> users = [
    {'name': 'Alice', 'age': 25, 'email': 'alice@example.com'},
    {'name': '', 'age': 30, 'email': 'bob@example.com'}, // Invalid name
    {
      'name': 'Charlie',
      'age': -5,
      'email': 'charlie@example.com',
    }, // Invalid age
    {'name': 'David', 'age': 35, 'email': 'invalid-email'}, // Invalid email
    {'name': 'Eve', 'age': 28, 'email': 'eve@example.com'},
  ];

  List<String> validationRules = ['name', 'age', 'email'];

  userValidation:
  for (int i = 0; i < users.length; i++) {
    Map<String, dynamic> user = users[i];
    print('\\nValidating user ${i + 1}: ${user['name']}');

    ruleValidation:
    for (String rule in validationRules) {
      print('  Checking $rule rule...');

      if (rule == 'name' && (user['name'] == null || user['name'].isEmpty)) {
        print('  ❌ Name validation failed for user ${i + 1}');
        continue userValidation; // Skip to next user
      }

      if (rule == 'age' && user['age'] < 0) {
        print('  ❌ Age validation failed for user ${i + 1}');
        continue userValidation; // Skip to next user
      }

      if (rule == 'email' && !user['email'].contains('@')) {
        print('  ❌ Email validation failed for user ${i + 1}');
        continue userValidation; // Skip to next user
      }

      // Special case: if this is a premium validation and user is valid so far
      if (rule == 'email' && user['name'] == 'Eve') {
        print('  🌟 Premium user detected - skipping remaining validations');
        break ruleValidation; // Skip remaining validation rules for this user
      }

      print('  ✅ $rule validation passed');
    }
    print('  🎉 All validations passed for ${user['name']}');
  }

  // 7. EXCEPTION HANDLING
  print('\n7. Exception Handling:');

  // Try-catch
  try {
    int result = 10 ~/ 0; // This will throw an exception
    print('Result: $result');
  } catch (e) {
    print('Caught exception: $e');
  }

  // Try-catch with specific exception type
  try {
    List<int> list = [1, 2, 3];
    print(list[10]); // This will throw RangeError
  } on RangeError catch (e) {
    print('Range error: $e');
  } catch (e) {
    print('Other error: $e');
  }

  // Try-catch-finally
  try {
    print('In try block');
    throw Exception('Custom exception');
  } catch (e) {
    print('In catch block: $e');
  } finally {
    print('In finally block (always executes)');
  }

  // Multiple catch blocks
  try {
    riskyOperation(2);
  } on FormatException catch (e) {
    print('Format exception: $e');
  } on ArgumentError catch (e) {
    print('Argument error: $e');
  } catch (e, stackTrace) {
    print('Unknown error: $e');
    print('Stack trace: $stackTrace');
  }

  // 8. ASSERT STATEMENTS
  print('\n8. Assert Statements:');

  int age = 25;
  assert(age >= 0, 'Age cannot be negative'); // Only runs in debug mode
  print('Age assertion passed: $age');

  String? username = 'john_doe';
  assert(username.isNotEmpty, 'Username is required');
  print('Username assertion passed: $username');

  // 9. EARLY RETURN PATTERN
  print('\n9. Early Return Pattern:');

  String? validateUser(String? name, int? age) {
    if (name == null || name.isEmpty) {
      return 'Name is required';
    }

    if (age == null || age < 0) {
      return 'Valid age is required';
    }

    if (age < 18) {
      return 'Must be 18 or older';
    }

    return null; // No validation errors
  }

  String? error1 = validateUser('John', 25);
  String? error2 = validateUser('', 25);
  String? error3 = validateUser('John', 16);

  print('Validation 1: ${error1 ?? 'Valid'}');
  print('Validation 2: ${error2 ?? 'Valid'}');
  print('Validation 3: ${error3 ?? 'Valid'}');

  // 10. PATTERN MATCHING (Dart 3.0+)
  print('\n10. Pattern Matching Examples:');

  // Switch expressions → produces a value, must be used (return/assign).
  String getDayType(int day) {
    return switch (day) {
      1 || 7 => 'Weekend',
      >= 2 && <= 6 => 'Weekday',
      _ => 'Invalid day',
    };
  }

  print('Day 1 type: ${getDayType(1)}');
  print('Day 3 type: ${getDayType(3)}');
  print('Day 8 type: ${getDayType(8)}');

  // Destructuring with patterns
  // (int, String) is record type and (25, 'John') is a record value
  (int, String) userInfo = (25, 'John');
  var (userAge, userFullName) = userInfo;
  print('Destructured - Age: $userAge, Name: $userFullName');

  var person = Person('Alice', "Vietnam");
  var Person(:name, :address) = person;
  print('Destructured Person - Name: $name, Address: $address');

  var Person(name: n, address: a) = person;
  print('Destructured Person with aliases - Name: $n, Address: $address');

  print('\n=== End of Lesson 04 ===');
}

class Person {
  String name;
  String address;

  Person(this.name, this.address);
}

enum Status { pending, inProgress, completed, cancelled }

void riskyOperation(int type) {
  switch (type) {
    case 1:
      throw FormatException('Invalid format');
    case 2:
      throw ArgumentError('Invalid argument');
    default:
      throw Exception('Unknown error');
  }
}

/*
KEY TAKEAWAYS:
1. If-else for conditional execution
2. Switch for multiple value comparisons
3. For loops: traditional and for-in
4. While and do-while for conditional repetition
5. Break and continue for loop control
6. Labels for breaking/continuing nested loops
7. Try-catch-finally for exception handling
8. Assert for debug-time checking
9. Early return for cleaner validation logic
10. Pattern matching for modern control flow

CONTROL FLOW BEST PRACTICES:
1. Use early returns to reduce nesting
2. Prefer for-in loops for collections
3. Use specific exception types in catch blocks
4. Always include finally for cleanup code
5. Use assert for debugging assumptions
6. Avoid deep nesting with guard clauses
7. Use switch expressions for simple mappings
8. Label nested loops for clarity
9. Handle all possible cases in switch
10. Use pattern matching for complex data

EXCEPTION HANDLING HIERARCHY:
- Exception (base class)
  - FormatException
  - ArgumentError
  - RangeError
  - StateError
  - UnsupportedError
  - And many more...

Remember: Exceptions should be used for exceptional cases, not normal control flow!
*/
