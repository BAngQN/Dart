/// Lesson 20: Error Handling - Robust Exception Management
///
/// This lesson covers:
/// - Understanding exceptions and errors
/// - Try-catch-finally blocks
/// - Custom exceptions
/// - Exception types and hierarchy
/// - Stack traces and debugging
/// - Error handling patterns
/// - Async error handling
/// - Error recovery strategies
/// - Logging and monitoring
/// - Best practices
library;

import 'dart:async';
import 'dart:collection';
import 'dart:math';

void main() async {
  print('=== Lesson 20: Error Handling ===\n');

  // 1. Basic try-catch-finally
  print('1. Basic try-catch-finally:');
  demonstrateBasicErrorHandling();
  print('---');

  // 2. Exception types
  print('2. Exception types:');
  demonstrateExceptionTypes();
  print('---');

  // 3. Custom exceptions
  print('3. Custom exceptions:');
  demonstrateCustomExceptions();
  print('---');

  // 4. Stack traces and debugging
  print('4. Stack traces and debugging:');
  demonstrateStackTraces();
  print('---');

  // 5. Multiple catch blocks
  print('5. Multiple catch blocks:');
  demonstrateMultipleCatchBlocks();
  print('---');

  // 6. Async error handling
  print('6. Async error handling:');
  await demonstrateAsyncErrorHandling();
  print('---');

  // 7. Error handling patterns
  print('7. Error handling patterns:');
  demonstrateErrorHandlingPatterns();
  print('---');

  // 8. Error recovery strategies
  print('8. Error recovery strategies:');
  await demonstrateErrorRecovery();
  print('---');

  // 9. Logging and monitoring
  print('9. Logging and monitoring:');
  demonstrateLoggingAndMonitoring();
  print('---');

  // 10. Best practices
  print('10. Best practices:');
  demonstrateBestPractices();
  print('---');
}

// 1. Basic try-catch-finally demonstration
void demonstrateBasicErrorHandling() {
  // Simple try-catch
  try {
    int result = divideNumbers(10, 2);
    print('Division result: $result');
  } catch (e) {
    print('Error occurred: $e');
  }

  // Try-catch with error
  try {
    int result = divideNumbers(10, 0);
    print('Division result: $result');
  } catch (e) {
    print('Error occurred: $e');
  }

  // Try-catch-finally
  try {
    print('Attempting risky operation...');
    performRiskyOperation();
    print('Operation completed successfully');
  } catch (e) {
    print('Caught error: $e');
  } finally {
    print('Cleanup code executed');
  }

  // Finally always executes
  try {
    print('Another operation...');
    return; // Even with return, finally executes
  } finally {
    print('Finally block executed even with return');
  }
}

int divideNumbers(int a, int b) {
  if (b == 0) {
    throw ArgumentError('Cannot divide by zero');
  }
  return a ~/ b;
}

void performRiskyOperation() {
  if (Random().nextBool()) {
    throw Exception('Random operation failed');
  }
}

// 2. Exception types demonstration
void demonstrateExceptionTypes() {
  // ArgumentError
  try {
    processAge(-5);
  } on ArgumentError catch (e) {
    print('ArgumentError: $e');
  }

  // RangeError
  try {
    List<int> numbers = [1, 2, 3];
    print(numbers[10]); // Index out of range
  } on RangeError catch (e) {
    print('RangeError: $e');
  }

  // StateError
  try {
    List<int> emptyList = [];
    print(emptyList.first); // No element
  } on StateError catch (e) {
    print('StateError: $e');
  }

  // FormatException
  try {
    int number = int.parse('not_a_number');
    print('Parsed number: $number');
  } on FormatException catch (e) {
    print('FormatException: $e');
  }

  // UnsupportedError
  try {
    List<int> unmodifiableList = List.unmodifiable([1, 2, 3]);
    unmodifiableList.add(4);
  } on UnsupportedError catch (e) {
    print('UnsupportedError: $e');
  }

  // Generic Exception
  try {
    throw Exception('Generic exception message');
  } on Exception catch (e) {
    print('Exception: $e');
  }

  // Error (more serious)
  try {
    throw StateError('State error example');
  } on Error catch (e) {
    print('Error: $e');
  }
}

