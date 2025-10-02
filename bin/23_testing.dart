/// Lesson 23: Testing - Writing Robust and Reliable Dart Code
///
/// This lesson covers:
/// - Understanding testing importance
/// - Unit testing with test package
/// - Test organization and structure
/// - Assertions and matchers
/// - Testing async code
/// - Mocking and test doubles
/// - Integration testing
/// - Test-driven development (TDD)
/// - Testing best practices
/// - Test coverage and quality
library;

void main() {
  print('=== Lesson 23: Testing ===\n');

  // 1. Testing fundamentals
  print('1. Testing fundamentals:');
  demonstrateTestingFundamentals();
  print('---');

  // 2. Basic unit tests
  print('2. Basic unit tests:');
  demonstrateBasicUnitTests();
  print('---');

  // 3. Test organization
  print('3. Test organization:');
  demonstrateTestOrganization();
  print('---');

  // 4. Assertions and matchers
  print('4. Assertions and matchers:');
  demonstrateAssertionsAndMatchers();
  print('---');

  // 5. Testing async code
  print('5. Testing async code:');
  demonstrateAsyncTesting();
  print('---');

  // 6. Mocking and test doubles
  print('6. Mocking and test doubles:');
  demonstrateMocking();
  print('---');

  // 7. Parameterized tests
  print('7. Parameterized tests:');
  demonstrateParameterizedTests();
  print('---');

  // 8. Test setup and teardown
  print('8. Test setup and teardown:');
  demonstrateSetupTeardown();
  print('---');

  // 9. Integration testing concepts
  print('9. Integration testing concepts:');
  demonstrateIntegrationTesting();
  print('---');

  // 10. Testing best practices
  print('10. Testing best practices:');
  demonstrateTestingBestPractices();
  print('---');
}

// 1. Testing fundamentals
void demonstrateTestingFundamentals() {
  print('Why testing is important:');
  print('- Ensures code correctness');
  print('- Prevents regressions');
  print('- Documents expected behavior');
  print('- Improves code design');
  print('- Increases confidence in refactoring');
  print('- Reduces debugging time');

  print('\nTypes of tests:');
  print('- Unit tests: Test individual functions/classes');
  print('- Integration tests: Test component interactions');
  print('- Widget tests: Test UI components (Flutter)');
  print('- End-to-end tests: Test complete user workflows');

  print('\nTest structure (AAA pattern):');
  print('- Arrange: Set up test data and conditions');
  print('- Act: Execute the code being tested');
  print('- Assert: Verify the expected outcome');
}

// Example classes to test
class Calculator {
  int add(int a, int b) => a + b;
  int subtract(int a, int b) => a - b;
  int multiply(int a, int b) => a * b;

  double divide(int a, int b) {
    if (b == 0) throw ArgumentError('Cannot divide by zero');
    return a / b;
  }

  bool isEven(int number) => number % 2 == 0;

  List<int> getFactors(int number) {
    if (number <= 0) return [];

    List<int> factors = [];
    for (int i = 1; i <= number; i++) {
      if (number % i == 0) {
        factors.add(i);
      }
    }
    return factors;
  }
}

class BankAccount {
  double _balance;
  final String accountNumber;
  bool _isActive;

  BankAccount(this.accountNumber, {double initialBalance = 0.0})
    : _balance = initialBalance,
      _isActive = true;

  double get balance => _balance;
  bool get isActive => _isActive;

  void deposit(double amount) {
    if (!_isActive) throw StateError('Account is inactive');
    if (amount <= 0) throw ArgumentError('Amount must be positive');
    _balance += amount;
  }

  void withdraw(double amount) {
    if (!_isActive) throw StateError('Account is inactive');
    if (amount <= 0) throw ArgumentError('Amount must be positive');
    if (amount > _balance) throw StateError('Insufficient funds');
    _balance -= amount;
  }

  void close() {
    _isActive = false;
  }
}

