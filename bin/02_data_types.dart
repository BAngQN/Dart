// Lesson 02: Data Types and Type System
// This lesson covers all Dart data types and type system fundamentals

// Utility class for safe casting
class TypeUtils {
  static T? safeCast<T>(dynamic value) {
    return value is T ? value : null;
  }

  static int convertToInt(String value) => value.convertToInt();
}

/*
 * 'this' refers to the instance of the class on which the method is called.
 * In this case, 'this' is of type T, which is the type parameter of the extension.
 * The method is generic and can be used with any type T. 
 */
extension SafeCasting<T> on T {
  /* we must use `this as R' because Dart compiler does not promote `this` to type R so we need to cast it explicitly. */
  R? safeCast<R>() => this is R ? this as R : null;

  int convertToInt() => this is int ? this as int : 0;
}

void main() {
  print('=== Lesson 02: Data Types and Type System ===\n');

  // 1. NUMBERS
  print('1. Numbers:');

  // Integers
  int wholeNumber = 42;
  int hexNumber = 0xFF; // 255 in decimal
  int bigNumber = 9223372036854775807; // Max int value

  print('Integer: $wholeNumber');
  print('Hex number: $hexNumber');
  print('Big number: $bigNumber');

  // Doubles (floating-point)
  double pi = 3.14159;
  double exponential = 1.5e3; // 1500.0
  double infinity = double.infinity;
  double notANumber = double.nan;

  print('Pi: $pi');
  print('Exponential: $exponential');
  print('Infinity: $infinity');
  print('NaN: $notANumber');

  // num (supertype of int and double)
  num someNumber = 10;
  someNumber = 10.5; // Can be reassigned to double
  print('Num variable: $someNumber');

  // 2. STRINGS
  print('\n2. Strings:');

  String greeting = 'Hello, World!';
  String unicode = 'Dart supports 🎯 Unicode characters';
  String escaped = 'Line 1\nLine 2\tTabbed';

  print('Greeting: $greeting');
  print('Unicode: $unicode');
  print('Escaped: $escaped');

  // String operations
  print('Length: ${greeting.length}');
  print('Uppercase: ${greeting.toUpperCase()}');
  print('Contains "World": ${greeting.contains('World')}');
  print('Substring: ${greeting.substring(0, 5)}');

  // 3. BOOLEANS
  print('\n3. Booleans:');

  bool isTrue = true;
  bool isFalse = false;
  bool fromComparison = 5 > 3;
  bool fromMethod = 'hello'.startsWith('h');

  print('Is true: $isTrue');
  print('Is false: $isFalse');
  print('From comparison: $fromComparison');
  print('From method: $fromMethod');

  // 4. LISTS (Arrays)
  print('\n4. Lists:');

  List<int> numbers = [1, 2, 3, 4, 5];
  List<String> fruits = ['apple', 'banana', 'orange'];
  var mixedList = [1, 'hello', true, 3.14]; // List<Object>

  print('Numbers: $numbers');
  print('Fruits: $fruits');
  print('Mixed: $mixedList');

  // List operations
  numbers.add(6);
  fruits.insert(1, 'grape');
  print('After modifications:');
  print('Numbers: $numbers');
  print('Fruits: $fruits');

  // 5. SETS
  print('\n5. Sets:');

  Set<String> colors = {'red', 'green', 'blue'};
  var uniqueNumbers = <int>{1, 2, 3, 4, 5}; // Demonstrating set uniqueness
  var duplicateList = [1, 2, 3, 3, 4, 4]; // Original with duplicates
  print('Unique numbers: $uniqueNumbers');
  print('Original list with duplicates: $duplicateList');
  print('Converted to set: ${duplicateList.toSet()}');

  print('Colors: $colors');
  print('Unique numbers: $uniqueNumbers');

  colors.add('yellow');
  colors.remove('red');
  print('Modified colors: $colors');
  print('Contains blue: ${colors.contains('blue')}');

  // 6. MAPS (Key-Value pairs)
  print('\n6. Maps:');

  Map<String, int> ages = {'Alice': 25, 'Bob': 30, 'Charlie': 35};

  var capitals = <String, String>{
    'USA': 'Washington D.C.',
    'France': 'Paris',
    'Japan': 'Tokyo',
  };

  print('Ages: $ages');
  print('Capitals: $capitals');

  // Map operations
  ages['David'] = 28;
  capitals.remove('France');
  print('Alice age: ${ages['Alice']}');
  print('Keys: ${ages.keys}');
  print('Values: ${ages.values}');

  // 7. RUNES (Unicode characters)
  print('\n7. Runes:');

  Runes smiley = Runes('\u{1F60A}'); // 😊
  String emoji = String.fromCharCodes(smiley);
  print('Emoji: $emoji');

  var clapping = '\u{1F44F}';
  print('Clapping: $clapping');

  // 8. SYMBOLS
  print('\n8. Symbols:');

  Symbol sym1 = #symbol;
  Symbol sym2 = Symbol('mySymbol');

  print('Symbol 1: $sym1');
  print('Symbol 2: $sym2');
  print('Are equal: ${sym1 == #symbol}');

  // 9. TYPE CHECKING AND CASTING
  print('\n9. Type Checking and Casting:');

  var value = 'Hello';

  // Type checking
  print('Value: $value');
  // Type checking examples
  dynamic testValue = value;
  print('Is String: ${testValue is String}');
  print('Is int: ${testValue is int}');

  // Type casting
  dynamic dynamicValue = 42;
  int castedInt = dynamicValue as int;
  print('Casted value: $castedInt');

  // Safe casting with type checking first
  dynamic stringValue = 'Hello World';
  if (stringValue is String) {
    String? nullableString = stringValue as String?;
    print('Safe cast result: $nullableString');
  }

  // Demonstrating failed cast (commented to avoid runtime error)
  // String? failedCast = dynamicValue as String?; // Would throw: type 'int' is not a subtype of type 'String?'

  // Better approach: use type checking before casting
  String? saferCast = dynamicValue is String ? dynamicValue as String : null;
  print('Safer cast result: $saferCast');

  // SAFE CASTING PATTERNS IN DART
  print('\n--- Safe Casting Patterns ---');

  // Pattern 1: Type check before cast (most common)
  dynamic unknownValue = 42;
  if (unknownValue is String) {
    String stringResult = unknownValue; // No cast needed, type promotion
    print('Pattern 1 - String: $stringResult');
  } else {
    print('Pattern 1 - Not a string, value is: $unknownValue');
  }

  // Pattern 2: Conditional expression safe cast
  String? safeCastResult = unknownValue is String ? unknownValue : null;
  print('Pattern 2 - Safe cast result: $safeCastResult');

  // Pattern 3: Try-catch for casting (not recommended but possible)
  String? tryCastResult;
  try {
    tryCastResult = unknownValue as String;
  } catch (e) {
    print('Pattern 3 - Cast failed: ${e.runtimeType}');
    tryCastResult = null;
  }
  print('Pattern 3 - Try-catch result: $tryCastResult');

  // Pattern 4: Extension method for safe casting (custom helper)
  print(
    'Pattern 4 - Custom safe cast: ${TypeUtils.safeCast<String>(unknownValue)}',
  );

  // Pattern 5: Working with nullable types
  String? nullableValue; // This is null
  String nonNullable = nullableValue ?? 'default'; // Null coalescing
  print('Pattern 5 - Null coalescing: $nonNullable');

  // Pattern 6: Safe casting with collections
  List<dynamic> mixedTypes = [1, 'hello', 3.14, true];
  List<String> onlyStrings = mixedTypes.whereType<String>().toList();
  print('Pattern 6 - Filter by type: $onlyStrings');

  // 10. TYPE HIERARCHY
  print('\n10. Type Hierarchy:');

  Object obj = 'Everything is an Object';
  print('Object: $obj');
  print('Runtime type: ${obj.runtimeType}');

  // null type
  Null nullValue;
  print('Null value: $nullValue');

  // 11. CONSTANTS AND LITERALS
  print('\n11. Constants and Literals:');

  // Compile-time constants
  const List<int> constList = [1, 2, 3];
  const Map<String, String> constMap = {'key': 'value'};
  const Set<String> constSet = {'a', 'b', 'c'};

  print('Const list: $constList');
  print('Const map: $constMap');
  print('Const set: $constSet');

  print('\n=== End of Lesson 02 ===');
}

