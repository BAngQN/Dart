// Lesson 03: Operators and Expressions
// This lesson covers all Dart operators and how to build expressions

void main() {
  print('=== Lesson 03: Operators and Expressions ===\n');

  // 1. ARITHMETIC OPERATORS
  print('1. Arithmetic Operators:');

  int a = 10;
  int b = 3;

  print('a = $a, b = $b');
  print('Addition: a + b = ${a + b}');
  print('Subtraction: a - b = ${a - b}');
  print('Multiplication: a * b = ${a * b}');
  print('Division: a / b = ${a / b}');
  print('Integer division: a ~/ b = ${a ~/ b}');
  print('Modulo: a % b = ${a % b}');

  // Unary operators
  print('\nUnary operators:');
  print('-a = ${-a}');
  print('++a = ${++a}'); // Pre-increment
  print('a++ = ${a++}'); // Post-increment (a is now 12)
  print('a after post-increment = $a');
  print('--a = ${--a}'); // Pre-decrement
  print('a-- = ${a--}'); // Post-decrement
  print('a after post-decrement = $a');

  // 2. RELATIONAL OPERATORS
  print('\n2. Relational Operators:');

  int x = 5;
  int y = 8;

  print('x = $x, y = $y');
  print('x == y: ${x == y}');
  print('x != y: ${x != y}');
  print('x > y: ${x > y}');
  print('x < y: ${x < y}');
  print('x >= y: ${x >= y}');
  print('x <= y: ${x <= y}');

  // 3. LOGICAL OPERATORS
  print('\n3. Logical Operators:');

  bool p = true;
  bool q = false;

  print('p = $p, q = $q');
  print('p && q (AND): ${p && q}');
  print('p || q (OR): ${p || q}');
  print('!p (NOT): ${!p}');
  print('!q (NOT): ${!q}');

  // Short-circuit evaluation
  print('\nShort-circuit evaluation:');
  bool result1 = false && expensiveOperation(); // Won't call expensiveOperation
  bool result2 = true || expensiveOperation(); // Won't call expensiveOperation
  print('Result 1: $result1');
  print('Result 2: $result2');

  // 4. ASSIGNMENT OPERATORS
  print('\n4. Assignment Operators:');

  int num = 10;
  print('Initial: num = $num');

  num += 5; // num = num + 5
  print('After +=5: num = $num');

  num -= 3; // num = num - 3
  print('After -=3: num = $num');

  num *= 2; // num = num * 2
  print('After *=2: num = $num');

  num ~/= 3; // num = num ~/ 3
  print('After ~/=3: num = $num');

  num %= 5; // num = num % 5
  print('After %=5: num = $num');

  // 5. CONDITIONAL OPERATORS
  print('\n5. Conditional Operators:');

  int age = 18;
  String status = age >= 18 ? 'Adult' : 'Minor';
  print('Age: $age, Status: $status');

  // Null-aware operators
  String? name;
  String displayName = name ?? 'Anonymous'; // If name is null, use 'Anonymous'
  print('Display name: $displayName');

  name ??= 'Default Name'; // Assign only if name is null
  print('Name after ??=: $name');

  // Null-aware access
  String? text = 'Hello';
  int? length = text.length; // Safe navigation
  print('Text length: $length');

  text = null;
  length = text?.length; // Returns null instead of throwing error
  print('Null text length: $length');

  // 6. TYPE TEST OPERATORS
  print('\n6. Type Test Operators:');

  dynamic variable = 'Hello';

  if (variable is String) {
    print('Variable is a String: $variable');
    print('Length: ${variable.length}'); // Smart cast
  }

  if (variable is! int) {
    print('Variable is not an int');
  }

  // 7. BITWISE OPERATORS
  print('\n7. Bitwise Operators:');

  int bits1 = 5; // 101 in binary
  int bits2 = 3; // 011 in binary

  print(
    'bits1 = $bits1 (${bits1.toRadixString(2)}), bits2 = $bits2 (${bits2.toRadixString(2)})',
  );
  print('AND: ${bits1 & bits2} (${(bits1 & bits2).toRadixString(2)})');
  print('OR: ${bits1 | bits2} (${(bits1 | bits2).toRadixString(2)})');
  print('XOR: ${bits1 ^ bits2} (${(bits1 ^ bits2).toRadixString(2)})');
  print('NOT: ${~bits1} (${(~bits1).toRadixString(2)})');
  print('Left shift: ${bits1 << 1} (${(bits1 << 1).toRadixString(2)})');
  print('Right shift: ${bits1 >> 1} (${(bits1 >> 1).toRadixString(2)})');

  // 8. CASCADE OPERATOR
  print('\n8. Cascade Operator:');

  var list = <String>['First']
    ..add('Second')
    ..add('Third')
    ..removeAt(1)
    ..insert(1, 'Modified');

  print('List after cascade operations: $list');

  // Null-aware cascade
  List<String>? nullableList;
  nullableList?.add('Item'); // Won't execute if nullableList is null
  print('Nullable list: $nullableList');

  // 9. SPREAD OPERATOR
  print('\n9. Spread Operator:');

  var list1 = [1, 2, 3];
  var list2 = [4, 5, 6];
  var combined = [...list1, ...list2];
  print('Combined list: $combined');

  // Null-aware spread
  List<int>? nullList;
  var safeList = [0, ...?nullList, 7];
  print('Safe list: $safeList');

  // 10. OPERATOR PRECEDENCE
  print('\n10. Operator Precedence:');

  int result = 2 + 3 * 4; // Multiplication first
  print('2 + 3 * 4 = $result');

  result = (2 + 3) * 4; // Parentheses override precedence
  print('(2 + 3) * 4 = $result');

  bool complexCondition = 5 > 3 && 10 < 20 || false;
  print('5 > 3 && 10 < 20 || false = $complexCondition');

  // 11. STRING OPERATORS
  print('\n11. String Operators:');

  String firstName = 'John';
  String lastName = 'Doe';

  String fullName = '$firstName $lastName';
  print('Concatenation: $fullName');

  String repeated = 'Ha' * 3;
  print('Repetition: $repeated');

  // 12. COLLECTION OPERATORS
  print('\n12. Collection Operators:');

  var numbers = [1, 2, 3];
  var moreNumbers = [4, 5];
  var allNumbers = [...numbers, ...moreNumbers];
  print('Spread in list: $allNumbers');

  var conditionalList = [
    1,
    2,
    if (true) 3,
    if (false) 4,
    for (var i in [5, 6]) i,
  ];
  print('Collection if/for: $conditionalList');

  print('\n=== End of Lesson 03 ===');
}

