/// Lesson 18: Null Safety - Safe and Robust Dart Code
///
/// This lesson covers:
/// - Understanding null safety
/// - Nullable vs non-nullable types
/// - Null safety operators
/// - Late variables
/// - Required parameters
/// - Null assertion operator
/// - Null-aware operators
/// - Migration strategies
/// - Best practices for null safety
library;

void main() {
  print('=== Lesson 18: Null Safety ===\n');

  // 1. Nullable vs non-nullable types
  print('1. Nullable vs non-nullable types:');
  demonstrateNullableTypes();
  print('---');

  // 2. Null safety operators
  print('2. Null safety operators:');
  demonstrateNullSafetyOperators();
  print('---');

  // 3. Late variables
  print('3. Late variables:');
  demonstrateLateVariables();
  print('---');

  // 4. Required parameters
  print('4. Required parameters:');
  demonstrateRequiredParameters();
  print('---');

  // 5. Null assertion operator
  print('5. Null assertion operator:');
  demonstrateNullAssertionOperator();
  print('---');

  // 6. Null-aware operators
  print('6. Null-aware operators:');
  demonstrateNullAwareOperators();
  print('---');

  // 7. Null safety with collections
  print('7. Null safety with collections:');
  demonstrateNullSafetyWithCollections();
  print('---');

  // 8. Null safety patterns
  print('8. Null safety patterns:');
  demonstrateNullSafetyPatterns();
  print('---');

  // 9. Migration strategies
  print('9. Migration strategies:');
  demonstrateMigrationStrategies();
  print('---');

  // 10. Best practices
  print('10. Best practices:');
  demonstrateBestPractices();
  print('---');
}

// 1. Nullable vs non-nullable types
void demonstrateNullableTypes() {
  // Non-nullable types (default in null-safe Dart)
  String nonNullableString = 'Hello'; // Cannot be null
  int nonNullableInt = 42; // Cannot be null
  List<String> nonNullableList = ['a', 'b', 'c']; // Cannot be null

  print('Non-nullable values:');
  print('  String: $nonNullableString');
  print('  Int: $nonNullableInt');
  print('  List: $nonNullableList');

  // Nullable types (must be explicitly marked with ?)
  String? nullableString; // Can be null
  int? nullableInt; // Can be null
  List<String>? nullableList; // Can be null

  print('Nullable values:');
  print('  String?: $nullableString');
  print('  Int?: $nullableInt');
  print('  List?: $nullableList');

  // Assigning values to nullable types
  nullableString = 'Now I have a value';
  nullableInt = 100;
  nullableList = ['x', 'y', 'z'];

  print('Nullable values after assignment:');
  print('  String?: $nullableString');
  print('  Int?: $nullableInt');
  print('  List?: $nullableList');

  // Type promotion
  // Inside this block, nullableString is promoted to String (non-nullable)
  print('  Length of nullableString: ${nullableString.length}');
}

// 2. Null safety operators
void demonstrateNullSafetyOperators() {
  String? nullableValue;

  // Null-aware access operator (?.)
  print('Using null-aware access operator:');
  print('  nullableValue?.length: ${nullableValue?.length}');

  // Demonstrate both null and non-null cases
  String? anotherNullableValue = 'Hello World';
  print('  anotherNullableValue.length: ${anotherNullableValue.length}');

  // Null coalescing operator (??)
  String? maybeNull;
  String result = maybeNull ?? 'Default value';
  print('Null coalescing operator:');
  print('  Result: $result');

  // Demonstrate with non-null value
  String? maybeNotNull = 'Actual value';
  String result2 = maybeNotNull; // Since we know it's not null
  print('  Result with value: $result2');

  // Null assignment operator (??=)
  String? nullAssignValue;
  nullAssignValue ??= 'Assigned because null';
  print('Null assignment operator:');
  print('  First assignment: $nullAssignValue');
  print('  Second assignment would not change the value');

  // Cascading with null-aware operator (?..)
  List<String>? nullableList = ['a', 'b', 'c'];
  nullableList
    ..add('d')
    ..add('e')
    ..sort();
  print('Null-aware cascade:');
  print('  List after cascade: $nullableList');

  nullableList = null;
  nullableList
    ?..add('will not execute')
    ..clear(); // This won't execute because nullableList is null
  print('  List after null cascade: $nullableList');
}