void processAge(int age) {
  if (age < 0) {
    throw ArgumentError('Age cannot be negative');
  }
  if (age > 150) {
    throw ArgumentError('Age seems unrealistic');
  }
  print('Processing age: $age');
}

// Custom exception classes
class ValidationException implements Exception {
  final String message;
  final String field;

  const ValidationException(this.message, this.field);

  @override
  String toString() => 'ValidationException: $message (field: $field)';
}

class NetworkException implements Exception {
  final String message;
  final int? statusCode;
  final String? url;

  const NetworkException(this.message, {this.statusCode, this.url});

  @override
  String toString() {
    String result = 'NetworkException: $message';
    if (statusCode != null) result += ' (status: $statusCode)';
    if (url != null) result += ' (url: $url)';
    return result;
  }
}

class BusinessLogicException implements Exception {
  final String message;
  final String code;
  final Map<String, dynamic>? details;

  const BusinessLogicException(this.message, this.code, {this.details});

  @override
  String toString() {
    String result = 'BusinessLogicException [$code]: $message';
    if (details != null) result += ' Details: $details';
    return result;
  }
}

// 3. Custom exceptions demonstration
void demonstrateCustomExceptions() {
  // Validation exception
  try {
    validateUser('', 'invalid-email');
  } on ValidationException catch (e) {
    print('Validation error: $e');
  }

  // Network exception
  try {
    simulateNetworkCall();
  } on NetworkException catch (e) {
    print('Network error: $e');
  }

  // Business logic exception
  try {
    processPayment(-100);
  } on BusinessLogicException catch (e) {
    print('Business logic error: $e');
  }

  // Multiple custom exceptions
  try {
    complexOperation();
  } on ValidationException catch (e) {
    print('Validation failed: $e');
  } on NetworkException catch (e) {
    print('Network failed: $e');
  } on BusinessLogicException catch (e) {
    print('Business logic failed: $e');
  } catch (e) {
    print('Unexpected error: $e');
  }
}

void validateUser(String name, String email) {
  if (name.isEmpty) {
    throw ValidationException('Name cannot be empty', 'name');
  }
  if (!email.contains('@')) {
    throw ValidationException('Invalid email format', 'email');
  }
}

void simulateNetworkCall() {
  throw NetworkException(
    'Failed to connect to server',
    statusCode: 503,
    url: 'https://api.example.com/users',
  );
}

void processPayment(double amount) {
  if (amount <= 0) {
    throw BusinessLogicException(
      'Payment amount must be positive',
      'INVALID_AMOUNT',
      details: {'amount': amount, 'currency': 'USD'},
    );
  }
}

void complexOperation() {
  int choice = Random().nextInt(3);
  switch (choice) {
    case 0:
      throw ValidationException('Invalid input', 'input');
    case 1:
      throw NetworkException('Connection failed');
    case 2:
      throw BusinessLogicException('Business rule violated', 'RULE_VIOLATION');
  }
}

// 4. Stack traces and debugging
void demonstrateStackTraces() {
  try {
    functionA();
  } catch (e, stackTrace) {
    print('Exception: $e');
    print('Stack trace:');
    print(stackTrace);

    // Analyzing stack trace
    List<String> lines = stackTrace.toString().split('\n');
    print('Top 3 stack frames:');
    for (int i = 0; i < lines.length && i < 3; i++) {
      print('  Frame $i: ${lines[i].trim()}');
    }
  }

  // Rethrowing with stack trace
  try {
    rethrowExample();
  } catch (e, stackTrace) {
    print('Rethrown exception: $e');
    print(
      'Original stack trace preserved: ${stackTrace.toString().contains('functionC')}',
    );
  }
}

void functionA() {
  functionB();
}

void functionB() {
  functionC();
}

void functionC() {
  throw Exception('Error in function C');
}

void rethrowExample() {
  try {
    functionC();
  } catch (e) {
    print('Caught in rethrowExample, rethrowing...');
    // Rethrow preserves original stack trace
    rethrow;
  }
}

