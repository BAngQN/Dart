/// Lesson 16: Async/Await - Asynchronous Programming in Dart
///
/// This lesson covers:
/// - Understanding async/await
/// - Futures and Promises
/// - Asynchronous functions
/// - Error handling in async code
/// - Parallel vs Sequential execution
/// - Future.wait and Future.forEach
/// - Timeouts and cancellation
/// - Real-world async patterns
library;

import 'dart:async';
import 'dart:math';

void main() async {
  print('=== Lesson 16: Async/Await ===\n');

  // 1. Basic async/await
  print('1. Basic async/await:');
  await demonstrateBasicAsync();
  print('---');

  // 2. Working with Futures
  print('2. Working with Futures:');
  await demonstrateFutures();
  print('---');

  // 3. Error handling in async code
  print('3. Error handling in async code:');
  await demonstrateAsyncErrorHandling();
  print('---');

  // 4. Parallel vs Sequential execution
  print('4. Parallel vs Sequential execution:');
  await demonstrateParallelVsSequential();
  print('---');

  // 5. Future.wait for parallel operations
  print('5. Future.wait for parallel operations:');
  await demonstrateFutureWait();
  print('---');

  // 6. Timeouts and cancellation
  print('6. Timeouts and cancellation:');
  await demonstrateTimeouts();
  print('---');

  // 7. Async generators
  print('7. Async generators:');
  await demonstrateAsyncGenerators();
  print('---');

  // 8. Completer class
  print('8. Completer class:');
  await demonstrateCompleter();
  print('---');

  // 9. Real-world HTTP example
  print('9. Real-world HTTP example:');
  await demonstrateHttpExample();
  print('---');

  // 10. Best practices and patterns
  print('10. Best practices and patterns:');
  await demonstrateBestPractices();
  print('---');
}

// 1. Basic async/await demonstration
Future<void> demonstrateBasicAsync() async {
  print('Before async operation');

  String result = await fetchData();
  print('Result: $result');

  print('After async operation');
}

Future<String> fetchData() async {
  print('  Fetching data...');
  await Future.delayed(Duration(milliseconds: 500));
  return 'Data retrieved successfully';
}

// 2. Working with Futures
Future<void> demonstrateFutures() async {
  // Creating futures
  Future<int> future1 = Future.value(42);
  Future<String> future2 = Future.delayed(
    Duration(milliseconds: 100),
    () => 'Hello',
  );

  print('Future value: ${await future1}');
  print('Delayed future: ${await future2}');

  // Chaining futures
  String chainResult = await fetchData()
      .then((data) => data.toUpperCase())
      .then((upperData) => 'Processed: $upperData');
  print('Chain result: $chainResult');

  // Future microtasks
  Future.microtask(() => print('Microtask executed'));
  print('After microtask scheduled');
}

// 3. Error handling in async code
Future<void> demonstrateAsyncErrorHandling() async {
  // Try-catch with async/await
  try {
    await riskyOperation();
  } catch (e) {
    print('Caught error: $e');
  }

  // Future.catchError
  await riskyOperation().catchError((error) {
    print('Caught with catchError: $error');
    return 'Error handled'; // Return a String value
  });

  // Multiple error types
  try {
    await complexRiskyOperation();
  } on TimeoutException catch (e) {
    print('Timeout error: $e');
  } on StateError catch (e) {
    print('State error: $e');
  } catch (e) {
    print('Other error: $e');
  }
}

Future<String> riskyOperation() async {
  await Future.delayed(Duration(milliseconds: 100));
  throw Exception('Something went wrong!');
}

Future<String> complexRiskyOperation() async {
  final random = Random();
  int choice = random.nextInt(3);

  switch (choice) {
    case 0:
      throw TimeoutException('Operation timed out', Duration(seconds: 5));
    case 1:
      throw StateError('Invalid state');
    default:
      return 'Success';
  }
}