// 3. Late variables
void demonstrateLateVariables() {
  // Late variable - will be initialized before first use
  late String lateString;

  // Initialize before use
  lateString = 'Initialized just in time';
  print('Late variable: $lateString');

  // Late with initializer
  late String lateWithInitializer = expensiveComputation();
  print('Late with initializer: $lateWithInitializer');

  // Late final variable
  late final String lateFinal = 'Cannot be reassigned';
  print('Late final: $lateFinal');

  // Late in classes
  LateDemoClass demo = LateDemoClass();
  demo.initializeValues();
  print('Late class variable: ${demo.lateValue}');

  // Late nullable
  late String? lateNullable;
  lateNullable = null; // This is allowed
  print('Late nullable: $lateNullable');
}

class LateDemoClass {
  late String lateValue;
  late final String lateFinalValue;

  void initializeValues() {
    lateValue = 'Late value in class';
    lateFinalValue = 'Late final value in class';
  }
}

String expensiveComputation() {
  print('  Performing expensive computation...');
  return 'Computed result';
}

// 4. Required parameters
void demonstrateRequiredParameters() {
  // Function with required named parameters
  print('Creating user with required parameters:');
  User user1 = User(name: 'Alice', email: 'alice@example.com');
  print('  ${user1.name} - ${user1.email}');

  // Constructor with both required and optional parameters
  Product product1 = Product(
    name: 'Laptop',
    price: 999.99,
    description: 'High-performance laptop',
  );
  print('  Product: ${product1.name} - \$${product1.price}');

  Product product2 = Product(name: 'Mouse', price: 25.99);
  print('  Product: ${product2.name} - \$${product2.price}');

  // Method with required parameters
  ApiClient client = ApiClient();
  client.sendRequest(url: 'https://api.example.com/users', method: 'GET');
}

class User {
  final String name;
  final String email;
  final String? phone; // Optional

  User({required this.name, required this.email, this.phone});
}

class Product {
  final String name;
  final double price;
  final String? description;
  final bool isAvailable;

  Product({
    required this.name,
    required this.price,
    this.description,
    this.isAvailable = true,
  });
}

class ApiClient {
  void sendRequest({
    required String url,
    required String method,
    Map<String, String>? headers,
    String? body,
  }) {
    print('  Sending $method request to $url');
    if (headers != null) {
      print('  Headers: $headers');
    }
    if (body != null) {
      print('  Body: $body');
    }
  }
}

// 5. Null assertion operator
void demonstrateNullAssertionOperator() {
  String? maybeString = 'Definitely not null';

  // Using null assertion operator (!)
  String definitelyString = maybeString; // We're sure it's not null
  print('Null assertion result: $definitelyString');
  print('Length: ${definitelyString.length}');

  // Null assertion with method calls
  List<String>? maybeList = ['a', 'b', 'c'];
  int length = maybeList.length; // We're sure the list is not null
  print('List length: $length');

  // Chaining null assertions
  String? nullableText = 'Hello World';
  String upperText = nullableText.toUpperCase();
  print('Upper case: $upperText');

  // Be careful with null assertion - this would throw an error:
  // String? nullValue = null;
  // String error = nullValue!; // This would throw a runtime error

  print(
    'Warning: Null assertion operator should only be used when you are absolutely sure the value is not null',
  );

  // Safe alternative patterns
  String? uncertainValue = getUncertainValue();
  if (uncertainValue != null) {
    String safeValue = uncertainValue; // Type promotion
    print('Safe value: $safeValue');
  }

  // Or using null-aware operators
  String fallbackValue = uncertainValue ?? 'Default';
  print('Fallback value: $fallbackValue');
}

String? getUncertainValue() {
  // Simulate uncertain return value
  return DateTime.now().millisecondsSinceEpoch % 2 == 0 ? 'Even time' : null;
}

// 6. Null-aware operators
void demonstrateNullAwareOperators() {
  // Working with nested nullable objects
  Company? company = Company(
    name: 'Tech Corp',
    address: Address(
      street: '123 Main St',
      city: 'San Francisco',
      country: 'USA',
    ),
  );

  // Null-aware access to nested properties
  String? city = company.address?.city;
  print('Company city: $city');

  String? country = company.address?.country;
  print('Company country: $country');

  // Null company example (separate function to avoid dead code warning)
  _demonstrateNullCompany();

  // Non-null company example
  Company? validCompany = Company(
    name: 'TechCorp',
    address: Address(
      street: '123 Main St',
      city: 'San Francisco',
      country: 'USA',
    ),
  );
  String? validCity = validCompany.address?.city;
  print('Valid company city: $validCity');

  // Null-aware method calls
  int? length = company.name.length;
  print('Company name length: $length');

  // Null-aware with collections
  List<String>? nullableEmployees = company.employees;
  int? employeeCount = nullableEmployees?.length;
  print('Employee count: $employeeCount');

  // Adding to nullable list
  nullableEmployees?.add('New Employee');
  print('Employees after adding: $nullableEmployees');

  // Complex null-aware expressions
  String result = company.address?.city.toUpperCase() ?? 'UNKNOWN CITY';
  print('Processed city: $result');

  // Null-aware with function calls
  String? processedName = company.name.split(' ').first;
  print('Processed name: $processedName');
}

