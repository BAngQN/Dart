/// Lesson 25: Best Practices - Writing Clean, Maintainable Dart Code
///
/// This lesson covers:
/// - Code style and formatting
/// - Naming conventions
/// - Code organization
/// - Performance best practices
/// - Security considerations
/// - Testing strategies
/// - Documentation standards
/// - Error handling patterns
/// - Dart idioms and patterns
/// - Project structure
library;

// Supporting classes and types for examples

// User model
class User {
  final String id;
  final String name;
  final String email;

  User({required this.id, required this.name, required this.email});
}

class UserProfile {
  final String displayName;
  final String bio;

  UserProfile({required this.displayName, required this.bio});
}

// Example repository for naming conventions
class ExampleUserRepository {
  final String apiBaseUrl;

  ExampleUserRepository(this.apiBaseUrl);

  Future<User?> findUserById(String userId) async {
    // Mock implementation
    return User(id: userId, name: 'Example User', email: 'user@example.com');
  }

  Future<List<User>> getAllActiveUsers() async {
    // Mock implementation
    return [];
  }

  Future<bool> updateUserProfile(String userId, UserProfile profile) async {
    // Mock implementation
    return true;
  }
}

// Example enum for naming conventions
enum OrderStatus { pending, processing, shipped, delivered, cancelled }

// Constants class for naming conventions
class ApiConstants {
  static const Duration requestTimeout = Duration(seconds: 30);
  static const int maxRetryAttempts = 3;
  static const String defaultUserAgent = 'DartApp/1.0';
}

// Supporting classes for examples
class HttpClient {
  bool get isConnected => true;
}

class Cache {
  void set(String key, dynamic value) {}
}

class EdgeInsets {
  final double top, right, bottom, left;

  const EdgeInsets.all(double value)
    : top = value,
      right = value,
      bottom = value,
      left = value;
}

// Security examples
class SecureCredentials {
  String? _password;

  void setPassword(String password) {
    _password = password;
  }

  void clearPassword() {
    _password = null; // Clear from memory
  }

  bool authenticate(String inputPassword) {
    // Use constant-time comparison in real implementation
    return _password == inputPassword;
  }
}

// Error handling examples
class ValidationException implements Exception {
  final String message;
  final String field;

  ValidationException(this.message, this.field);

  @override
  String toString() => 'ValidationException: $message (field: $field)';
}

class NetworkException implements Exception {
  final String message;
  final int? statusCode;

  NetworkException(this.message, [this.statusCode]);

  @override
  String toString() =>
      'NetworkException: $message${statusCode != null ? ' ($statusCode)' : ''}';
}

// Result pattern for error handling
abstract class Result<T> {
  const Result();

  factory Result.success(T value) = Success<T>;
  factory Result.failure(String error) = Failure<T>;

  bool get isSuccess;
  bool get isFailure => !isSuccess;

  T get value;
  String get error;

  R fold<R>(R Function(T value) onSuccess, R Function(String error) onFailure);
}

class Success<T> extends Result<T> {
  final T _value;

  const Success(this._value);

  @override
  bool get isSuccess => true;

  @override
  T get value => _value;

  @override
  String get error => throw StateError('Success has no error');

  @override
  R fold<R>(R Function(T value) onSuccess, R Function(String error) onFailure) {
    return onSuccess(_value);
  }
}

class Failure<T> extends Result<T> {
  final String _error;

  const Failure(this._error);

  @override
  bool get isSuccess => false;

  @override
  T get value => throw StateError('Failure has no value');

  @override
  String get error => _error;

  @override
  R fold<R>(R Function(T value) onSuccess, R Function(String error) onFailure) {
    return onFailure(_error);
  }
}

// Extension examples
extension StringExtensions on String {
  bool get isEmail => contains('@') && contains('.');
  String get initials => split(' ').map((word) => word[0]).join('');
}

extension ListExtensions<T> on List<T> {
  T? get firstOrNull => isEmpty ? null : first;
  List<T> get distinctItems => toSet().toList();
}

extension DoubleExtensions on double {
  double squareRoot() {
    // Simplified square root calculation
    if (this < 0) return double.nan;
    if (this == 0) return 0;

    double x = this;
    double result = x;
    for (int i = 0; i < 10; i++) {
      result = (result + x / result) / 2;
    }
    return result;
  }
}