// 4. Parallel vs Sequential execution
Future<void> demonstrateParallelVsSequential() async {
  Stopwatch stopwatch = Stopwatch();

  // Sequential execution
  stopwatch.start();
  await slowOperation('A');
  await slowOperation('B');
  await slowOperation('C');
  stopwatch.stop();
  print('Sequential time: ${stopwatch.elapsedMilliseconds}ms');

  // Parallel execution
  stopwatch.reset();
  stopwatch.start();
  List<Future<String>> futures = [
    slowOperation('X'),
    slowOperation('Y'),
    slowOperation('Z'),
  ];
  List<String> results = await Future.wait(futures);
  stopwatch.stop();
  print('Parallel time: ${stopwatch.elapsedMilliseconds}ms');
  print('Parallel results: $results');
}

Future<String> slowOperation(String name) async {
  print('  Starting operation $name');
  await Future.delayed(Duration(milliseconds: 200));
  print('  Completed operation $name');
  return 'Result $name';
}

// 5. Future.wait for parallel operations
Future<void> demonstrateFutureWait() async {
  // Wait for all futures
  List<Future<int>> numberFutures = [
    computeNumber(1),
    computeNumber(2),
    computeNumber(3),
  ];

  List<int> numbers = await Future.wait(numberFutures);
  print('All numbers: $numbers');

  // Wait with error handling
  List<Future<String>> mixedFutures = [
    Future.value('Success 1'),
    Future.error('Error occurred'),
    Future.value('Success 2'),
  ];

  try {
    List<String> results = await Future.wait(mixedFutures);
    print('All results: $results');
  } catch (e) {
    print('Error in Future.wait: $e');
  }

  // Wait with eagerError: false
  List<dynamic> mixedResults = await Future.wait(
    mixedFutures.map((f) => f.catchError((e) => 'Error: $e')),
  );
  print('Mixed results: $mixedResults');
}

Future<int> computeNumber(int input) async {
  await Future.delayed(Duration(milliseconds: 100));
  return input * input;
}

// 6. Timeouts and cancellation
Future<void> demonstrateTimeouts() async {
  // Timeout with Future.timeout
  try {
    String result = await verySlowOperation().timeout(
      Duration(milliseconds: 300),
    );
    print('Result: $result');
  } on TimeoutException {
    print('Operation timed out');
  }

  // Timeout with Future.any
  String raceResult = await Future.any([
    verySlowOperation(),
    Future.delayed(Duration(milliseconds: 200), () => 'Timeout result'),
  ]);
  print('Race result: $raceResult');

  // Manual cancellation example
  bool isCancelled = false;
  Future<String?> cancellableTask = () async {
    await Future.delayed(Duration(milliseconds: 50));
    if (isCancelled) return null;
    return await verySlowOperation();
  }();

  Timer(Duration(milliseconds: 100), () {
    isCancelled = true;
    print('Operation cancelled');
  });

  try {
    String? result = await cancellableTask;
    if (result != null) {
      print('Cancellable result: $result');
    } else {
      print('Operation was cancelled');
    }
  } catch (e) {
    print('Operation failed: $e');
  }
}

Future<String> verySlowOperation() async {
  await Future.delayed(Duration(seconds: 1));
  return 'Slow operation completed';
}

// 7. Async generators
Future<void> demonstrateAsyncGenerators() async {
  print('Processing async stream:');
  await for (int value in generateAsyncNumbers()) {
    print('  Received: $value');
  }

  print('Using async generator with manual control:');
  Stream<String> messages = generateAsyncMessages();
  StreamSubscription<String> subscription = messages.listen(
    (message) => print('  Message: $message'),
    onDone: () => print('  Stream completed'),
  );

  await Future.delayed(Duration(milliseconds: 1500));
  subscription.cancel();
}

Stream<int> generateAsyncNumbers() async* {
  for (int i = 1; i <= 3; i++) {
    await Future.delayed(Duration(milliseconds: 200));
    yield i;
  }
}