// 2. Basic unit tests (simulated test structure)
void demonstrateBasicUnitTests() {
  print('Basic unit test structure:');

  // Simulate test() function calls
  print('\ntest("Calculator addition works correctly", () {');
  _simulateTest(() {
    // Arrange
    Calculator calc = Calculator();

    // Act
    int result = calc.add(2, 3);

    // Assert
    _expect(result, 5, 'Addition result should be 5');
  });
  print('});');

  print('\ntest("Calculator division by zero throws error", () {');
  _simulateTest(() {
    Calculator calc = Calculator();

    try {
      calc.divide(10, 0);
      _fail('Expected ArgumentError was not thrown');
    } catch (e) {
      _expect(e.runtimeType, ArgumentError, 'Should throw ArgumentError');
    }
  });
  print('});');

  print('\ntest("Calculator even number detection", () {');
  _simulateTest(() {
    Calculator calc = Calculator();

    _expect(calc.isEven(4), true, '4 should be even');
    _expect(calc.isEven(7), false, '7 should be odd');
    _expect(calc.isEven(0), true, '0 should be even');
  });
  print('});');
}

// 3. Test organization
void demonstrateTestOrganization() {
  print('Test organization patterns:');

  print('\ngroup("Calculator tests", () {');
  print('  group("Basic arithmetic", () {');

  print('    test("addition", () { ... });');
  print('    test("subtraction", () { ... });');
  print('    test("multiplication", () { ... });');

  print('  });');

  print('  group("Division", () {');

  print('    test("normal division", () { ... });');
  print('    test("division by zero throws error", () { ... });');

  print('  });');

  print('  group("Utility functions", () {');

  print('    test("even number detection", () { ... });');
  print('    test("factor calculation", () { ... });');

  print('  });');
  print('});');

  // Simulate organized tests
  print('\nRunning organized tests:');

  _simulateGroup('Calculator tests', () {
    _simulateGroup('Basic arithmetic', () {
      _simulateTest(() {
        Calculator calc = Calculator();
        _expect(calc.add(5, 3), 8, 'Addition test');
        _expect(calc.subtract(10, 4), 6, 'Subtraction test');
        _expect(calc.multiply(3, 7), 21, 'Multiplication test');
      });
    });

    _simulateGroup('Utility functions', () {
      _simulateTest(() {
        Calculator calc = Calculator();
        List<int> factors = calc.getFactors(12);
        _expect(factors, [1, 2, 3, 4, 6, 12], 'Factors of 12');
      });
    });
  });
}

// 4. Assertions and matchers
void demonstrateAssertionsAndMatchers() {
  print('Common assertions and matchers:');

  Calculator calc = Calculator();
  BankAccount account = BankAccount('12345', initialBalance: 1000.0);

  print('\nEquality matchers:');
  _expect(calc.add(2, 3), 5, 'equals matcher');
  _expect(calc.isEven(4), true, 'boolean matcher');

  print('\nCollection matchers:');
  List<int> factors = calc.getFactors(6);
  _expectListEquals(factors, [1, 2, 3, 6], 'list equality');
  _expectContains(factors, 3, 'contains matcher');
  _expectLength(factors, 4, 'length matcher');

  print('\nNumeric matchers:');
  _expectGreaterThan(account.balance, 500, 'greater than');
  _expectLessThanOrEqual(calc.multiply(3, 4), 12, 'less than or equal');
  _expectCloseTo(calc.divide(1, 3), 0.333, 0.001, 'close to (for doubles)');

  print('\nString matchers:');
  String accountNum = account.accountNumber;
  _expectStartsWith(accountNum, '123', 'starts with');
  _expectContainsString(accountNum, '234', 'contains substring');
  _expectMatches(accountNum, RegExp(r'^\d+$'), 'matches regex');

  print('\nType matchers:');
  _expectType(calc.add(1, 2), int, 'is type int');
  _expectType(calc.divide(4, 2), double, 'is type double');

  print('\nException matchers:');
  _expectThrows<ArgumentError>(() => calc.divide(1, 0), 'throws ArgumentError');
  _expectThrows<StateError>(() => account.withdraw(2000), 'throws StateError');
}

// 5. Testing async code
void demonstrateAsyncTesting() {
  print('Testing async code patterns:');

  print('\nAsync test example:');
  print('test("async operation completes", () async {');
  _simulateAsyncTest(() async {
    // Arrange
    ApiService service = ApiService();

    // Act
    String result = await service.fetchData();

    // Assert
    _expect(result, 'API Data', 'Async result should match');
  });
  print('});');

  print('\nTesting futures:');
  print('test("future completes with expected value", () {');
  _simulateTest(() {
    ApiService service = ApiService();

    // Using expectAsync or similar pattern
    service.fetchData().then((result) {
      _expect(result, 'API Data', 'Future result');
    });
  });
  print('});');

  print('\nTesting streams:');
  print('test("stream emits expected values", () async {');
  _simulateAsyncTest(() async {
    DataStream stream = DataStream();

    List<int> values = [];
    await for (int value in stream.generateNumbers().take(3)) {
      values.add(value);
    }

    _expect(values, [1, 2, 3], 'Stream values');
  });
  print('});');

  print('\nTesting timeouts:');
  print('test("operation completes within timeout", () async {');
  _simulateAsyncTest(() async {
    ApiService service = ApiService();

    try {
      String result = await service.fetchData().timeout(Duration(seconds: 1));
      _expect(result, 'API Data', 'Operation completed within timeout');
    } catch (e) {
      _fail('Operation timed out: $e');
    }
  });
  print('});');
}