class Company {
  final String name;
  final Address? address;
  final List<String>? employees;

  Company({required this.name, this.address, this.employees});
}

class Address {
  final String street;
  final String city;
  final String country;

  Address({required this.street, required this.city, required this.country});
}

// 7. Null safety with collections
void demonstrateNullSafetyWithCollections() {
  // Non-nullable list with nullable elements
  List<String?> mixedList = ['Hello', null, 'World', null];
  print('Mixed list: $mixedList');

  // Processing nullable elements
  for (String? item in mixedList) {
    if (item != null) {
      print('  Processing: ${item.toUpperCase()}');
    } else {
      print('  Skipping null item');
    }
  }

  // Filtering out nulls
  List<String> nonNullItems = mixedList.whereType<String>().toList();
  print('Non-null items: $nonNullItems');

  // Alternative filtering
  List<String> filteredItems = mixedList
      .where((item) => item != null)
      .cast<String>()
      .toList();
  print('Filtered items: $filteredItems');

  // Nullable list
  // Nullable list examples (separate function to avoid dead code warning)
  _demonstrateNullableList();

  // Example with actual list
  List<String> actualList = ['item1', 'item2'];
  print('Actual list length: ${actualList.length}');
  actualList.forEach((item) {
    print('  Item: $item');
  });

  // Map with nullable values
  Map<String, String?> userData = {
    'name': 'John Doe',
    'email': 'john@example.com',
    'phone': null,
    'address': '123 Main St',
  };

  print('User data:');
  userData.forEach((key, value) {
    print('  $key: ${value ?? 'Not provided'}');
  });

  // Safe map access
  String? phone = userData['phone'];
  String displayPhone = phone ?? 'No phone number';
  print('Display phone: $displayPhone');
}

// 8. Null safety patterns
void demonstrateNullSafetyPatterns() {
  // Pattern 1: Null Object Pattern
  PaymentService paymentService = PaymentService();
  PaymentProcessor processor =
      paymentService.getProcessor('credit_card') ?? NullPaymentProcessor();
  processor.processPayment(100.0);

  PaymentProcessor unknownProcessor =
      paymentService.getProcessor('bitcoin') ?? NullPaymentProcessor();
  unknownProcessor.processPayment(50.0);

  // Pattern 2: Early return pattern
  String? userInput = getUserInput();
  String result = processUserInput(userInput);
  print('Processing result: $result');

  // Pattern 3: Factory with nullable return
  DatabaseConnection? connection = DatabaseConnection.create('invalid_url');
  if (connection != null) {
    connection.query('SELECT * FROM users');
    connection.close();
  } else {
    print('Failed to create database connection');
  }

  // Pattern 4: Builder pattern with null safety
  ApiRequestBuilder builder = ApiRequestBuilder()
    ..setUrl('https://api.example.com')
    ..setMethod('POST')
    ..addHeader('Content-Type', 'application/json');

  ApiRequest? request = builder.build();
  request?.execute();
}

abstract class PaymentProcessor {
  void processPayment(double amount);
}

class CreditCardProcessor implements PaymentProcessor {
  @override
  void processPayment(double amount) {
    print('  Processing credit card payment of \$${amount.toStringAsFixed(2)}');
  }
}

class NullPaymentProcessor implements PaymentProcessor {
  @override
  void processPayment(double amount) {
    print(
      '  Payment processing not available for \$${amount.toStringAsFixed(2)}',
    );
  }
}

class PaymentService {
  PaymentProcessor? getProcessor(String type) {
    switch (type) {
      case 'credit_card':
        return CreditCardProcessor();
      default:
        return null;
    }
  }
}

String? getUserInput() {
  // Simulate user input
  return DateTime.now().millisecondsSinceEpoch % 3 == 0 ? null : 'User input';
}

String processUserInput(String? input) {
  if (input == null) {
    return 'No input provided';
  }

  if (input.isEmpty) {
    return 'Empty input provided';
  }

  return 'Processed: ${input.toUpperCase()}';
}

class DatabaseConnection {
  final String url;

  DatabaseConnection._(this.url);

  static DatabaseConnection? create(String url) {
    if (url.startsWith('https://') || url.startsWith('postgresql://')) {
      return DatabaseConnection._(url);
    }
    return null;
  }

