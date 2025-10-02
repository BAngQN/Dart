/// Lesson 19: Extensions - Extending Existing Classes
///
/// This lesson covers:
/// - Understanding extensions
/// - Extending built-in types
/// - Extension methods
/// - Extension getters and setters
/// - Generic extensions
/// - Extension conflicts and resolution
/// - Private extensions
/// - Extension best practices
/// - Real-world extension examples
library;

void main() {
  print('=== Lesson 19: Extensions ===\n');

  // 1. Basic extensions on built-in types
  print('1. Basic extensions on built-in types:');
  demonstrateBasicExtensions();
  print('---');

  // 2. Extension methods
  print('2. Extension methods:');
  demonstrateExtensionMethods();
  print('---');

  // 3. Extension getters and setters
  print('3. Extension getters and setters:');
  demonstrateGettersAndSetters();
  print('---');

  // 4. Generic extensions
  print('4. Generic extensions:');
  demonstrateGenericExtensions();
  print('---');

  // 5. Extensions on custom classes
  print('5. Extensions on custom classes:');
  demonstrateCustomClassExtensions();
  print('---');

  // 6. Extension conflicts and resolution
  print('6. Extension conflicts and resolution:');
  demonstrateExtensionConflicts();
  print('---');

  // 7. Extension operators
  print('7. Extension operators:');
  demonstrateExtensionOperators();
  print('---');

  // 8. Collections extensions
  print('8. Collections extensions:');
  demonstrateCollectionExtensions();
  print('---');

  // 9. Real-world examples
  print('9. Real-world examples:');
  demonstrateRealWorldExamples();
  print('---');

  // 10. Best practices
  print('10. Best practices:');
  demonstrateBestPractices();
  print('---');
}

// Extension on String
extension StringExtensions on String {
  // Method to capitalize first letter
  String get capitalized {
    if (isEmpty) return this;
    return this[0].toUpperCase() + substring(1);
  }

  // Method to check if string is palindrome
  bool get isPalindrome {
    String cleaned = toLowerCase().replaceAll(RegExp(r'[^a-z0-9]'), '');
    return cleaned == cleaned.split('').reversed.join('');
  }

  // Method to reverse string
  String get reversed => split('').reversed.join('');

  // Method to count words
  int get wordCount => trim().split(RegExp(r'\s+')).length;

  // Method to truncate with ellipsis
  String truncate(int maxLength, {String ellipsis = '...'}) {
    if (length <= maxLength) return this;
    return substring(0, maxLength - ellipsis.length) + ellipsis;
  }

  // Method to repeat string
  String repeat(int times) {
    if (times <= 0) return '';
    return List.filled(times, this).join();
  }
}

// Extension on int
extension IntExtensions on int {
  // Check if number is even
  bool get isEven => this % 2 == 0;

  // Check if number is odd
  bool get isOdd => this % 2 != 0;

  // Get factorial
  int get factorial {
    if (this < 0) {
      throw ArgumentError('Factorial is not defined for negative numbers');
    }
    if (this <= 1) return 1;
    return this * (this - 1).factorial;
  }

  // Check if number is prime
  bool get isPrime {
    if (this < 2) return false;
    for (int i = 2; i * i <= this; i++) {
      if (this % i == 0) return false;
    }
    return true;
  }

  // Convert to ordinal string (1st, 2nd, 3rd, etc.)
  String get ordinal {
    if (this >= 11 && this <= 13) return '${this}th';

    switch (this % 10) {
      case 1:
        return '${this}st';
      case 2:
        return '${this}nd';
      case 3:
        return '${this}rd';
      default:
        return '${this}th';
    }
  }

  // Execute a function n times
  void times(void Function(int index) action) {
    for (int i = 0; i < this; i++) {
      action(i);
    }
  }
}