// 5. Multiple catch blocks demonstration
void demonstrateMultipleCatchBlocks() {
  List<Function()> operations = [
    () => int.parse('not_a_number'),
    () => [1, 2, 3][10],
    () => throw StateError('Invalid state'),
    () => throw Exception('Generic exception'),
    () => throw 'String error', // Not recommended, but possible
  ];

  for (int i = 0; i < operations.length; i++) {
    try {
      print('Executing operation ${i + 1}');
      operations[i]();
      print('Operation ${i + 1} succeeded');
    } on FormatException catch (e) {
      print('Format error in operation ${i + 1}: $e');
    } on RangeError catch (e) {
      print('Range error in operation ${i + 1}: $e');
    } on StateError catch (e) {
      print('State error in operation ${i + 1}: $e');
    } on Exception catch (e) {
      print('Exception in operation ${i + 1}: $e');
    } catch (e) {
      print(
        'Unexpected error in operation ${i + 1}: $e (type: ${e.runtimeType})',
      );
    }
  }
}

// 6. Async error handling demonstration
Future<void> demonstrateAsyncErrorHandling() async {
  // Try-catch with async/await
  try {
    String result = await fetchDataAsync();
    print('Async result: $result');
  } catch (e) {
    print('Async error: $e');
  }

  // Future.catchError
  await fetchDataAsync()
      .catchError((error) {
        print('Caught with catchError: $error');
        return 'Default value';
      })
      .then((result) {
        print('Final result: $result');
      });

  // Multiple async operations with error handling
  try {
    List<String> results = await Future.wait([
      fetchDataAsync(),
      fetchDataAsync(),
      fetchDataAsync(),
    ]);
    print('All async results: $results');
  } catch (e) {
    print('Error in parallel operations: $e');
  }

  // Error handling in streams
  Stream<int> errorStream = generateErrorStream();
  await errorStream
      .listen(
        (data) => print('Stream data: $data'),
        onError: (error) => print('Stream error: $error'),
        onDone: () => print('Stream completed'),
      )
      .asFuture();
}

Future<String> fetchDataAsync() async {
  await Future.delayed(Duration(milliseconds: 100));
  if (Random().nextBool()) {
    throw Exception('Async operation failed');
  }
  return 'Async data';
}

Stream<int> generateErrorStream() async* {
  for (int i = 1; i <= 5; i++) {
    await Future.delayed(Duration(milliseconds: 50));
    if (i == 3) {
      throw Exception('Error at item 3');
    }
    yield i;
  }
}

// 7. Error handling patterns
void demonstrateErrorHandlingPatterns() {
  // Pattern 1: Result pattern
  Result<int> divisionResult = safeDivide(10, 2);
  handleResult(divisionResult);

  Result<int> errorResult = safeDivide(10, 0);
  handleResult(errorResult);

  // Pattern 2: Option/Maybe pattern
  Option<String> someValue = Option.some('Hello');
  Option<String> noneValue = Option.none();

  print('Some value: ${someValue.getOrElse('Default')}');
  print('None value: ${noneValue.getOrElse('Default')}');

  // Pattern 3: Either pattern
  Either<String, int> successEither = Either.right(42);
  Either<String, int> errorEither = Either.left('Error occurred');

  handleEither(successEither);
  handleEither(errorEither);

  // Pattern 4: Try pattern
  Try<double> successTry = Try.of(() => 10.0 / 2.0);
  Try<double> errorTry = Try.of(() => 10.0 / 0.0);

  handleTry(successTry);
  handleTry(errorTry);
}

// Result pattern implementation
abstract class Result<T> {
  bool get isSuccess;
  bool get isError;
  T get value;
  Exception get error;

  factory Result.success(T value) = Success<T>;
  factory Result.error(Exception error) = Error<T>;
}

class Success<T> implements Result<T> {
  final T _value;

  Success(this._value);

  @override
  bool get isSuccess => true;

  @override
  bool get isError => false;

  @override
  T get value => _value;

  @override
  Exception get error => throw StateError('Success has no error');
}

class Error<T> implements Result<T> {
  final Exception _error;

  Error(this._error);

  @override
  bool get isSuccess => false;

  @override
  bool get isError => true;

  @override
  T get value => throw StateError('Error has no value');

  @override
  Exception get error => _error;
}

Result<int> safeDivide(int a, int b) {
  try {
    if (b == 0) throw ArgumentError('Division by zero');
    return Result.success(a ~/ b);
  } catch (e) {
    return Result.error(e is Exception ? e : Exception(e.toString()));
  }
}

