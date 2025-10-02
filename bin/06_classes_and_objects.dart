// Lesson 06: Classes and Objects
// This lesson covers class declaration, constructors, properties, methods, and object creation

void main() {
  print('=== Lesson 06: Classes and Objects ===\n');

  // 1. BASIC CLASS DECLARATION
  print('1. Basic Class Declaration:');

  Person person1 = Person('Alice', 30);
  print('Person: ${person1.name}, Age: ${person1.age}');
  person1.introduce();
  person1.celebrateBirthday();
  print('After birthday: ${person1.age}');

  // 2. CONSTRUCTORS
  print('\n2. Constructors:');

  // Default constructor
  Student student1 = Student('Bob', 20, 'Computer Science');
  print('Student: ${student1.name}, Major: ${student1.major}');

  // Named constructor
  Student graduateStudent = Student.graduate('Carol', 25, 'Mathematics', 'PhD');
  print('Graduate: ${graduateStudent.name}, Degree: ${graduateStudent.degree}');

  // Factory constructor
  Student transferStudent = Student.transfer('Dave', 22, 'Physics', 'MIT');
  print('Transfer student: ${transferStudent.name}');

  // 3. PROPERTIES AND GETTERS/SETTERS
  print('\n3. Properties and Getters/Setters:');

  Rectangle rect = Rectangle(10, 20);
  print('Rectangle: ${rect.width} x ${rect.height}');
  print('Area: ${rect.area}');
  print('Perimeter: ${rect.perimeter}');

  rect.width = 15;
  rect.height = 25;
  print('After resizing: ${rect.width} x ${rect.height}');
  print('New area: ${rect.area}');

  // 4. PRIVATE MEMBERS
  print('\n4. Private Members:');

  BankAccount account = BankAccount('12345', 1000.0);
  print('Account: ${account.accountNumber}');
  print('Balance: \$${account.balance}');

  account.deposit(500.0);
  account.withdraw(200.0);
  account.withdraw(2000.0); // Should fail

  // 5. STATIC MEMBERS
  print('\n5. Static Members:');

  print('Math constants:');
  print('PI: ${MathUtils.pi}');
  print('E: ${MathUtils.e}');

  print('Calculations:');
  print('Circle area (radius 5): ${MathUtils.circleArea(5)}');
  print('Power (2^8): ${MathUtils.power(2, 8)}');
  print('Objects created: ${MathUtils.objectCount}');

  // 6. METHOD TYPES
  print('\n6. Method Types:');

  Calculator calc = Calculator();
  print('Initial value: ${calc.value}');
  calc.add(10).add(5);
  print('After adding 10 and 5: ${calc.value}');
  calc.subtract(3);
  print('After subtracting 3: ${calc.value}');
  calc.multiply(2);
  print('After multiplying by 2: ${calc.value}');
  calc.divide(4);
  print('After dividing by 4: ${calc.value}');

  // Chaining methods
  calc.reset().add(100).subtract(30).multiply(2);
  print('Chained result: ${calc.value}');

  // 7. CONST CONSTRUCTORS
  print('\n7. Const Constructors:');

  // Const objects
  const Point p1 = Point(0, 0);
  const Point p2 = Point(0, 0);
  const Point p3 = Point(1, 1);

  print('p1 == p2: ${p1 == p2}'); // true (same instance)
  print('p1 == p3: ${p1 == p3}'); // false
  print('p1 identical to p2: ${identical(p1, p2)}'); // true

  // 8. OBJECT COMPARISON
  print('\n8. Object Comparison:');

  Employee emp1 = Employee('John', 1001);
  Employee emp2 = Employee('John', 1001);
  Employee emp3 = Employee('Jane', 1002);

  print('emp1 == emp2: ${emp1 == emp2}'); // true (same data)
  print('emp1 == emp3: ${emp1 == emp3}'); // false
  print('emp1 hashCode: ${emp1.hashCode}');
  print('emp2 hashCode: ${emp2.hashCode}');

  // 9. toString() METHOD
  print('\n9. toString() Method:');

  Product product = Product('Laptop', 999.99, 'Electronics');
  print('Product: $product'); // Uses toString()

  // 10. CASCADE NOTATION
  print('\n10. Cascade Notation:');

  StringBuilder sb = StringBuilder()
    ..append('Hello')
    ..append(' ')
    ..append('World')
    ..append('!');

  print('StringBuilder result: ${sb.toString()}');

  // Configure multiple properties at once
  Car()
    ..brand = 'Tesla'
    ..model = 'Model 3'
    ..year = 2023
    ..start();

  print('\n=== End of Lesson 06 ===');
}

// Basic class
class Person {
  String name;
  int age;

  // Constructor
  Person(this.name, this.age);

  // Methods
  void introduce() {
    print('Hi, I am $name and I am $age years old.');
  }

  void celebrateBirthday() {
    age++;
    print('Happy birthday! Now I am $age years old.');
  }
}

// Class with multiple constructors
class Student {
  String name;
  int age;
  String major;
  String? degree;

  // Default constructor
  Student(this.name, this.age, this.major);

