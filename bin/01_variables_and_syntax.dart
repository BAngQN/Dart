// Lesson 01: Variables and Basic Syntax
// This lesson covers Dart variables, declarations, and basic syntax

void main() {
  print('=== Lesson 01: Variables and Basic Syntax ===\n');

  // 1. VARIABLE DECLARATIONS
  print('1. Variable Declarations:');

  // var - type inference
  var name = 'John Doe';
  var age = 25;
  var isStudent = true;

  print('Name: $name (type: ${name.runtimeType})');
  print('Age: $age (type: ${age.runtimeType})');
  print('Is Student: $isStudent (type: ${isStudent.runtimeType})');

  // Explicit type declarations
  String city = 'New York';
  int population = 8000000;
  double temperature = 23.5;
  bool isCapital = false;

  print('\nCity: $city');
  print('Population: $population');
  print('Temperature: $temperature°C');
  print('Is Capital: $isCapital');

  // 2. FINAL vs CONST
  print('\n2. Final vs Const:');

  // final - runtime constant
  final DateTime now = DateTime.now();
  print('Current time (final): $now');

  // const - compile-time constant
  const String appName = 'Dart Learning App';
  const int maxRetries = 3;
  print('App name (const): $appName');
  print('Max retries (const): $maxRetries');

  // 3. LATE KEYWORD
  print('\n3. Late Keyword:');

  late String description;
  // description = 'This is initialized later';
  // print('Description: $description');

  // 4. NULLABLE VARIABLES (Null Safety)
  print('\n4. Nullable Variables:');

  String? nullableName;
  int? nullableAge;

  print('Nullable name: $nullableName');
  print('Nullable age: $nullableAge');

  // Safe assignment
  nullableName = 'Alice';
  nullableAge = 30;

  print('After assignment - Name: $nullableName, Age: $nullableAge');

  // 5. STRING INTERPOLATION
  print('\n5. String Interpolation:');

  String firstName = 'Jane';
  String lastName = 'Smith';
  int userAge = 28;

  // Simple interpolation
  print('Hello, $firstName!');

  // Expression interpolation
  print('Full name: ${'$firstName $lastName'}');
  print('Age next year: ${userAge + 1}');
  print('Name length: ${firstName.length + lastName.length}');

  // 6. MULTI-LINE STRINGS
  print('\n6. Multi-line Strings:');

  String multiLine = '''
This is a multi-line string.
It can span multiple lines
without concatenation.
  ''';

  String rawString = r'This is a raw string with \n \t special characters';

  print('Multi-line:$multiLine');
  print('Raw string: $rawString');

  // 7. DYNAMIC TYPE
  print('\n7. Dynamic Type:');

  dynamic dynamicVar = 'Initially a string';
  print('Dynamic var: $dynamicVar (${dynamicVar.runtimeType})');

  dynamicVar = 42;
  print('Dynamic var: $dynamicVar (${dynamicVar.runtimeType})');

  dynamicVar = [1, 2, 3];
  print('Dynamic var: $dynamicVar (${dynamicVar.runtimeType})');

  // 8. VARIABLE SCOPE
  print('\n8. Variable Scope:');

  String globalVar = 'I am global';

  {
    String localVar = 'I am local';
    print('Inside block - Global: $globalVar');
    print('Inside block - Local: $localVar');
  }

  print('Outside block - Global: $globalVar');
  // print('Outside block - Local: $localVar'); // This would cause an error

  print('\n=== End of Lesson 01 ===');
}

/*
KEY TAKEAWAYS:
1. Use 'var' for type inference, explicit types for clarity
2. 'final' for runtime constants, 'const' for compile-time constants
3. 'late' for non-nullable variables initialized later
4. Use '?' for nullable types in null-safe Dart
5. String interpolation with $ and ${}
6. Multi-line strings with ''' and raw strings with r''
7. 'dynamic' type can hold any value (use sparingly)
8. Variables have block scope

BEST PRACTICES:
- Prefer 'final' over 'var' when value won't change
- Use explicit types for public APIs
- Avoid 'dynamic' unless absolutely necessary
- Use meaningful variable names
- Initialize variables close to their usage
*/