  void query(String sql) {
    print('  Executing query: $sql');
  }

  void close() {
    print('  Database connection closed');
  }
}

class ApiRequest {
  final String url;
  final String method;
  final Map<String, String> headers;

  ApiRequest({required this.url, required this.method, required this.headers});

  void execute() {
    print('  Executing $method request to $url');
    print('  Headers: $headers');
  }
}

class ApiRequestBuilder {
  String? _url;
  String? _method;
  final Map<String, String> _headers = {};

  ApiRequestBuilder setUrl(String url) {
    _url = url;
    return this;
  }

  ApiRequestBuilder setMethod(String method) {
    _method = method;
    return this;
  }

  ApiRequestBuilder addHeader(String key, String value) {
    _headers[key] = value;
    return this;
  }

  ApiRequest? build() {
    if (_url == null || _method == null) {
      return null;
    }

    return ApiRequest(
      url: _url!,
      method: _method!,
      headers: Map.from(_headers),
    );
  }
}

// 9. Migration strategies
void demonstrateMigrationStrategies() {
  print('Null safety migration strategies:');
  print('1. Start with analysis - identify nullable vs non-nullable');
  print('2. Add required annotations where appropriate');
  print('3. Use late for variables that are initialized later');
  print('4. Convert nullable types gradually');
  print('5. Add null checks where necessary');
  print('6. Use null-aware operators to simplify code');
  print('7. Test thoroughly after migration');

  // Example of migrated code
  LegacyClass legacy = LegacyClass();
  legacy.processData('sample data');
  legacy.processData(null);
}

class LegacyClass {
  String? _cachedData;

  void processData(String? data) {
    if (data == null) {
      print('  No data to process');
      return;
    }

    _cachedData = data.toUpperCase();
    print('  Processed data: $_cachedData');
  }

  String getCachedData() {
    return _cachedData ?? 'No cached data';
  }
}

// 10. Best practices
void demonstrateBestPractices() {
  print('Null safety best practices:');
  print('1. Prefer non-nullable types by default');
  print('2. Use nullable types only when null is a valid value');
  print('3. Use required for mandatory parameters');
  print('4. Avoid null assertion operator (!) unless absolutely sure');
  print('5. Use null-aware operators (?., ??, ??=) for clean code');
  print('6. Initialize late variables before first use');
  print('7. Use type promotion with null checks');
  print('8. Consider the Null Object pattern for better design');
  print('9. Handle nullable collections appropriately');
  print('10. Write defensive code with proper null checks');

  // Example of good null safety practices
  demonstrateGoodPractices();
}

void demonstrateGoodPractices() {
  // Good practice: Clear null checks
  String? userInput = getValidatedInput();

  if (userInput != null) {
    // Type promotion - userInput is now String (non-nullable)
    processValidInput(userInput);
  } else {
    handleMissingInput();
  }

  // Good practice: Null-aware operators
  String displayText = userInput ?? 'Default text';
  int displayLength = userInput?.length ?? 0;

  print('  Display text: $displayText');
  print('  Display length: $displayLength');

  // Good practice: Safe collection handling
  List<String>? optionalItems = getOptionalItems();
  int itemCount = optionalItems?.length ?? 0;
  print('  Item count: $itemCount');

  // Good practice: Defensive programming
  String result = safeStringOperation(userInput);
  print('  Safe operation result: $result');
}

String? getValidatedInput() {
  // Simulate input validation
  return DateTime.now().millisecondsSinceEpoch % 2 == 0 ? 'Valid input' : null;
}

void processValidInput(String input) {
  print('  Processing valid input: $input');
}

void handleMissingInput() {
  print('  Handling missing input with default behavior');
}

List<String>? getOptionalItems() {
  // Simulate optional data
  return DateTime.now().millisecondsSinceEpoch % 3 == 0
      ? ['item1', 'item2']
      : null;
}

String safeStringOperation(String? input) {
  // Defensive programming with null safety
  if (input == null || input.isEmpty) {
    return 'No valid input provided';
  }

  try {
    return input.trim().toUpperCase();
  } catch (e) {
    return 'Error processing input: $e';
  }
}

// Helper functions to demonstrate null safety patterns
void _demonstrateNullCompany() {
  print('Null company demonstration:');
  print('  When a company is null, accessing nested properties returns null');
  print('  nullCompany?.address?.city returns null safely');
}

void _demonstrateNullableList() {
  print('Nullable list demonstration:');
  print('  When a list is null:');
  print('    - nullableList?.length returns null');
  print('    - nullableList?.forEach() does nothing');
  print('  This prevents null pointer exceptions');
}