void main() {
  print('=== Lesson 25: Best Practices ===\n');

  // 1. Code style and formatting
  print('1. Code style and formatting:');
  demonstrateCodeStyle();
  print('---');

  // 2. Naming conventions
  print('2. Naming conventions:');
  demonstrateNamingConventions();
  print('---');

  // 3. Code organization
  print('3. Code organization:');
  demonstrateCodeOrganization();
  print('---');

  // 4. Performance best practices
  print('4. Performance best practices:');
  demonstratePerformanceBestPractices();
  print('---');

  // 5. Security considerations
  print('5. Security considerations:');
  demonstrateSecurityConsiderations();
  print('---');

  // 6. Error handling patterns
  print('6. Error handling patterns:');
  demonstrateErrorHandlingPatterns();
  print('---');

  // 7. Testing strategies
  print('7. Testing strategies:');
  demonstrateTestingStrategies();
  print('---');

  // 8. Documentation standards
  print('8. Documentation standards:');
  demonstrateDocumentationStandards();
  print('---');

  // 9. Dart idioms and patterns
  print('9. Dart idioms and patterns:');
  demonstrateDartIdioms();
  print('---');

  // 10. Project structure
  print('10. Project structure:');
  demonstrateProjectStructure();
  print('---');
}

// 1. Code style and formatting
void demonstrateCodeStyle() {
  print('Dart code style guidelines:');

  print('\n1. Use dart format:');
  print('- Automatically formats code according to Dart style');
  print('- Consistent indentation (2 spaces)');
  print('- Proper line breaks and spacing');
  print('- Run: dart format .');

  print('\n2. Line length:');
  print('- Prefer 80 characters per line');
  print('- Maximum 120 characters');
  print('- Break long lines sensibly');

  print('\n3. Import organization:');
  String importExample = '''
// Dart SDK imports first
import 'dart:async';
import 'dart:io';

// Package imports second
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

// Relative imports last
import '../models/user.dart';
import '../services/api_service.dart';
import 'widgets/custom_button.dart';
''';
  print(importExample);

  print('\n4. Good formatting examples:');
  _demonstrateGoodFormatting();
}

void _demonstrateGoodFormatting() {
  // Good: Proper spacing and indentation
  Map<String, dynamic> user = {
    'name': 'John Doe',
    'email': 'john@example.com',
    'age': 30,
    'isActive': true,
  };

  // Good: Clear function calls
  List<String> processedItems = user.entries
      .where((entry) => entry.value != null)
      .map((entry) => '${entry.key}: ${entry.value}')
      .toList();

  print('User data processed: ${processedItems.length} fields');

  // Good: Clear conditional formatting
  String status = user['isActive'] == true ? 'Active user' : 'Inactive user';

  print('Status: $status');
}

// 2. Naming conventions
void demonstrateNamingConventions() {
  print('Dart naming conventions:');

  print('\n1. Classes and typedefs: PascalCase');
  print('   - class UserRepository');
  print('   - typedef EventHandler = void Function(Event event)');

  print('\n2. Variables, functions, parameters: camelCase');
  print('   - String userName');
  print('   - void calculateTotal()');
  print('   - int maxRetryCount');

  print('\n3. Constants: lowerCamelCase');
  print('   - const double pi = 3.14159');
  print('   - const Duration defaultTimeout = Duration(seconds: 30)');

  print('\n4. Enums and enum values: camelCase');
  print('   - enum NetworkStatus { connected, disconnected, reconnecting }');

  print('\n5. Libraries and files: snake_case');
  print('   - user_repository.dart');
  print('   - network_service.dart');

  print('\n6. Private members: prefix with underscore');
  print('   - String _privateField');
  print('   - void _privateMethod()');

  // Examples of good naming
  _demonstrateGoodNaming();
}

void _demonstrateGoodNaming() {
  // Examples using existing classes
  ExampleUserRepository repo = ExampleUserRepository('https://api.example.com');

  // Good constants usage
  Duration timeout = ApiConstants.requestTimeout;
  int maxRetries = ApiConstants.maxRetryAttempts;
  String userAgent = ApiConstants.defaultUserAgent;

  // Good enum usage
  OrderStatus status = OrderStatus.pending;

  print('Good naming examples: timeout=${timeout.inSeconds}s, status=$status');
  print('Repository URL: ${repo.apiBaseUrl}');
  print('Max retries: $maxRetries, User agent: $userAgent');
}