bool expensiveOperation() {
  print('Expensive operation called!');
  return true;
}

/*
KEY TAKEAWAYS:
1. Arithmetic: +, -, *, /, ~/, %
2. Relational: ==, !=, >, <, >=, <=
3. Logical: &&, ||, ! with short-circuit evaluation
4. Assignment: =, +=, -=, *=, /=, ~/=, %=
5. Conditional: ?:, ??, ??=, ?.
6. Type test: is, is!
7. Bitwise: &, |, ^, ~, <<, >>
8. Cascade: .. for chaining operations
9. Spread: ... for expanding collections
10. Null-aware operators for safe null handling

OPERATOR PRECEDENCE (highest to lowest):
1. Unary postfix: expr++, expr--, (), [], ., ?.
2. Unary prefix: -expr, !expr, ~expr, ++expr, --expr
3. Multiplicative: *, /, ~/, %
4. Additive: +, -
5. Shift: <<, >>
6. Bitwise AND: &
7. Bitwise XOR: ^
8. Bitwise OR: |
9. Relational: >=, >, <=, <, as, is, is!
10. Equality: ==, !=
11. Logical AND: &&
12. Logical OR: ||
13. Conditional: ?:
14. Cascade: ..
15. Assignment: =, *=, /=, +=, -=, &=, ^=, etc.

BEST PRACTICES:
- Use parentheses to clarify complex expressions
- Leverage null-aware operators for safer code
- Use cascade operator for fluent APIs
- Be mindful of operator precedence
- Use type test operators before casting
*/