// 1. Basic extensions demonstration
void demonstrateBasicExtensions() {
  String text = 'hello world';
  print('Original: $text');
  print('Capitalized: ${text.capitalized}');
  print('Reversed: ${text.reversed}');
  print('Word count: ${text.wordCount}');
  print('Truncated: ${text.truncate(8)}');
  print('Repeated: ${'Hi! '.repeat(3)}');

  String palindrome = 'A man a plan a canal Panama';
  print('Is palindrome: ${palindrome.isPalindrome}');

  int number = 5;
  print('Number: $number');
  print('Is even: ${number.isEven}');
  print('Is odd: ${number.isOdd}');
  print('Factorial: ${number.factorial}');
  print('Is prime: ${number.isPrime}');
  print('Ordinal: ${number.ordinal}');

  print('Executing 3 times:');
  3.times((index) => print('  Iteration $index'));
}

// Extension on DateTime
extension DateTimeExtensions on DateTime {
  // Check if date is today
  bool get isToday {
    DateTime now = DateTime.now();
    return year == now.year && month == now.month && day == now.day;
  }

  // Check if date is yesterday
  bool get isYesterday {
    DateTime yesterday = DateTime.now().subtract(Duration(days: 1));
    return year == yesterday.year &&
        month == yesterday.month &&
        day == yesterday.day;
  }

  // Get age from this date
  int get age {
    DateTime now = DateTime.now();
    int age = now.year - year;
    if (now.month < month || (now.month == month && now.day < day)) {
      age--;
    }
    return age;
  }

  // Format as readable string
  String get readableFormat {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return '${months[month - 1]} $day, $year';
  }

  // Start of day
  DateTime get startOfDay => DateTime(year, month, day);

  // End of day
  DateTime get endOfDay => DateTime(year, month, day, 23, 59, 59, 999);
}

// 2. Extension methods demonstration
void demonstrateExtensionMethods() {
  DateTime birthDate = DateTime(1990, 5, 15);
  DateTime today = DateTime.now();

  print('Birth date: ${birthDate.readableFormat}');
  print('Age: ${birthDate.age} years');
  print('Is today: ${today.isToday}');
  print('Start of day: ${today.startOfDay}');
  print('End of day: ${today.endOfDay}');

  // More string methods
  String email = 'user@example.com';
  print('Email capitalized: ${email.capitalized}');

  String longText = 'This is a very long text that needs to be truncated';
  print('Truncated text: ${longText.truncate(20)}');
}

// Extension with getters and setters
extension NumberFormatting on double {
  // Getter for currency format
  String get currency => '\$${toStringAsFixed(2)}';

  // Getter for percentage format
  String get percentage => '${(this * 100).toStringAsFixed(1)}%';

  // Getter for rounded value
  int get rounded => round();

  // Method to clamp between min and max
  double clampTo(double min, double max) => clamp(min, max).toDouble();

  // Method to format with precision
  String formatWith(int decimals) => toStringAsFixed(decimals);
}

// 3. Extension getters and setters demonstration
void demonstrateGettersAndSetters() {
  double price = 29.99;
  double taxRate = 0.08;
  double discount = 0.15;

  print('Price: ${price.currency}');
  print('Tax rate: ${taxRate.percentage}');
  print('Discount: ${discount.percentage}');
  print('Rounded price: ${price.rounded}');

  double score = 87.6789;
  print('Score formatted: ${score.formatWith(2)}');
  print('Score clamped: ${score.clampTo(0, 100)}');
}

// Generic extension
extension ListExtensions<T> on List<T> {
  // Get random element
  T? get randomElement {
    if (isEmpty) return null;
    return this[(DateTime.now().millisecondsSinceEpoch % length).toInt()];
  }

  // Check if list has duplicates
  bool get hasDuplicates => length != toSet().length;

  // Get second element safely
  T? get secondOrNull => length >= 2 ? this[1] : null;

  // Chunk list into smaller lists
  List<List<T>> chunk(int size) {
    List<List<T>> chunks = [];
    for (int i = 0; i < length; i += size) {
      chunks.add(sublist(i, i + size > length ? length : i + size));
    }
    return chunks;
  }

  // Safe get with default
  T getOrDefault(int index, T defaultValue) {
    return index >= 0 && index < length ? this[index] : defaultValue;
  }
}

extension MapExtensions<K, V> on Map<K, V> {
  // Get value with default
  V getOrDefault(K key, V defaultValue) {
    return containsKey(key) ? this[key]! : defaultValue;
  }

