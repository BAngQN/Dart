// Lesson 05: Functions and Methods
// This lesson covers function declaration, parameters, return types, and advanced features

void main() {
  print('=== Lesson 05: Functions and Methods ===\n');

  // 1. BASIC FUNCTION DECLARATION
  print('1. Basic Function Declaration:');

  // Function with no parameters and no return value
  sayHello();

  // Function with parameters and return value
  int sum = add(5, 3);
  print('Sum: $sum');

  // Function with different parameter types
  String greeting = greet('Alice', 25);
  print('Greeting: $greeting');

  // 2. RETURN TYPES
  print('\n2. Return Types:');

  // Explicit return type
  double area = calculateArea(5.0, 10.0);
  print('Area: $area');

  // Explicit return type
  int product = multiplyNumbers(4, 7);
  print('Product: $product');

  // Void return type
  printMessage('This is a void function');

  // Dynamic return type (avoid when possible)
  dynamic flexibleResult = flexibleFunction(true);
  print('Flexible result: $flexibleResult');

  // 3. OPTIONAL PARAMETERS
  print('\n3. Optional Parameters:');

  // Positional optional parameters
  print('Default introduction: ${introduce('Bob')}');
  print('With age: ${introduce('Carol', 30)}');
  print('With age and city: ${introduce('Dave', 25, 'New York')}');

  // Named parameters
  print('Order with named params: ${createOrder('Laptop', price: 999.99)}');
  print(
    'Full order: ${createOrder('Phone', price: 599.99, quantity: 2, discount: 0.1)}',
  );

  // Required named parameters
  try {
    String userProfile = createUserProfile(
      name: 'John',
      email: 'john@example.com',
    );
    print('User profile: $userProfile');
  } catch (e) {
    print('Error: $e');
  }

  // 4. DEFAULT PARAMETER VALUES
  print('\n4. Default Parameter Values:');

  print('Power with default exponent: ${power(2)}'); // 2^2 = 4
  print('Power with custom exponent: ${power(2, 3)}'); // 2^3 = 8

  print('Format with defaults: ${formatText('Hello')}');
  print(
    'Format custom: ${formatText('World', uppercase: true, prefix: '>>> ')}',
  );

  // 5. FUNCTION EXPRESSIONS AND ARROW FUNCTIONS
  print('\n5. Function Expressions and Arrow Functions:');

  // Function expression
  int square(int x) => x * x;
  print('Square of 6: ${square(6)}');

  // Anonymous function
  var numbers = [1, 2, 3, 4, 5];
  var doubled = numbers.map((x) => x * 2).toList();
  print('Doubled numbers: $doubled');

  // Multi-line arrow function (not recommended, use regular function)
  int complexCalculation(int a, int b) {
    int temp = a * b;
    return temp + (temp ~/ 2);
  }

  print('Complex calculation: ${complexCalculation(4, 5)}');

  // 6. HIGHER-ORDER FUNCTIONS
  print('\n6. Higher-Order Functions:');

  // Function that takes another function as parameter
  int result1 = calculate(10, 5, add);
  int result2 = calculate(10, 5, subtract);
  print('Calculate with add: $result1');
  print('Calculate with subtract: $result2');

  // Function that returns a function
  var addFive = createAdder(5);
  print('Add five to 10: ${addFive(10)}');

  // Using built-in higher-order functions
  var fruits = ['apple', 'banana', 'cherry'];
  var uppercaseFruits = fruits.map((fruit) => fruit.toUpperCase()).toList();
  print('Uppercase fruits: $uppercaseFruits');

  var longFruits = fruits.where((fruit) => fruit.length > 5).toList();
  print('Long fruits: $longFruits');

  // 7. CLOSURES
  print('\n7. Closures:');

  var counter = createCounter();
  print('Counter: ${counter()}'); // 1
  print('Counter: ${counter()}'); // 2
  print('Counter: ${counter()}'); // 3

  var multiplier = createMultiplier(3);
  print('Multiply by 3: ${multiplier(4)}'); // 12
  print('Multiply by 3: ${multiplier(7)}'); // 21

  // 8. RECURSIVE FUNCTIONS
  print('\n8. Recursive Functions:');

  print('Factorial of 5: ${factorial(5)}');
  print('Fibonacci of 10: ${fibonacci(10)}');
  print('Sum of 1 to 100: ${sumToN(100)}');

  // 9. GENERATOR FUNCTIONS
  print('\n9. Generator Functions:');

  // Synchronous generator
  print('Even numbers up to 10:');
  for (int even in generateEvenNumbers(10)) {
    print('  $even');
  }

  // Recursive generator
  print('Fibonacci sequence (first 8):');
  for (int fib in fibonacciSequence().take(8)) {
    print('  $fib');
  }

  // 10. FUNCTION TYPES AND TYPEDEFS
  print('\n10. Function Types and Typedefs:');

  // Using typedef
  MathOperation operation = add;
  print('Using typedef: ${operation(15, 25)}');

  // Function type as parameter
  int mathResult = performOperation(20, 10, divide);
  print('Division result: $mathResult');

  // List of functions
  int multiplyOp(int a, int b) => a * b;
  List<MathOperation> operations = [add, subtract, multiplyOp];
  for (var op in operations) {
    print('Operation result: ${op(8, 3)}');
  }

  // 11. EXTENSION METHODS
  print('\n11. Extension Methods:');

  String text = 'hello world';
  print('Capitalized: ${text.capitalize()}');
  print('Is palindrome: ${text.isPalindrome()}');

  int number = 7;
  print('Is even: ${number.isEven}'); // Built-in
  print('Is prime: ${number.isPrime()}'); // Custom extension

  // 12. ASYNC FUNCTIONS (Preview)
  print('\n12. Async Functions (Preview):');

  // Note: Full async/await will be covered in detail in Lesson 16
  print('Demonstrating async function structure...');

  // This won't actually run async in this example
  demonstrateAsyncStructure();

  print('\n=== End of Lesson 05 ===');
}