void handleResult(Result<int> result) {
  if (result.isSuccess) {
    print('Division result: ${result.value}');
  } else {
    print('Division error: ${result.error}');
  }
}

// Option pattern implementation
abstract class Option<T> {
  bool get isSome;
  bool get isNone;
  T get value;
  T getOrElse(T defaultValue);

  factory Option.some(T value) = Some<T>;
  factory Option.none() = None<T>;
}

class Some<T> implements Option<T> {
  final T _value;

  Some(this._value);

  @override
  bool get isSome => true;

  @override
  bool get isNone => false;

  @override
  T get value => _value;

  @override
  T getOrElse(T defaultValue) => _value;
}

class None<T> implements Option<T> {
  @override
  bool get isSome => false;

  @override
  bool get isNone => true;

  @override
  T get value => throw StateError('None has no value');

  @override
  T getOrElse(T defaultValue) => defaultValue;
}

// Either pattern implementation
abstract class Either<L, R> {
  bool get isLeft;
  bool get isRight;
  L get left;
  R get right;

  factory Either.left(L left) = Left<L, R>;
  factory Either.right(R right) = Right<L, R>;
}

class Left<L, R> implements Either<L, R> {
  final L _left;

  Left(this._left);

  @override
  bool get isLeft => true;

  @override
  bool get isRight => false;

  @override
  L get left => _left;

  @override
  R get right => throw StateError('Left has no right value');
}

class Right<L, R> implements Either<L, R> {
  final R _right;

  Right(this._right);

  @override
  bool get isLeft => false;

  @override
  bool get isRight => true;

  @override
  L get left => throw StateError('Right has no left value');

  @override
  R get right => _right;
}

void handleEither(Either<String, int> either) {
  if (either.isRight) {
    print('Either success: ${either.right}');
  } else {
    print('Either error: ${either.left}');
  }
}

// Try pattern implementation
abstract class Try<T> {
  bool get isSuccess;
  bool get isFailure;
  T get value;
  Exception get exception;

  factory Try.of(T Function() computation) {
    try {
      return TrySuccess<T>(computation());
    } catch (e) {
      return TryFailure<T>(e is Exception ? e : Exception(e.toString()));
    }
  }
}

class TrySuccess<T> implements Try<T> {
  final T _value;

  TrySuccess(this._value);

  @override
  bool get isSuccess => true;

  @override
  bool get isFailure => false;

  @override
  T get value => _value;

  @override
  Exception get exception => throw StateError('Success has no exception');
}

class TryFailure<T> implements Try<T> {
  final Exception _exception;

  TryFailure(this._exception);

  @override
  bool get isSuccess => false;

  @override
  bool get isFailure => true;

  @override
  T get value => throw StateError('Failure has no value');

  @override
  Exception get exception => _exception;
}

void handleTry(Try<double> tryResult) {
  if (tryResult.isSuccess) {
    print('Try success: ${tryResult.value}');
  } else {
    print('Try failure: ${tryResult.exception}');
  }
}

// 8. Error recovery strategies
Future<void> demonstrateErrorRecovery() async {
  // Retry pattern
  String result = await retryOperation(
    () => unreliableNetworkCall(),
    maxRetries: 3,
  );
  print('Retry result: $result');

  // Circuit breaker pattern
  CircuitBreaker breaker = CircuitBreaker(
    failureThreshold: 3,
    resetTimeout: Duration(milliseconds: 1000),
  );

  for (int i = 0; i < 10; i++) {
    try {
      String result = await breaker.call(() => failingOperation());
      print('Circuit breaker result $i: $result');
    } catch (e) {
      print('Circuit breaker error $i: $e');
    }
    await Future.delayed(Duration(milliseconds: 200));
  }

  // Fallback pattern
  String fallbackResult = await withFallback(
    () => unreliableNetworkCall(),
    fallback: () => 'Cached data',
  );
  print('Fallback result: $fallbackResult');

  // Bulkhead pattern
  BulkheadExecutor executor = BulkheadExecutor(maxConcurrent: 2);

  List<Future<String>> futures = List.generate(
    5,
    (i) => executor.execute(() => slowOperation('Task $i')),
  );

  List<String> results = await Future.wait(futures);
  print('Bulkhead results: $results');
}