/*
KEY TAKEAWAYS:
1. Dart has rich type system: int, double, String, bool
2. Collections: List, Set, Map with generic type support
3. Everything in Dart is an Object
4. Runes represent Unicode characters
5. Symbols are compile-time constants for identifiers
6. Use 'is' for type checking, 'as' for type casting
7. const creates compile-time constants for collections
  7.1: const collections are immutable
  7.2: Attempting to modify a const collection throws a runtime error
  7.3: Use const for performance and safety when collections should not change
8. null is a type in Dart's type system
9. There are 2 types dispatch in Dart: static and dynamic
  9.1: Static dispatch is determined at compile-time based on the declared type
  9.2: Dynamic dispatch is determined at runtime based on the actual object type ()

SAFE CASTING PATTERNS:
1. Type check first: if (value is String) { ... }
2. Conditional cast: value is String ? value : null
3. Try-catch: try { value as String } catch { ... }
4. Static utility method: TypeUtils.safeCast<String>(value)
5. Null coalescing: nullableValue ?? defaultValue
6. Filter by type: list.whereType<String>()

TYPE HIERARCHY:
Object
├── Null
├── num
│   ├── int
│   └── double
├── String
├── bool
├── Iterable
│   ├── List
│   └── Set
├── Map
├── Runes
└── Symbol

BEST PRACTICES:
- Use specific types (List<String>) instead of raw types
- Prefer const for immutable collections
- Use type checking before casting to avoid runtime errors
- Be explicit about nullable types
- Use meaningful generic type parameters
- Prefer 'is' checks over try-catch for type safety
*/