// Test helper classes
class ApiService {
  Future<String> fetchData() async {
    await Future.delayed(Duration(milliseconds: 100));
    return 'API Data';
  }

  Future<List<String>> fetchMultipleItems() async {
    await Future.delayed(Duration(milliseconds: 200));
    return ['Item 1', 'Item 2', 'Item 3'];
  }

  Stream<String> fetchStream() async* {
    for (int i = 1; i <= 5; i++) {
      await Future.delayed(Duration(milliseconds: 50));
      yield 'Stream item $i';
    }
  }
}

class DataStream {
  Stream<int> generateNumbers() async* {
    for (int i = 1; i <= 10; i++) {
      await Future.delayed(Duration(milliseconds: 10));
      yield i;
    }
  }
}

// 6. Mocking and test doubles
void demonstrateMocking() {
  print('Mocking and test doubles:');

  print('\nTypes of test doubles:');
  print('- Dummy: Objects with no implementation');
  print('- Fake: Working implementation, but simplified');
  print('- Stub: Provides predetermined responses');
  print('- Mock: Verifies interactions and behavior');
  print('- Spy: Records information about interactions');

  print('\nManual mock example:');
  _simulateTest(() {
    // Arrange
    MockApiService mockService = MockApiService();
    UserRepository repo = UserRepository(mockService);

    // Act
    User user = repo.getUser('123');

    // Assert
    _expect(user.name, 'Test User', 'User name from mock');
    _expect(mockService.wasGetUserCalled, true, 'Mock method was called');
  });

  print('\nStub example:');
  _simulateTest(() {
    // Arrange
    StubEmailService emailStub = StubEmailService();
    NotificationService notifications = NotificationService(emailStub);

    // Act
    bool result = notifications.sendWelcomeEmail('test@example.com');

    // Assert
    _expect(result, true, 'Email sending should succeed');
    _expect(emailStub.sentEmails.length, 1, 'One email should be sent');
  });

  print('\nFake implementation:');
  _simulateTest(() {
    // Arrange
    FakeDatabase fakeDb = FakeDatabase();
    DataService service = DataService(fakeDb);

    // Act
    service.saveUser(User('John', 'john@example.com'));
    User? retrieved = service.getUser('John');

    // Assert
    _expect(retrieved?.name, 'John', 'User should be retrieved from fake DB');
  });
}

// Example classes for mocking
class User {
  final String name;
  final String email;

  User(this.name, this.email);
}

abstract class IApiService {
  User getUser(String id);
  bool saveUser(User user);
}

class UserRepository {
  final IApiService _apiService;

  UserRepository(this._apiService);

  User getUser(String id) {
    return _apiService.getUser(id);
  }
}

// Manual mock implementation
class MockApiService implements IApiService {
  bool wasGetUserCalled = false;
  bool wasSaveUserCalled = false;

  @override
  User getUser(String id) {
    wasGetUserCalled = true;
    return User('Test User', 'test@example.com');
  }

  @override
  bool saveUser(User user) {
    wasSaveUserCalled = true;
    return true;
  }
}

abstract class IEmailService {
  bool sendEmail(String to, String subject, String body);
}

class NotificationService {
  final IEmailService _emailService;

  NotificationService(this._emailService);

  bool sendWelcomeEmail(String email) {
    return _emailService.sendEmail(
      email,
      'Welcome!',
      'Welcome to our service!',
    );
  }
}

class StubEmailService implements IEmailService {
  final List<Map<String, String>> sentEmails = [];

  @override
  bool sendEmail(String to, String subject, String body) {
    sentEmails.add({'to': to, 'subject': subject, 'body': body});
    return true;
  }
}

abstract class IDatabase {
  void saveUser(User user);
  User? getUser(String name);
}

class DataService {
  final IDatabase _database;

  DataService(this._database);