  // Invert map (swap keys and values)
  Map<V, K> get inverted {
    return Map.fromEntries(
      entries.map((entry) => MapEntry(entry.value, entry.key)),
    );
  }

  // Filter by predicate
  Map<K, V> where(bool Function(K key, V value) predicate) {
    Map<K, V> result = {};
    forEach((key, value) {
      if (predicate(key, value)) {
        result[key] = value;
      }
    });
    return result;
  }
}

// 4. Generic extensions demonstration
void demonstrateGenericExtensions() {
  List<int> numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

  print('Numbers: $numbers');
  print('Random element: ${numbers.randomElement}');
  print('Has duplicates: ${numbers.hasDuplicates}');
  print('Second element: ${numbers.secondOrNull}');
  print('Element at index 15 (default -1): ${numbers.getOrDefault(15, -1)}');

  List<List<int>> chunks = numbers.chunk(3);
  print('Chunked: $chunks');

  List<String> words = ['apple', 'banana', 'apple', 'cherry'];
  print('Words: $words');
  print('Has duplicates: ${words.hasDuplicates}');

  Map<String, int> scores = {'Alice': 95, 'Bob': 87, 'Charlie': 92};
  print('Scores: $scores');
  print('David score (default 0): ${scores.getOrDefault('David', 0)}');

  Map<int, String> inverted = scores.inverted;
  print('Inverted scores: $inverted');

  Map<String, int> highScores = scores.where((name, score) => score > 90);
  print('High scores: $highScores');
}

// Custom class for extension demonstration
class Person {
  final String name;
  final int age;
  final String email;

  Person(this.name, this.age, this.email);

  @override
  String toString() => 'Person(name: $name, age: $age, email: $email)';
}

// Extension on custom class
extension PersonExtensions on Person {
  // Check if person is adult
  bool get isAdult => age >= 18;

  // Check if person is senior
  bool get isSenior => age >= 65;

  // Get initials
  String get initials {
    List<String> nameParts = name.split(' ');
    return nameParts
        .map((part) => part.isNotEmpty ? part[0].toUpperCase() : '')
        .join('');
  }

  // Get email domain
  String get emailDomain {
    int atIndex = email.indexOf('@');
    return atIndex != -1 ? email.substring(atIndex + 1) : '';
  }

  // Create a copy with modified fields
  Person copyWith({String? name, int? age, String? email}) {
    return Person(name ?? this.name, age ?? this.age, email ?? this.email);
  }

  // Check if email is valid (basic check)
  bool get hasValidEmail {
    return email.contains('@') && email.contains('.');
  }
}

// 5. Extensions on custom classes demonstration
void demonstrateCustomClassExtensions() {
  Person person = Person('John Doe', 25, 'john.doe@gmail.com');

  print('Person: $person');
  print('Is adult: ${person.isAdult}');
  print('Is senior: ${person.isSenior}');
  print('Initials: ${person.initials}');
  print('Email domain: ${person.emailDomain}');
  print('Has valid email: ${person.hasValidEmail}');

  Person modifiedPerson = person.copyWith(age: 30);
  print('Modified person: $modifiedPerson');
}

// Multiple extensions on same type (conflict demonstration)
extension StringExtensions2 on String {
  String get reversed2 => split('').reversed.join('');

  String get alternativeCapitalized {
    if (isEmpty) return this;
    return toUpperCase()[0] + substring(1).toLowerCase();
  }
}

// Extension with namespace
extension AdvancedStringUtils on String {
  String toCamelCase() {
    return split(' ')
        .asMap()
        .entries
        .map(
          (entry) => entry.key == 0
              ? entry.value.toLowerCase()
              : entry.value.capitalized,
        )
        .join('');
  }

  String toSnakeCase() {
    return replaceAllMapped(
      RegExp(r'[A-Z]'),
      (match) => '_${match.group(0)!.toLowerCase()}',
    ).replaceAll(' ', '_').toLowerCase().replaceAll(RegExp(r'^_'), '');
  }
}