// Basic function declarations
void sayHello() {
  print('Hello from a basic function!');
}

int add(int a, int b) {
  return a + b;
}

String greet(String name, int age) {
  return 'Hello $name, you are $age years old';
}

// Return type examples
double calculateArea(double width, double height) {
  return width * height;
}

int multiplyNumbers(int a, int b) {
  return a * b; // Explicit return type
}

void printMessage(String message) {
  print('Message: $message');
}

dynamic flexibleFunction(bool returnString) {
  if (returnString) {
    return 'I am a string';
  } else {
    return 42;
  }
}

// Optional parameters
String introduce(String name, [int? age, String? city]) {
  String intro = 'Hi, I am $name';
  if (age != null) intro += ', I am $age years old';
  if (city != null) intro += ', from $city';
  return intro;
}

String createOrder(
  String item, {
  required double price,
  int quantity = 1,
  double discount = 0.0,
}) {
  double total = price * quantity * (1 - discount);
  return 'Order: $quantity x $item = \$${total.toStringAsFixed(2)}';
}

String createUserProfile({
  required String name,
  required String email,
  String role = 'user',
}) {
  return 'Profile: $name ($email) - Role: $role';
}

// Default parameters
int power(int base, [int exponent = 2]) {
  int result = 1;
  for (int i = 0; i < exponent; i++) {
    result *= base;
  }
  return result;
}

String formatText(String text, {bool uppercase = false, String prefix = ''}) {
  String result = prefix + text;
  return uppercase ? result.toUpperCase() : result;
}

// Higher-order functions
int calculate(int a, int b, int Function(int, int) operation) {
  return operation(a, b);
}

int subtract(int a, int b) => a - b;
int divide(int a, int b) => a ~/ b;

Function(int) createAdder(int addValue) {
  return (int x) => x + addValue;
}