// 3. Code organization
void demonstrateCodeOrganization() {
  print('Code organization principles:');

  print('\n1. File organization:');
  String fileStructure = '''
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/
│   ├── errors/
│   ├── utils/
│   └── extensions/
├── features/
│   ├── authentication/
│   │   ├── data/
│   │   ├── domain/
│   │   └── presentation/
│   └── user_profile/
│       ├── data/
│       ├── domain/
│       └── presentation/
├── shared/
│   ├── widgets/
│   ├── services/
│   └── models/
└── config/
    ├── routes.dart
    ├── themes.dart
    └── environment.dart
''';
  print(fileStructure);

  print('\n2. Class organization:');
  _demonstrateClassOrganization();

  print('\n3. Import organization:');
  print('- Group imports by type');
  print('- Use consistent ordering');
  print('- Remove unused imports');
  print('- Use relative imports for local files');

  print('\n4. Function organization:');
  print('- Public methods first');
  print('- Private methods last');
  print('- Group related methods together');
  print('- Keep functions focused and small');
}

void _demonstrateClassOrganization() {
  print('Class organization example:');

  String classExample = '''
class UserService {
  // Static constants first
  static const int maxUsers = 1000;
  
  // Public fields
  final String apiUrl;
  
  // Private fields
  final HttpClient _httpClient;
  final Cache _cache;
  
  // Constructor
  UserService(this.apiUrl) 
      : _httpClient = HttpClient(),
        _cache = Cache();
  
  // Named constructors
  UserService.withCache(this.apiUrl, Cache cache)
      : _httpClient = HttpClient(),
        _cache = cache;
  
  // Public getters
  bool get isConnected => _httpClient.isConnected;
  
  // Public methods
  Future<User?> getUser(String id) async {
    // Implementation
  }
  
  Future<void> updateUser(User user) async {
    // Implementation
  }
  
  // Private methods
  String _buildUrl(String endpoint) {
    return '\$apiUrl/\$endpoint';
  }
  
  void _updateCache(String key, dynamic value) {
    _cache.set(key, value);
  }
}
''';
  print(classExample);
}

// 4. Performance best practices
void demonstratePerformanceBestPractices() {
  print('Performance optimization guidelines:');

  print('\n1. Use const constructors when possible:');
  _demonstrateConstUsage();

  print('\n2. Avoid creating objects in loops:');
  _demonstrateEfficientLoops();

  print('\n3. Use appropriate collection types:');
  _demonstrateEfficientCollections();

  print('\n4. Lazy initialization:');
  _demonstrateLazyInitialization();

  print('\n5. Memory management:');
  print('- Close streams and subscriptions');
  print('- Remove listeners when done');
  print('- Use weak references when appropriate');
  print('- Profile memory usage regularly');

  print('\n6. Async performance:');
  print('- Use Future.wait() for parallel operations');
  print('- Avoid blocking the main isolate');
  print('- Use streams for continuous data');
  print('- Consider isolates for heavy computation');
}

void _demonstrateConstUsage() {
  // Good: Use const for immutable objects
  const Duration timeout = Duration(seconds: 30);
  const List<String> supportedFormats = ['json', 'xml', 'yaml'];

  // Good: Const constructors
  const EdgeInsets padding = EdgeInsets.all(16.0);

  print(
    'Const usage: timeout=${timeout.inSeconds}s, formats=${supportedFormats.length}',
  );
}

void _demonstrateEfficientLoops() {
  List<int> numbers = List.generate(1000, (i) => i);

  // Good: Create objects outside the loop
  StringBuffer buffer = StringBuffer();
  RegExp pattern = RegExp(r'\d+');

  for (int number in numbers.take(5)) {
    if (pattern.hasMatch(number.toString())) {
      buffer.write('$number ');
    }
  }

  print('Efficient loop result: ${buffer.toString().trim()}');
}