// 6. Extension conflicts and resolution
void demonstrateExtensionConflicts() {
  String text = 'hello world';

  // Both extensions have different methods, no conflict
  print('Original reversed: ${text.reversed}');
  print('Alternative reversed: ${text.reversed2}');

  // Using specific extension methods
  print('Camel case: ${text.toCamelCase()}');
  print('Snake case: ${text.toSnakeCase()}');

  // If there were conflicts, you'd need to be explicit:
  // print('Specific extension: ${StringExtensions(text).capitalized}');
}

// Extension operators
extension VectorOperations on List<double> {
  // Addition operator
  List<double> operator +(List<double> other) {
    if (length != other.length) {
      throw ArgumentError('Vectors must have the same length');
    }
    return [for (int i = 0; i < length; i++) this[i] + other[i]];
  }

  // Scalar multiplication
  List<double> operator *(double scalar) {
    return map((element) => element * scalar).toList();
  }

  // Dot product
  double dot(List<double> other) {
    if (length != other.length) {
      throw ArgumentError('Vectors must have the same length');
    }
    double sum = 0;
    for (int i = 0; i < length; i++) {
      sum += this[i] * other[i];
    }
    return sum;
  }

  // Vector magnitude
  double get magnitude {
    double sumOfSquares = fold(0, (sum, element) => sum + element * element);
    return sumOfSquares.squareRoot();
  }
}

extension MathExtensions on double {
  double squareRoot() => this < 0
      ? double.nan
      : this == 0
      ? 0
      : pow(0.5);
  double pow(double exponent) {
    // Simple power implementation for demonstration
    if (exponent == 0) return 1;
    if (exponent == 1) return this;
    if (exponent == 0.5) {
      // Simple square root approximation
      double x = this;
      double result = x;
      for (int i = 0; i < 10; i++) {
        result = (result + x / result) / 2;
      }
      return result;
    }
    return this * pow(exponent - 1);
  }
}

// 7. Extension operators demonstration
void demonstrateExtensionOperators() {
  List<double> vector1 = [1.0, 2.0, 3.0];
  List<double> vector2 = [4.0, 5.0, 6.0];

  print('Vector 1: $vector1');
  print('Vector 2: $vector2');

  List<double> sum = vector1 + vector2;
  print('Sum: $sum');

  List<double> scaled = vector1 * 2.0;
  print('Vector 1 scaled by 2: $scaled');

  double dotProduct = vector1.dot(vector2);
  print('Dot product: $dotProduct');

  double magnitude = vector1.magnitude;
  print('Vector 1 magnitude: $magnitude');
}

// Advanced collection extensions
extension AdvancedListExtensions<T> on List<T> {
  // Group by function
  Map<K, List<T>> groupBy<K>(K Function(T element) keySelector) {
    Map<K, List<T>> groups = {};
    for (T element in this) {
      K key = keySelector(element);
      groups.putIfAbsent(key, () => []).add(element);
    }
    return groups;
  }

  // Find indices where condition is true
  List<int> indicesWhere(bool Function(T element) test) {
    List<int> indices = [];
    for (int i = 0; i < length; i++) {
      if (test(this[i])) {
        indices.add(i);
      }
    }
    return indices;
  }

  // Take while condition is true
  List<T> takeWhile(bool Function(T element) test) {
    List<T> result = [];
    for (T element in this) {
      if (test(element)) {
        result.add(element);
      } else {
        break;
      }
    }
    return result;
  }
}

// 8. Collections extensions demonstration
void demonstrateCollectionExtensions() {
  List<String> words = ['apple', 'banana', 'cherry', 'apricot', 'blueberry'];

  // Group by first letter
  Map<String, List<String>> grouped = words.groupBy((word) => word[0]);
  print('Grouped by first letter: $grouped');

  // Find indices of words starting with 'a'
  List<int> aIndices = words.indicesWhere((word) => word.startsWith('a'));
  print('Indices of words starting with "a": $aIndices');

  List<int> numbers = [1, 3, 5, 2, 8, 9, 4];

  // Take while numbers are odd
  Iterable<int> oddPrefix = numbers.takeWhile((n) => n.isOdd);
  print('Take while odd: ${oddPrefix.toList()}');

  // Group numbers by even/odd
  Map<bool, List<int>> evenOdd = numbers.groupBy((n) => n.isEven);
  print('Grouped by even/odd: $evenOdd');
}