// Closures
Function() createCounter() {
  int count = 0;
  return () => ++count;
}

Function(int) createMultiplier(int factor) {
  return (int value) => value * factor;
}

// Recursive functions
int factorial(int n) {
  if (n <= 1) return 1;
  return n * factorial(n - 1);
}

int fibonacci(int n) {
  if (n <= 1) return n;
  return fibonacci(n - 1) + fibonacci(n - 2);
}

int sumToN(int n) {
  if (n <= 0) return 0;
  return n + sumToN(n - 1);
}

// Generator functions
Iterable<int> generateEvenNumbers(int max) sync* {
  for (int i = 0; i <= max; i += 2) {
    yield i;
  }
}

Iterable<int> fibonacciSequence() sync* {
  int a = 0, b = 1;
  while (true) {
    yield a;
    int temp = a + b;
    a = b;
    b = temp;
  }
}

// Typedefs
typedef MathOperation = int Function(int, int);

int performOperation(int a, int b, MathOperation operation) {
  return operation(a, b);
}

// Extension methods
extension StringExtensions on String {
  String capitalize() {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }

  bool isPalindrome() {
    String cleaned = toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    return cleaned == cleaned.split('').reversed.join('');
  }
}

extension IntExtensions on int {
  bool isPrime() {
    if (this <= 1) return false;
    if (this <= 3) return true;
    if (this % 2 == 0 || this % 3 == 0) return false;

    for (int i = 5; i * i <= this; i += 6) {
      if (this % i == 0 || this % (i + 2) == 0) return false;
    }
    return true;
  }
}

// Async structure demonstration
void demonstrateAsyncStructure() {
  print('Async functions use Future<T> return type');
  print('They use async keyword and await for asynchronous operations');
  print('Example: Future<String> fetchData() async { ... }');
}

/*
KEY TAKEAWAYS:
1. Functions are first-class objects in Dart
2. Support optional positional and named parameters
3. Arrow functions for simple expressions
4. Higher-order functions enable functional programming
5. Closures capture and maintain state
   A Closure is a function that captures variables from its surrounding scope. ( main reason)
   This allows the closure to maintain state between invocations, 
   as it retains access to those captured variables even after the outer function has completed execution.
   a closure = function + its surrounding context.
6. Generators produce lazy sequences
| Concept      | Think of it like...                                             |
| ------------ | --------------------------------------------------------------- |
| **Iterable** | A **box of water bottles** — all water (data) is already there. |
| **Stream**   | A **water pipe** — water (data) flows over time.                |
  | Type                       | Keyword  | Returns       | Use Case                                                  |
| -------------------------- | -------- | ------------- | --------------------------------------------------------- |
| **Synchronous generator**  | `sync*`  | `Iterable<T>` | When values are produced immediately                      |
| **Asynchronous generator** | `async*` | `Stream<T>`   | When values are produced over time (e.g., network events) |
7. Extension methods add functionality to existing types
8. Typedefs create function type aliases
9. Recursive functions can solve complex problems
10. Async functions handle asynchronous operations

FUNCTION PARAMETER TYPES:
1. Required positional: func(a, b)
2. Optional positional: func(a, [b, c])
3. Named: func({a, b})
4. Required named: func({required a, b})
5. Mixed: func(a, [b], {c, required d})

BEST PRACTICES:
1. Use descriptive function names
2. Keep functions small and focused
3. Prefer named parameters for multiple optional params
4. Use arrow functions for simple expressions
5. Document complex functions
6. Avoid deep recursion without tail call optimization
7. Use typedefs for complex function signatures
8. Leverage extension methods for utility functions
9. Handle edge cases in recursive functions
10. Use generators for large sequences

FUNCTION TYPES:
- void Function() - No parameters, no return
- int Function(int) - One int parameter, returns int
- Future<String> Function() - Async function returning String
- T Function<T>(T) - Generic function
*/