Stream<String> generateAsyncMessages() async* {
  int count = 0;
  while (true) {
    await Future.delayed(Duration(milliseconds: 300));
    yield 'Message ${++count}';
    if (count >= 5) break;
  }
}

// 8. Completer class
Future<void> demonstrateCompleter() async {
  Completer<String> completer = Completer<String>();

  // Schedule completion after delay
  Timer(Duration(milliseconds: 500), () {
    completer.complete('Completer result');
  });

  print('Waiting for completer...');
  String result = await completer.future;
  print('Completer result: $result');

  // Error completer
  Completer<int> errorCompleter = Completer<int>();
  Timer(Duration(milliseconds: 200), () {
    errorCompleter.completeError('Completer error');
  });

  try {
    await errorCompleter.future;
  } catch (e) {
    print('Completer error caught: $e');
  }
}

// 9. Real-world HTTP example (simulated)
Future<void> demonstrateHttpExample() async {
  // Simulated API client
  ApiClient client = ApiClient();

  try {
    User user = await client.fetchUser(123);
    print('User: ${user.name} (${user.email})');

    List<Post> posts = await client.fetchUserPosts(user.id);
    print('Posts: ${posts.length} posts found');

    // Parallel requests
    List<Future<dynamic>> parallelRequests = [
      client.fetchUser(456),
      client.fetchUserPosts(123),
      client.fetchComments(1),
    ];

    List<dynamic> results = await Future.wait(parallelRequests);
    print('Parallel requests completed: ${results.length} results');
  } catch (e) {
    print('API error: $e');
  }
}

class User {
  final int id;
  final String name;
  final String email;

  User(this.id, this.name, this.email);
}

class Post {
  final int id;
  final String title;
  final String content;

  Post(this.id, this.title, this.content);
}

class ApiClient {
  Future<User> fetchUser(int id) async {
    await Future.delayed(Duration(milliseconds: 200)); // Simulate network delay
    return User(id, 'User $id', 'user$id@example.com');
  }

  Future<List<Post>> fetchUserPosts(int userId) async {
    await Future.delayed(Duration(milliseconds: 300));
    return List.generate(3, (i) => Post(i, 'Post $i', 'Content $i'));
  }

  Future<List<String>> fetchComments(int postId) async {
    await Future.delayed(Duration(milliseconds: 150));
    return ['Comment 1', 'Comment 2'];
  }
}

// 10. Best practices and patterns
Future<void> demonstrateBestPractices() async {
  print('Best practices for async/await:');

  // 1. Use async/await for readability
  print('1. Prefer async/await over then() chains');

  // 2. Handle errors appropriately
  print('2. Always handle errors in async code');

  // 3. Use Future.wait for parallel operations
  print('3. Use Future.wait for parallel operations');

  // 4. Avoid blocking the main isolate
  print('4. Keep async operations lightweight');

  // 5. Use proper error types
  print('5. Use specific error types for better handling');

  // Example of good async pattern
  await demonstrateGoodAsyncPattern();
}

Future<String> demonstrateGoodAsyncPattern() async {
  try {
    // Validate input (example condition)
    // if (someCondition) throw ArgumentError('Invalid input');

    // Perform async operation with timeout
    String result = await performAsyncOperation().timeout(Duration(seconds: 5));

    // Process result
    return processResult(result);
  } on TimeoutException {
    print('  Operation timed out - using fallback');
    return 'Fallback result';
  } on ArgumentError catch (e) {
    print('  Invalid argument: $e');
    rethrow;
  } catch (e) {
    print('  Unexpected error: $e');
    return 'Error result';
  }
}

Future<String> performAsyncOperation() async {
  await Future.delayed(Duration(milliseconds: 100));
  return 'Async operation result';
}

String processResult(String input) {
  return 'Processed: $input';
}