  void saveUser(User user) {
    _database.saveUser(user);
  }

  User? getUser(String name) {
    return _database.getUser(name);
  }
}

class FakeDatabase implements IDatabase {
  final Map<String, User> _users = {};

  @override
  void saveUser(User user) {
    _users[user.name] = user;
  }

  @override
  User? getUser(String name) {
    return _users[name];
  }
}

// 7. Parameterized tests
void demonstrateParameterizedTests() {
  print('Parameterized tests (data-driven testing):');

  print('\nTesting multiple input combinations:');

  List<Map<String, dynamic>> additionTestCases = [
    {'a': 1, 'b': 2, 'expected': 3},
    {'a': -1, 'b': 1, 'expected': 0},
    {'a': 0, 'b': 0, 'expected': 0},
    {'a': 100, 'b': 200, 'expected': 300},
    {'a': -5, 'b': -3, 'expected': -8},
  ];

  for (Map<String, dynamic> testCase in additionTestCases) {
    print(
      'test("add ${testCase["a"]} + ${testCase["b"]} = ${testCase["expected"]}", () {',
    );
    _simulateTest(() {
      Calculator calc = Calculator();
      int result = calc.add(testCase['a'], testCase['b']);
      _expect(result, testCase['expected'], 'Addition test case');
    });
    print('});');
  }

  print('\nEdge case testing:');

  List<Map<String, dynamic>> evenTestCases = [
    {'number': 0, 'expected': true},
    {'number': 1, 'expected': false},
    {'number': 2, 'expected': true},
    {'number': -2, 'expected': true},
    {'number': -1, 'expected': false},
    {'number': 1000000, 'expected': true},
  ];

  for (Map<String, dynamic> testCase in evenTestCases) {
    _simulateTest(() {
      Calculator calc = Calculator();
      bool result = calc.isEven(testCase['number']);
      _expect(
        result,
        testCase['expected'],
        'Even test for ${testCase["number"]}',
      );
    });
  }
}

// 8. Test setup and teardown
void demonstrateSetupTeardown() {
  print('Test setup and teardown patterns:');

  print('\nsetUp() and tearDown() example:');
  print('group("BankAccount tests", () {');
  print('  late BankAccount account;');
  print('');
  print('  setUp(() {');
  print('    account = BankAccount("12345", initialBalance: 1000.0);');
  print('  });');
  print('');
  print('  tearDown(() {');
  print('    account.close();');
  print('  });');
  print('');
  print('  test("deposit increases balance", () { ... });');
  print('  test("withdraw decreases balance", () { ... });');
  print('});');

  // Simulate setUp/tearDown
  print('\nSimulating setup/teardown pattern:');

  _simulateGroup('BankAccount tests with setup', () {
    BankAccount? account;

    // Simulate setUp
    void setUp() {
      account = BankAccount('12345', initialBalance: 1000.0);
      print('  setUp: Created account with balance ${account!.balance}');
    }

    // Simulate tearDown
    void tearDown() {
      if (account != null) {
        account!.close();
        print('  tearDown: Closed account');
      }
    }

    // Test 1
    setUp();
    _simulateTest(() {
      account!.deposit(500);
      _expect(account!.balance, 1500.0, 'Balance after deposit');
    });
    tearDown();

    // Test 2
    setUp();
    _simulateTest(() {
      account!.withdraw(200);
      _expect(account!.balance, 800.0, 'Balance after withdrawal');
    });
    tearDown();
  });

  print('\nOne-time setup (setUpAll/tearDownAll):');
  print('group("Database tests", () {');
  print('  setUpAll(() {');
  print('    // Initialize database connection');
  print('  });');
  print('');
  print('  tearDownAll(() {');
  print('    // Close database connection');
  print('  });');
  print('});');
}