// Real-world validation extensions
extension ValidationExtensions on String {
  bool get isValidEmail {
    return RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(this);
  }

  bool get isValidPhoneNumber {
    return RegExp(r'^\+?[\d\s\-\(\)]{10,}$').hasMatch(this);
  }

  bool get isValidUrl {
    return RegExp(r'^https?:\/\/[^\s/$.?#].[^\s]*$').hasMatch(this);
  }

  bool get isStrongPassword {
    return length >= 8 &&
        RegExp(r'[A-Z]').hasMatch(this) &&
        RegExp(r'[a-z]').hasMatch(this) &&
        RegExp(r'[0-9]').hasMatch(this) &&
        RegExp(r'[!@#$%^&*(),.?":{}|<>]').hasMatch(this);
  }
}

// JSON-like extensions
extension JsonExtensions on Map<String, dynamic> {
  T? getValue<T>(String key) {
    return containsKey(key) ? this[key] as T? : null;
  }

  String getStringOrDefault(String key, String defaultValue) {
    return getValue<String>(key) ?? defaultValue;
  }

  int getIntOrDefault(String key, int defaultValue) {
    return getValue<int>(key) ?? defaultValue;
  }

  bool getBoolOrDefault(String key, bool defaultValue) {
    return getValue<bool>(key) ?? defaultValue;
  }
}

// 9. Real-world examples demonstration
void demonstrateRealWorldExamples() {
  // Validation examples
  String email = 'user@example.com';
  String phone = '+1-555-123-4567';
  String url = 'https://www.example.com';
  String password = 'MyStr0ng!Pass';

  print('Email validation: $email -> ${email.isValidEmail}');
  print('Phone validation: $phone -> ${phone.isValidPhoneNumber}');
  print('URL validation: $url -> ${url.isValidUrl}');
  print('Password strength: $password -> ${password.isStrongPassword}');

  // JSON-like data handling
  Map<String, dynamic> userData = {
    'name': 'Alice Johnson',
    'age': 30,
    'isActive': true,
    'score': 95.5,
  };

  print('User data:');
  print('  Name: ${userData.getStringOrDefault('name', 'Unknown')}');
  print('  Age: ${userData.getIntOrDefault('age', 0)}');
  print('  Active: ${userData.getBoolOrDefault('isActive', false)}');
  print(
    '  Country: ${userData.getStringOrDefault('country', 'Not specified')}',
  );

  // String processing
  String title = 'the quick brown fox jumps over the lazy dog';
  print('Title processing:');
  print('  Original: $title');
  print('  Capitalized: ${title.capitalized}');
  print('  Camel case: ${title.toCamelCase()}');
  print('  Snake case: ${title.toSnakeCase()}');
}

// 10. Best practices demonstration
void demonstrateBestPractices() {
  print('Extension best practices:');
  print('1. Use descriptive names for extensions');
  print('2. Keep extensions focused on a single responsibility');
  print('3. Consider the impact on API discoverability');
  print('4. Use generic extensions for reusable functionality');
  print('5. Be careful with operator overloading');
  print('6. Document extension behavior clearly');
  print('7. Consider performance implications');
  print('8. Use extensions to enhance, not replace good design');
  print('9. Test extensions thoroughly');
  print('10. Consider library organization for extensions');

  // Example of well-designed extension usage
  String sampleText = 'Hello, World!';

  // Good: Clear, useful extension methods
  print('Sample text: $sampleText');
  print('  Capitalized: ${sampleText.capitalized}');
  print('  Word count: ${sampleText.wordCount}');
  print('  Truncated: ${sampleText.truncate(10)}');

  // Good: Generic extension with clear purpose
  List<int> sampleNumbers = [1, 2, 3, 4, 5];
  print('Sample numbers: $sampleNumbers');
  print('  Second element: ${sampleNumbers.secondOrNull}');
  print('  Chunked by 2: ${sampleNumbers.chunk(2)}');
}