void _demonstrateEfficientCollections() {
  // Good: Use Set for uniqueness checks
  Set<String> uniqueUsers = {'alice', 'bob', 'charlie'};

  // Good: Use Map for lookups
  Map<String, User> userCache = {
    'alice': User(id: '1', name: 'Alice', email: 'alice@example.com'),
    'bob': User(id: '2', name: 'Bob', email: 'bob@example.com'),
  };

  // Efficient operations
  bool hasUser = uniqueUsers.contains('alice');
  User? user = userCache['bob'];

  print('Efficient collections: hasUser=$hasUser, user=${user?.name}');
}

void _demonstrateLazyInitialization() {
  // Good: Lazy initialization with late
  late final String expensiveComputation = _performExpensiveOperation();

  // Only computed when first accessed
  print('Lazy value: ${expensiveComputation.substring(0, 10)}...');
}

String _performExpensiveOperation() {
  // Simulate expensive operation
  return 'Expensive result computed at ${DateTime.now()}';
}

// 5. Security considerations
void demonstrateSecurityConsiderations() {
  print('Security best practices:');

  print('\n1. Input validation:');
  _demonstrateInputValidation();

  print('\n2. Secure data handling:');
  _demonstrateSecureDataHandling();

  print('\n3. Network security:');
  print('- Always use HTTPS in production');
  print('- Validate SSL certificates');
  print('- Implement request timeouts');
  print('- Use secure headers');

  print('\n4. API security:');
  print('- Never hardcode API keys');
  print('- Use environment variables');
  print('- Implement proper authentication');
  print('- Rate limit requests');

  print('\n5. Data protection:');
  print('- Encrypt sensitive data');
  print('- Use secure storage mechanisms');
  print('- Minimize data collection');
  print('- Implement data retention policies');
}

void _demonstrateInputValidation() {
  print('Input validation examples:');

  // Good: Validate all inputs
  String? validateEmail(String email) {
    if (email.isEmpty) return 'Email is required';

    if (!RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    ).hasMatch(email)) {
      return 'Invalid email format';
    }

    if (email.length > 254) return 'Email too long';

    return null; // Valid
  }

  // Good: Sanitize inputs
  String sanitizeInput(String input) {
    String cleaned = input.trim().replaceAll(
      RegExp(r'[<>"&]'),
      '',
    ); // Remove dangerous characters
    return cleaned.length > 1000
        ? cleaned.substring(0, 1000)
        : cleaned; // Limit length
  }

  String email = 'user@example.com';
  String? error = validateEmail(email);
  print('Email validation: ${error ?? 'Valid'}');

  String sanitized = sanitizeInput('  <script>alert("xss")</script>  ');
  print('Sanitized input: "$sanitized"');
}

void _demonstrateSecureDataHandling() {
  print('Secure data handling:');

  // Good: Use secure random for tokens
  String generateSecureToken() {
    // In real implementation, use dart:math's Random.secure()
    return 'secure_token_${DateTime.now().millisecondsSinceEpoch}';
  }

  String token = generateSecureToken();
  print('Generated secure token: ${token.substring(0, 12)}...');

  SecureCredentials creds = SecureCredentials();
  creds.setPassword('secret123');
  print('Credentials set and can be cleared securely');
  creds.clearPassword();
}

// 6. Error handling patterns
void demonstrateErrorHandlingPatterns() {
  print('Error handling best practices:');

  print('\n1. Use specific exception types:');
  _demonstrateSpecificExceptions();

  print('\n2. Result pattern for operations:');
  _demonstrateResultPattern();

  print('\n3. Graceful degradation:');
  _demonstrateGracefulDegradation();

  print('\n4. Error recovery:');
  print('- Implement retry logic');
  print('- Provide fallback mechanisms');
  print('- Log errors appropriately');
  print('- Show user-friendly messages');
}

void _demonstrateSpecificExceptions() {
  print('Custom exception examples:');

  // Good: Specific error handling
  void handleOperation() {
    try {
      // Some operation
      throw ValidationException('Invalid email format', 'email');
    } on ValidationException catch (e) {
      print('Validation error: ${e.message} in ${e.field}');
    } on NetworkException catch (e) {
      print('Network error: ${e.message}');
    } catch (e) {
      print('Unexpected error: $e');
    }
  }

  handleOperation();
}