// 9. Integration testing concepts
void demonstrateIntegrationTesting() {
  print('Integration testing concepts:');

  print('\nTesting component interactions:');

  _simulateTest(() {
    // Arrange - Set up multiple components
    FakeDatabase database = FakeDatabase();
    StubEmailService emailService = StubEmailService();

    UserService userService = UserService(database, emailService);

    // Act - Test the integration
    bool result = userService.registerUser('John Doe', 'john@example.com');

    // Assert - Verify multiple components worked together
    _expect(result, true, 'User registration should succeed');

    User? savedUser = database.getUser('John Doe');
    _expect(
      savedUser?.email,
      'john@example.com',
      'User should be saved to database',
    );

    _expect(emailService.sentEmails.length, 1, 'Welcome email should be sent');
    _expect(
      emailService.sentEmails[0]['to'],
      'john@example.com',
      'Email sent to correct address',
    );
  });

  print('\nEnd-to-end workflow testing:');

  _simulateTest(() {
    // Simulate a complete user workflow
    ECommerceSystem system = ECommerceSystem();

    // User registration
    bool registered = system.registerUser('Alice', 'alice@example.com');
    _expect(registered, true, 'User registration');

    // Add items to cart
    system.addToCart('Alice', 'Laptop', 999.99);
    system.addToCart('Alice', 'Mouse', 29.99);

    // Checkout
    bool checkedOut = system.checkout('Alice');
    _expect(checkedOut, true, 'Checkout process');

    // Verify order
    Order? order = system.getLatestOrder('Alice');
    _expect(order?.total, 1029.98, 'Order total');
    _expect(order?.items.length, 2, 'Order item count');
  });
}

// Integration test example classes
class UserService {
  final IDatabase _database;
  final IEmailService _emailService;

  UserService(this._database, this._emailService);

  bool registerUser(String name, String email) {
    try {
      User user = User(name, email);
      _database.saveUser(user);

      _emailService.sendEmail(email, 'Welcome!', 'Thanks for registering!');

      return true;
    } catch (e) {
      return false;
    }
  }
}

class ECommerceSystem {
  final Map<String, User> _users = {};
  final Map<String, List<CartItem>> _carts = {};
  final Map<String, List<Order>> _orders = {};

  bool registerUser(String name, String email) {
    _users[name] = User(name, email);
    _carts[name] = [];
    _orders[name] = [];
    return true;
  }

  void addToCart(String userName, String itemName, double price) {
    _carts[userName]?.add(CartItem(itemName, price));
  }

  bool checkout(String userName) {
    List<CartItem>? cart = _carts[userName];
    if (cart == null || cart.isEmpty) return false;

    double total = cart.fold(0, (sum, item) => sum + item.price);
    Order order = Order(cart.map((item) => item.name).toList(), total);

    _orders[userName]?.add(order);
    cart.clear();

    return true;
  }

  Order? getLatestOrder(String userName) {
    List<Order>? orders = _orders[userName];
    return orders?.isNotEmpty == true ? orders!.last : null;
  }
}

class CartItem {
  final String name;
  final double price;

  CartItem(this.name, this.price);
}

class Order {
  final List<String> items;
  final double total;

  Order(this.items, this.total);
}

// 10. Testing best practices
void demonstrateTestingBestPractices() {
  print('Testing best practices:');

  print('\n1. Test naming:');
  print('- Use descriptive names that explain what is being tested');
  print('- Include the expected outcome');
  print('- Example: "deposit_increasesBalance_whenAmountIsPositive"');

  print('\n2. Test structure:');
  print('- Follow AAA pattern (Arrange, Act, Assert)');
  print('- One assertion per test (when possible)');
  print('- Keep tests simple and focused');

  print('\n3. Test independence:');
  print('- Tests should not depend on each other');
  print('- Each test should be able to run in isolation');
  print('- Use setup/teardown for common initialization');

  print('\n4. Test coverage:');
  print('- Aim for high test coverage, but focus on quality');
  print('- Test edge cases and error conditions');
  print('- Don\'t ignore negative test cases');

  print('\n5. Test maintenance:');
  print('- Keep tests up to date with code changes');
  print('- Refactor tests when needed');
  print('- Remove obsolete tests');

  // Example of good test practices
  print('\nExample of well-structured test:');
  print('test("withdraw_throwsStateError_whenAmountExceedsBalance", () {');
  _simulateTest(() {
    // Arrange - Clear setup with meaningful data
    BankAccount account = BankAccount('12345', initialBalance: 100.0);
    double withdrawAmount = 150.0;

    // Act & Assert - Test the specific behavior
    try {
      account.withdraw(withdrawAmount);
      _fail('Expected StateError was not thrown');
    } catch (e) {
      _expect(e.runtimeType, StateError, 'Should throw StateError');
      _expect(
        e.toString(),
        contains('Insufficient funds'),
        'Error message should be descriptive',
      );
    }

    // Verify state wasn't changed
    _expect(account.balance, 100.0, 'Balance should remain unchanged');
  });
  print('});');

  print('\nTest pyramid:');
  print('- Many unit tests (fast, isolated)');
  print('- Some integration tests (medium speed)');
  print('- Few end-to-end tests (slow, but comprehensive)');

  print('\nTesting anti-patterns to avoid:');
  print('- Testing implementation details instead of behavior');
  print('- Writing tests that are too complex');
  print('- Having flaky or unreliable tests');
  print('- Ignoring test failures');
  print('- Not testing error conditions');
}