  // Named constructor
  Student.graduate(this.name, this.age, this.major, this.degree);

  // Factory constructor
  factory Student.transfer(String name, int age, String major, String previousSchool) {
    print('Processing transfer from $previousSchool');
    return Student(name, age, major);
  }
}

// Class with getters and setters
class Rectangle {
  double _width;
  double _height;

  Rectangle(this._width, this._height);

  // Getters
  double get width => _width;
  double get height => _height;
  double get area => _width * _height;
  double get perimeter => 2 * (_width + _height);

  // Setters
  set width(double value) {
    if (value > 0) {
      _width = value;
    } else {
      print('Width must be positive');
    }
  }

  set height(double value) {
    if (value > 0) {
      _height = value;
    } else {
      print('Height must be positive');
    }
  }
}

// Class with private members
class BankAccount {
  String accountNumber;
  double _balance; // Private field

  BankAccount(this.accountNumber, this._balance);

  double get balance => _balance;

  void deposit(double amount) {
    if (_validateTransaction(amount)) {
      _balance += amount;
      print('Deposited \$${amount.toStringAsFixed(2)}. New balance: \$${_balance.toStringAsFixed(2)}');
    }
  }

  void withdraw(double amount) {
    if (_validateTransaction(amount) && amount <= _balance) {
      _balance -= amount;
      print('Withdrew \$${amount.toStringAsFixed(2)}. New balance: \$${_balance.toStringAsFixed(2)}');
    } else {
      print('Insufficient funds or invalid amount');
    }
  }

  bool _validateTransaction(double amount) {
    bool isValid = amount > 0 && amount <= _balance;
    if (!isValid) {
      print('Transaction validation failed');
    }
    return isValid;
  }
}

// Class with static members
class MathUtils {
  static const double pi = 3.14159;
  static const double e = 2.71828;
  static int objectCount = 0;

  // Static methods
  static double circleArea(double radius) {
    objectCount++;
    return pi * radius * radius;
  }

  static double power(double base, int exponent) {
    objectCount++;
    double result = 1;
    for (int i = 0; i < exponent; i++) {
      result *= base;
    }
    return result;
  }
}

// Class with method chaining
class Calculator {
  double _value = 0;

  double get value => _value;

  Calculator add(double number) {
    _value += number;
    return this;
  }

  Calculator subtract(double number) {
    _value -= number;
    return this;
  }

  Calculator multiply(double number) {
    _value *= number;
    return this;
  }

  Calculator divide(double number) {
    if (number != 0) {
      _value /= number;
    } else {
      print('Cannot divide by zero');
    }
    return this;
  }

  Calculator reset() {
    _value = 0;
    return this;
  }
}

// Const constructor
class Point {
  final int x;
  final int y;

  const Point(this.x, this.y);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Point && other.x == x && other.y == y;
  }

  @override
  int get hashCode => x.hashCode ^ y.hashCode;

  @override
  String toString() => 'Point($x, $y)';
}

// Class with overridden methods
class Employee {
  String name;
  int employeeId;

  Employee(this.name, this.employeeId);

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Employee &&
        other.name == name &&
        other.employeeId == employeeId;
  }

  @override
  int get hashCode => name.hashCode ^ employeeId.hashCode;

  @override
  String toString() => 'Employee(name: $name, id: $employeeId)';
}

// Class with custom toString
class Product {
  String name;
  double price;
  String category;

  Product(this.name, this.price, this.category);

  @override
  String toString() {
    return '$name (\$${price.toStringAsFixed(2)}) - $category';
  }
}

// Class for cascade notation example
class StringBuilder {
  final List<String> _buffer = [];

  StringBuilder append(String text) {
    _buffer.add(text);
    return this;
  }

  StringBuilder clear() {
    _buffer.clear();
    return this;
  }

  @override
  String toString() => _buffer.join('');
}

// Car class for cascade example
class Car {
  String? brand;
  String? model;
  int? year;

  void start() {
    print('Starting $brand $model ($year)');
  }
}

/*
KEY TAKEAWAYS:
1. Classes are templates for creating objects
2. Constructors initialize object instances
3. Private members use underscore prefix
4. Getters and setters control property access
5. Static members belong to the class, not instances
6. Method chaining returns 'this' for fluent APIs
7. Const constructors create compile-time constants
8. Override == and hashCode for custom equality
9. toString() provides string representation
10. Cascade notation (..) allows method chaining

CONSTRUCTOR TYPES:
1. Default constructor: Class(parameters)
2. Named constructor: Class.name(parameters)
3. Factory constructor: factory Class.name()
4. Const constructor: const Class(parameters)
5. Redirecting constructor: Class.name() : this.other()

BEST PRACTICES:
1. Use meaningful class and method names
2. Keep classes focused on single responsibility
3. Make fields private when possible
4. Provide getters/setters for controlled access
5. Override toString() for debugging
6. Use const constructors for immutable objects
7. Implement == and hashCode together
8. Use cascade notation for configuration
9. Prefer composition over inheritance
10. Document public APIs
*/