Future<String> unreliableNetworkCall() async {
  await Future.delayed(Duration(milliseconds: 100));
  if (Random().nextInt(3) == 0) {
    return 'Network data';
  } else {
    throw Exception('Network error');
  }
}

Future<String> retryOperation(
  Future<String> Function() operation, {
  int maxRetries = 3,
  Duration delay = const Duration(milliseconds: 100),
}) async {
  int attempts = 0;

  while (attempts < maxRetries) {
    try {
      return await operation();
    } catch (e) {
      attempts++;
      if (attempts >= maxRetries) {
        throw Exception('Operation failed after $maxRetries attempts: $e');
      }
      print('Attempt $attempts failed, retrying...');
      await Future.delayed(delay);
    }
  }

  throw Exception('This should never be reached');
}

class CircuitBreaker {
  final int failureThreshold;
  final Duration resetTimeout;

  int _failureCount = 0;
  DateTime? _lastFailureTime;
  bool _isOpen = false;

  CircuitBreaker({required this.failureThreshold, required this.resetTimeout});

  Future<T> call<T>(Future<T> Function() operation) async {
    if (_isOpen) {
      if (_lastFailureTime != null &&
          DateTime.now().difference(_lastFailureTime!) > resetTimeout) {
        _reset();
      } else {
        throw Exception('Circuit breaker is open');
      }
    }

    try {
      T result = await operation();
      _onSuccess();
      return result;
    } catch (e) {
      _onFailure();
      rethrow;
    }
  }

  void _onSuccess() {
    _failureCount = 0;
    _isOpen = false;
  }

  void _onFailure() {
    _failureCount++;
    _lastFailureTime = DateTime.now();

    if (_failureCount >= failureThreshold) {
      _isOpen = true;
    }
  }

  void _reset() {
    _failureCount = 0;
    _isOpen = false;
    _lastFailureTime = null;
  }
}

Future<String> failingOperation() async {
  await Future.delayed(Duration(milliseconds: 50));
  throw Exception('Operation always fails');
}

Future<T> withFallback<T>(
  Future<T> Function() primary, {
  required T Function() fallback,
}) async {
  try {
    return await primary();
  } catch (e) {
    print('Primary operation failed, using fallback: $e');
    return fallback();
  }
}

class BulkheadExecutor {
  final int maxConcurrent;
  int _running = 0;
  final Queue<Completer<void>> _queue = Queue<Completer<void>>();

  BulkheadExecutor({required this.maxConcurrent});

  Future<T> execute<T>(Future<T> Function() operation) async {
    while (_running >= maxConcurrent) {
      Completer<void> completer = Completer<void>();
      _queue.add(completer);
      await completer.future;
    }

    _running++;

    try {
      return await operation();
    } finally {
      _running--;
      if (_queue.isNotEmpty) {
        _queue.removeFirst().complete();
      }
    }
  }
}

Future<String> slowOperation(String name) async {
  await Future.delayed(Duration(milliseconds: 200));
  return 'Completed $name';
}

// 9. Logging and monitoring
void demonstrateLoggingAndMonitoring() {
  Logger logger = Logger('ErrorHandlingDemo');

  // Simple logging
  logger.info('Application started');
  logger.debug('Debug information');
  logger.warning('This is a warning');
  logger.error('An error occurred');

  // Error logging with context
  try {
    riskyOperationWithLogging();
  } catch (e, stackTrace) {
    logger.error('Operation failed', error: e, stackTrace: stackTrace);
  }

  // Structured logging
  logger.logStructured('user_action', {
    'user_id': '12345',
    'action': 'login',
    'timestamp': DateTime.now().toIso8601String(),
    'success': true,
  });

  // Error metrics
  ErrorMetrics metrics = ErrorMetrics();

  for (int i = 0; i < 10; i++) {
    try {
      if (Random().nextBool()) {
        throw Exception('Random error');
      }
      metrics.recordSuccess();
    } catch (e) {
      metrics.recordError(e.toString());
    }
  }

  print('Error metrics:');
  print('  Success count: ${metrics.successCount}');
  print('  Error count: ${metrics.errorCount}');
  print('  Error rate: ${metrics.errorRate.toStringAsFixed(2)}');
  print('  Most common error: ${metrics.mostCommonError}');
}