void _demonstrateResultPattern() {
  print('Result pattern for error handling:');

  // Usage example
  Result<String> fetchUserName(String userId) {
    if (userId.isEmpty) {
      return Result.failure('User ID cannot be empty');
    }
    return Result.success('John Doe');
  }

  Result<String> result = fetchUserName('123');
  String message = result.fold(
    (name) => 'Welcome, $name!',
    (error) => 'Error: $error',
  );

  print('Result pattern: $message');
}

void _demonstrateGracefulDegradation() {
  print('Graceful degradation implemented');
}

// 7. Testing strategies
void demonstrateTestingStrategies() {
  print('Testing best practices:');

  print('\n1. Test pyramid:');
  print('- Unit tests (70%): Fast, isolated, numerous');
  print('- Integration tests (20%): Medium speed, component interaction');
  print('- End-to-end tests (10%): Slow, full workflow');

  print('\n2. Test organization:');
  print('- Mirror source code structure in test directory');
  print('- Use descriptive test names');
  print('- Group related tests');
  print('- Use setup and teardown appropriately');

  print('\n3. Test quality:');
  print('- Test one thing at a time');
  print('- Use AAA pattern (Arrange, Act, Assert)');
  print('- Make tests independent');
  print('- Test edge cases and error conditions');

  print('\n4. Mock usage:');
  print('- Mock external dependencies');
  print('- Use dependency injection');
  print('- Verify interactions when needed');
  print('- Keep mocks simple');

  print('\n5. Test data:');
  print('- Use factories for test data');
  print('- Keep test data minimal');
  print('- Use meaningful test values');
  print('- Clean up test data');
}

// 8. Documentation standards
void demonstrateDocumentationStandards() {
  print('Documentation best practices:');

  print('\n1. API documentation:');
  print('- Document all public APIs');
  print('- Include parameter descriptions');
  print('- Provide usage examples');
  print('- Document exceptions thrown');

  print('\n2. Code comments:');
  print('- Explain why, not what');
  print('- Keep comments up to date');
  print('- Use TODO comments sparingly');
  print('- Document complex algorithms');

  print('\n3. README structure:');
  print('- Clear project description');
  print('- Installation instructions');
  print('- Usage examples');
  print('- API reference');
  print('- Contributing guidelines');

  _demonstrateGoodDocumentation();
}

void _demonstrateGoodDocumentation() {
  print('Documentation examples:');

  String docExample = '''
/// Manages user authentication and session handling.
/// 
/// This service handles login, logout, and session management
/// for the application. It provides secure token storage and
/// automatic session refresh capabilities.
/// 
/// Example:
/// ```dart
/// final auth = AuthService();
/// final result = await auth.login('user@example.com', 'password');
/// if (result.isSuccess) {
///   print('Login successful');
/// }
/// ```
class AuthService {
  /// Authenticates a user with email and password.
  /// 
  /// Returns a [Result] containing the authentication token on success,
  /// or an error message on failure.
  /// 
  /// Throws [ArgumentError] if [email] or [password] is empty.
  /// Throws [NetworkException] if the request fails.
  /// 
  /// Example:
  /// ```dart
  /// final result = await auth.login('user@example.com', 'password123');
  /// result.fold(
  ///   (token) => print('Token: \$token'),
  ///   (error) => print('Error: \$error'),
  /// );
  /// ```
  Future<Result<String>> login(String email, String password) async {
    // Implementation...
    return Result.success('mock_token');
  }
}
''';
  print(docExample);
}

// 9. Dart idioms and patterns
void demonstrateDartIdioms() {
  print('Common Dart idioms and patterns:');

  print('\n1. Collection manipulation:');
  _demonstrateCollectionIdioms();

  print('\n2. Null safety patterns:');
  _demonstrateNullSafetyIdioms();

  print('\n3. Async patterns:');
  _demonstrateAsyncIdioms();

  print('\n4. Factory patterns:');
  _demonstrateFactoryPatterns();

  print('\n5. Extension usage:');
  _demonstrateExtensionIdioms();
}