// Test simulation helpers
void _simulateTest(void Function() testBody) {
  try {
    testBody();
    print('  ✓ Test passed');
  } catch (e) {
    print('  ✗ Test failed: $e');
  }
}

void _simulateAsyncTest(Future<void> Function() testBody) {
  testBody()
      .then((_) {
        print('  ✓ Async test passed');
      })
      .catchError((e) {
        print('  ✗ Async test failed: $e');
      });
}

void _simulateGroup(String description, void Function() groupBody) {
  print('  Group: $description');
  groupBody();
}

void _expect(dynamic actual, dynamic expected, String description) {
  if (actual == expected) {
    print('    ✓ $description: $actual');
  } else {
    throw Exception('$description: expected $expected, but got $actual');
  }
}

void _expectListEquals(List actual, List expected, String description) {
  if (actual.length != expected.length) {
    throw Exception(
      '$description: length mismatch - expected ${expected.length}, got ${actual.length}',
    );
  }

  for (int i = 0; i < actual.length; i++) {
    if (actual[i] != expected[i]) {
      throw Exception(
        '$description: element at index $i - expected ${expected[i]}, got ${actual[i]}',
      );
    }
  }

  print('    ✓ $description: $actual');
}

void _expectContains(List list, dynamic item, String description) {
  if (!list.contains(item)) {
    throw Exception('$description: list $list does not contain $item');
  }
  print('    ✓ $description: list contains $item');
}

void _expectLength(List list, int expectedLength, String description) {
  if (list.length != expectedLength) {
    throw Exception(
      '$description: expected length $expectedLength, got ${list.length}',
    );
  }
  print('    ✓ $description: length is $expectedLength');
}

void _expectGreaterThan(num actual, num threshold, String description) {
  if (actual <= threshold) {
    throw Exception('$description: $actual is not greater than $threshold');
  }
  print('    ✓ $description: $actual > $threshold');
}

void _expectLessThanOrEqual(num actual, num threshold, String description) {
  if (actual > threshold) {
    throw Exception(
      '$description: $actual is not less than or equal to $threshold',
    );
  }
  print('    ✓ $description: $actual <= $threshold');
}

void _expectCloseTo(
  double actual,
  double expected,
  double delta,
  String description,
) {
  if ((actual - expected).abs() > delta) {
    throw Exception(
      '$description: $actual is not close to $expected (within $delta)',
    );
  }
  print('    ✓ $description: $actual ≈ $expected (±$delta)');
}

void _expectStartsWith(String actual, String prefix, String description) {
  if (!actual.startsWith(prefix)) {
    throw Exception('$description: "$actual" does not start with "$prefix"');
  }
  print('    ✓ $description: "$actual" starts with "$prefix"');
}

void _expectContainsString(
  String actual,
  String substring,
  String description,
) {
  if (!actual.contains(substring)) {
    throw Exception('$description: "$actual" does not contain "$substring"');
  }
  print('    ✓ $description: "$actual" contains "$substring"');
}

void _expectMatches(String actual, RegExp pattern, String description) {
  if (!pattern.hasMatch(actual)) {
    throw Exception(
      '$description: "$actual" does not match pattern ${pattern.pattern}',
    );
  }
  print('    ✓ $description: "$actual" matches pattern');
}

void _expectType<T>(dynamic actual, Type expectedType, String description) {
  if (actual.runtimeType != expectedType) {
    throw Exception(
      '$description: expected type $expectedType, got ${actual.runtimeType}',
    );
  }
  print('    ✓ $description: type is $expectedType');
}

void _expectThrows<T>(void Function() operation, String description) {
  try {
    operation();
    throw Exception(
      '$description: expected $T to be thrown, but no exception was thrown',
    );
  } catch (e) {
    if (e is T) {
      print('    ✓ $description: $T thrown as expected');
    } else {
      throw Exception('$description: expected $T, but got ${e.runtimeType}');
    }
  }
}

void _fail(String message) {
  throw Exception('Test failed: $message');
}

bool contains(String text) {
  // Helper function for string matching
  return true; // Simplified for demo
}