class Logger {
  final String name;

  Logger(this.name);

  void debug(String message) => _log('DEBUG', message);
  void info(String message) => _log('INFO', message);
  void warning(String message) => _log('WARNING', message);
  void error(String message, {Object? error, StackTrace? stackTrace}) {
    _log('ERROR', message);
    if (error != null) {
      print('  Error details: $error');
    }
    if (stackTrace != null) {
      print(
        '  Stack trace: ${stackTrace.toString().split('\n').take(3).join('\n')}',
      );
    }
  }

  void logStructured(String event, Map<String, dynamic> data) {
    print('[$name] STRUCTURED [$event]: $data');
  }

  void _log(String level, String message) {
    print('[$name] $level: $message');
  }
}

void riskyOperationWithLogging() {
  throw Exception('This operation always fails for demo purposes');
}

class ErrorMetrics {
  int _successCount = 0;
  int _errorCount = 0;
  final Map<String, int> _errorTypes = {};

  void recordSuccess() {
    _successCount++;
  }

  void recordError(String errorType) {
    _errorCount++;
    _errorTypes[errorType] = (_errorTypes[errorType] ?? 0) + 1;
  }

  int get successCount => _successCount;
  int get errorCount => _errorCount;
  int get totalCount => _successCount + _errorCount;

  double get errorRate => totalCount > 0 ? _errorCount / totalCount : 0.0;

  String? get mostCommonError {
    if (_errorTypes.isEmpty) return null;

    String mostCommon = _errorTypes.keys.first;
    int maxCount = _errorTypes[mostCommon]!;

    for (String errorType in _errorTypes.keys) {
      if (_errorTypes[errorType]! > maxCount) {
        mostCommon = errorType;
        maxCount = _errorTypes[errorType]!;
      }
    }

    return mostCommon;
  }
}

// 10. Best practices demonstration
void demonstrateBestPractices() {
  print('Error handling best practices:');
  print('1. Use specific exception types for different error conditions');
  print('2. Always include meaningful error messages');
  print('3. Handle errors at the appropriate level');
  print('4. Use finally blocks for cleanup code');
  print('5. Don\'t catch and ignore exceptions without good reason');
  print('6. Log errors with sufficient context');
  print('7. Consider error recovery strategies');
  print('8. Use custom exceptions for domain-specific errors');
  print('9. Test error scenarios as thoroughly as success scenarios');
  print('10. Monitor and measure error rates in production');

  // Example of good error handling
  demonstrateGoodErrorHandling();
}

void demonstrateGoodErrorHandling() {
  UserService userService = UserService();

  // Good error handling with specific exceptions and recovery
  try {
    User user = userService.createUser('john@example.com', 'John Doe');
    print('User created successfully: ${user.name}');
  } on ValidationException catch (e) {
    print('Validation failed: ${e.message} for field ${e.field}');
    // Could show user-friendly error message
  } on NetworkException catch (e) {
    print('Network error: ${e.message}');
    // Could retry or show offline mode
  } on BusinessLogicException catch (e) {
    print('Business rule violation: ${e.message} [${e.code}]');
    // Could guide user to correct action
  } catch (e, stackTrace) {
    print('Unexpected error: $e');
    // Log for debugging, show generic error to user
    Logger(
      'UserService',
    ).error('Unexpected error in createUser', error: e, stackTrace: stackTrace);
  }
}

class User {
  final String email;
  final String name;

  User(this.email, this.name);
}

class UserService {
  User createUser(String email, String name) {
    // Validation
    if (email.isEmpty || !email.contains('@')) {
      throw ValidationException('Invalid email format', 'email');
    }

    if (name.isEmpty) {
      throw ValidationException('Name cannot be empty', 'name');
    }

    // Simulate business logic check
    if (name.toLowerCase() == 'admin') {
      throw BusinessLogicException(
        'Username "admin" is reserved',
        'RESERVED_USERNAME',
        details: {'attempted_name': name},
      );
    }

    // Simulate network call
    if (Random().nextInt(10) == 0) {
      throw NetworkException('Failed to save user to database');
    }

    return User(email, name);
  }
}