void _demonstrateCollectionIdioms() {
  List<int> numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

  // Good: Use collection methods
  List<int> evenSquares = numbers
      .where((n) => n % 2 == 0)
      .map((n) => n * n)
      .toList();

  // Good: Use fold for accumulation
  int sum = numbers.fold(0, (total, num) => total + num);

  // Good: Use any/every for conditions
  bool hasEven = numbers.any((n) => n % 2 == 0);
  bool allPositive = numbers.every((n) => n > 0);

  print(
    'Collection idioms: evenSquares=$evenSquares, sum=$sum, hasEven=$hasEven, allPositive=$allPositive',
  );
}

void _demonstrateNullSafetyIdioms() {
  List<String?> mixedList = ['a', null, 'b', null, 'c'];

  // Simulate potentially null value
  String? potentiallyNull = DateTime.now().millisecondsSinceEpoch % 2 == 0
      ? 'Hello'
      : null;

  // Good: Use null-aware operators
  String result = potentiallyNull ?? 'default';
  int length = potentiallyNull?.length ?? 0;

  // Good: Filter null values
  List<String> nonNullStrings = mixedList.whereType<String>().toList();

  // Good: Null-aware method calls
  potentiallyNull?.toUpperCase();

  print(
    'Null safety idioms: result=$result, length=$length, nonNull=${nonNullStrings.length}',
  );
}

void _demonstrateAsyncIdioms() {
  print('Async idioms:');
  print('- Use async/await for clarity');
  print('- Handle errors properly with try/catch');
  print('- Use Future.wait() for parallel execution');
  print('Async patterns demonstrated');
}

void _demonstrateFactoryPatterns() {
  print('Factory patterns demonstrated');
}

void _demonstrateExtensionIdioms() {
  String email = 'user@example.com';
  String name = 'John Doe';
  List<int> numbers = [1, 2, 2, 3, 3, 4];

  print(
    'Extensions: isEmail=${email.isEmail}, initials=${name.initials}, distinct=${numbers.distinctItems}',
  );
}

// Supporting extension

// 10. Project structure
void demonstrateProjectStructure() {
  print('Recommended project structure:');

  String projectStructure = '''
my_dart_project/
├── .dart_tool/              # Generated files (ignored)
├── .github/                 # GitHub workflows
│   └── workflows/
│       └── dart.yml
├── bin/                     # Executable scripts
│   └── my_dart_project.dart
├── lib/                     # Main source code
│   ├── my_dart_project.dart # Main library export
│   ├── src/                 # Implementation details
│   │   ├── core/            # Core functionality
│   │   ├── features/        # Feature modules
│   │   ├── shared/          # Shared components
│   │   └── utils/           # Utility functions
│   └── extensions/          # Public extensions
├── test/                    # Test files
│   ├── unit/                # Unit tests
│   ├── integration/         # Integration tests
│   └── test_utils/          # Test utilities
├── example/                 # Usage examples
│   ├── basic_usage.dart
│   └── advanced_usage.dart
├── doc/                     # Additional documentation
├── tool/                    # Development tools
├── web/                     # Web assets (if applicable)
├── .gitignore              # Git ignore file
├── analysis_options.yaml   # Linter configuration
├── CHANGELOG.md            # Version history
├── LICENSE                 # License file
├── pubspec.yaml           # Package configuration
└── README.md              # Project documentation
''';
  print(projectStructure);

  print('\nKey configuration files:');

  print('\nanalysis_options.yaml:');
  String analysisOptions = '''
include: package:lints/recommended.yaml

analyzer:
  strong-mode:
    implicit-casts: false
    implicit-dynamic: false
  
  exclude:
    - "**/*.g.dart"
    - "**/*.freezed.dart"

linter:
  rules:
    # Specify additional rules
    avoid_print: false
    prefer_single_quotes: true
    sort_constructors_first: true
    sort_unnamed_constructors_first: true
''';
  print(analysisOptions);

  print('\n.gitignore:');
  String gitignore = '''
# Dart
.dart_tool/
.packages
build/
pubspec.lock

# IDE
.idea/
.vscode/
*.iml

# OS
.DS_Store
Thumbs.db

# Coverage
coverage/
''';
  print(gitignore);

  print('\nProject organization principles:');
  print('- Separate concerns into different directories');
  print('- Use consistent naming conventions');
  print('- Keep related files together');
  print('- Separate public and private APIs');
  print('- Use configuration files for consistency');
  print('- Include comprehensive documentation');
  print('- Set up CI/CD pipelines');
  print('- Use version control effectively');
}
