/// Lesson 17: Streams - Reactive Programming in Dart
///
/// This lesson covers:
/// - Understanding streams
/// - Single vs Broadcast streams
/// - Stream controllers
/// - Stream transformations
/// - Stream subscriptions
/// - Error handling in streams
/// - Async generators
/// - Stream patterns and best practices
library;

import 'dart:async';
import 'dart:math';

void main() async {
  print('=== Lesson 17: Streams ===\n');

  // 1. Basic streams
  print('1. Basic streams:');
  await demonstrateBasicStreams();
  print('---');

  // 2. Stream controllers
  print('2. Stream controllers:');
  await demonstrateStreamControllers();
  print('---');

  // 3. Stream transformations
  print('3. Stream transformations:');
  await demonstrateStreamTransformations();
  print('---');

  // 4. Broadcast streams
  print('4. Broadcast streams:');
  await demonstrateBroadcastStreams();
  print('---');

  // 5. Stream subscriptions
  print('5. Stream subscriptions:');
  await demonstrateStreamSubscriptions();
  print('---');

  // 6. Error handling in streams
  print('6. Error handling in streams:');
  await demonstrateStreamErrorHandling();
  print('---');

  // 7. Async generators
  print('7. Async generators:');
  await demonstrateAsyncGenerators();
  print('---');

  // 8. Stream patterns
  print('8. Stream patterns:');
  await demonstrateStreamPatterns();
  print('---');

  // 9. Real-world examples
  print('9. Real-world examples:');
  await demonstrateRealWorldExamples();
  print('---');

  // 10. Best practices
  print('10. Best practices:');
  demonstrateBestPractices();
  print('---');
}

// 1. Basic streams demonstration
Future<void> demonstrateBasicStreams() async {
  // Creating a simple stream
  Stream<int> numberStream = Stream.fromIterable([1, 2, 3, 4, 5]);

  print('Numbers from stream:');
  await for (int number in numberStream) {
    print('  $number');
  }

  // Stream from future
  Stream<String> futureStream = Stream.fromFuture(
    Future.delayed(Duration(milliseconds: 100), () => 'Hello from future'),
  );

  String result = await futureStream.first;
  print('Future stream result: $result');

  // Periodic stream
  Stream<DateTime> timeStream = Stream.periodic(
    Duration(milliseconds: 200),
    (count) => DateTime.now(),
  ).take(3);

  print('Time stream:');
  await for (DateTime time in timeStream) {
    print('  ${time.millisecondsSinceEpoch}');
  }
}

// 2. Stream controllers
Future<void> demonstrateStreamControllers() async {
  // Single subscription controller
  StreamController<String> controller = StreamController<String>();

  // Add data to stream
  controller.sink.add('First message');
  controller.sink.add('Second message');
  controller.sink.add('Third message');

  // Listen to stream
  print('Messages from controller:');
  controller.stream.listen((message) {
    print('  Received: $message');
  });

  // Add more data
  await Future.delayed(Duration(milliseconds: 100));
  controller.sink.add('Fourth message');

  // Close the stream
  await controller.close();

  // StreamController with error
  StreamController<int> errorController = StreamController<int>();

  errorController.stream.listen(
    (data) => print('  Data: $data'),
    onError: (error) => print('  Error: $error'),
    onDone: () => print('  Stream completed'),
  );

  errorController.sink.add(1);
  errorController.sink.add(2);
  errorController.sink.addError('Something went wrong');
  errorController.sink.add(3);
  await errorController.close();

  await Future.delayed(Duration(milliseconds: 100));
}

// 3. Stream transformations
Future<void> demonstrateStreamTransformations() async {
  Stream<int> numbers = Stream.fromIterable([1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);

  // Map transformation
  Stream<String> mapped = numbers.map((n) => 'Number: $n');
  print('Mapped stream:');
  await for (String item in mapped.take(3)) {
    print('  $item');
  }

  // Where (filter) transformation
  Stream<int> evens = Stream.fromIterable([
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
  ]).where((n) => n % 2 == 0);
  print('Even numbers:');
  await for (int even in evens) {
    print('  $even');
  }

  // Transform with StreamTransformer
  StreamTransformer<int, String> doubleAndFormat =
      StreamTransformer.fromHandlers(
        handleData: (int data, EventSink<String> sink) {
          sink.add('Doubled: ${data * 2}');
        },
        handleError: (error, stackTrace, EventSink<String> sink) {
          sink.addError('Error processing: $error');
        },
        handleDone: (EventSink<String> sink) {
          sink.close();
        },
      );

  Stream<String> transformed = Stream.fromIterable([
    1,
    2,
    3,
  ]).transform(doubleAndFormat);

  print('Transformed stream:');
  await for (String item in transformed) {
    print('  $item');
  }

  // Chaining transformations
  Stream<int> original = Stream.fromIterable([1, 2, 3, 4, 5, 6, 7, 8, 9, 10]);
  Stream<String> chained = original
      .where((n) => n % 2 == 0)
      .map((n) => n * n)
      .map((n) => 'Square: $n');

  print('Chained transformations:');
  await for (String item in chained) {
    print('  $item');
  }
}

// 4. Broadcast streams
Future<void> demonstrateBroadcastStreams() async {
  // Convert single subscription to broadcast
  StreamController<String> controller = StreamController<String>.broadcast();

  // Multiple listeners
  controller.stream.listen((data) => print('  Listener 1: $data'));
  controller.stream.listen((data) => print('  Listener 2: $data'));
  controller.stream.listen((data) => print('  Listener 3: $data'));

  // Add data
  controller.sink.add('Broadcast message 1');
  controller.sink.add('Broadcast message 2');

  await Future.delayed(Duration(milliseconds: 100));
  await controller.close();

  // Stream.asBroadcastStream()
  Stream<int> singleStream = Stream.fromIterable([1, 2, 3]);
  Stream<int> broadcastStream = singleStream.asBroadcastStream();

  print('Multiple listeners on broadcast stream:');
  broadcastStream.listen((data) => print('  Broadcast listener 1: $data'));
  broadcastStream.listen((data) => print('  Broadcast listener 2: $data'));

  await Future.delayed(Duration(milliseconds: 100));
}

// 5. Stream subscriptions
Future<void> demonstrateStreamSubscriptions() async {
  StreamController<int> controller = StreamController<int>();

  // Subscription with full control
  StreamSubscription<int> subscription = controller.stream.listen(
    (data) => print('  Received: $data'),
    onError: (error) => print('  Error: $error'),
    onDone: () => print('  Stream finished'),
  );

  // Add data
  controller.sink.add(1);
  controller.sink.add(2);

  // Pause subscription
  subscription.pause();
  print('Subscription paused');

  controller.sink.add(3); // This won't be received immediately

  // Resume after delay
  await Future.delayed(Duration(milliseconds: 200));
  subscription.resume();
  print('Subscription resumed');

  controller.sink.add(4);

  // Cancel subscription
  await Future.delayed(Duration(milliseconds: 100));
  await subscription.cancel();
  print('Subscription cancelled');

  controller.sink.add(5); // This won't be received
  await controller.close();
}

// 6. Error handling in streams
Future<void> demonstrateStreamErrorHandling() async {
  StreamController<int> controller = StreamController<int>();

  // Handle errors in listen
  controller.stream.listen(
    (data) => print('  Data: $data'),
    onError: (error) => print('  Caught error: $error'),
  );

  controller.sink.add(1);
  controller.sink.addError('First error');
  controller.sink.add(2);
  controller.sink.addError('Second error');

  await Future.delayed(Duration(milliseconds: 100));
  await controller.close();

  // Handle errors with handleError
  Stream<int> errorStream = Stream.fromIterable([1, 2, 3]).map((n) {
    if (n == 2) throw Exception('Error at $n');
    return n * 2;
  });

  Stream<int> handledStream = errorStream.handleError(
    (error) => print('  Handled error: $error'),
  );

  print('Stream with error handling:');
  try {
    await for (int value in handledStream) {
      print('  Value: $value');
    }
  } catch (e) {
    print('  Unhandled error: $e');
  }
}

// 7. Async generators
Future<void> demonstrateAsyncGenerators() async {
  print('Timer stream (async generator):');
  await for (String message in timerMessages().take(3)) {
    print('  $message');
  }

  print('File processing simulation:');
  await for (String result in processFiles([
    'file1.txt',
    'file2.txt',
    'file3.txt',
  ])) {
    print('  $result');
  }

  print('Infinite stream with conditions:');
  Stream<int> conditionalStream = generateConditionalNumbers();
  await for (int number in conditionalStream.take(5)) {
    print('  Generated: $number');
  }
}

Stream<String> timerMessages() async* {
  int count = 0;
  while (true) {
    await Future.delayed(Duration(milliseconds: 200));
    yield 'Timer message ${++count}';
  }
}

Stream<String> processFiles(List<String> files) async* {
  for (String file in files) {
    await Future.delayed(Duration(milliseconds: 100)); // Simulate processing
    yield 'Processed: $file';
  }
}

Stream<int> generateConditionalNumbers() async* {
  Random random = Random();
  int count = 0;

  while (count < 10) {
    await Future.delayed(Duration(milliseconds: 100));
    int number = random.nextInt(100);

    if (number > 50) {
      yield number;
      count++;
    }
  }
}

// 8. Stream patterns
Future<void> demonstrateStreamPatterns() async {
  // Pattern 1: Debouncing
  print('Debounced stream:');
  Stream<String> searchTerms =
      Stream.fromIterable(['a', 'ap', 'app', 'appl', 'apple']).asyncMap((
        term,
      ) async {
        await Future.delayed(Duration(milliseconds: 50));
        return term;
      });

  Stream<String> debouncedSearch = debounce(
    searchTerms,
    Duration(milliseconds: 100),
  );
  await for (String term in debouncedSearch) {
    print('  Search: $term');
  }

  // Pattern 2: Throttling
  print('Throttled stream:');
  Stream<int> rapidNumbers = Stream.periodic(
    Duration(milliseconds: 50),
    (i) => i,
  ).take(10);
  Stream<int> throttledNumbers = throttle(
    rapidNumbers,
    Duration(milliseconds: 200),
  );

  await for (int number in throttledNumbers) {
    print('  Throttled: $number');
  }

  // Pattern 3: Combining streams
  print('Combined streams:');
  Stream<int> stream1 = Stream.periodic(
    Duration(milliseconds: 100),
    (i) => i,
  ).take(3);
  Stream<String> stream2 = Stream.periodic(
    Duration(milliseconds: 150),
    (i) => 'Msg$i',
  ).take(3);

  Stream<String> combined = combineStreams(stream1, stream2);
  await for (String result in combined) {
    print('  Combined: $result');
  }
}

Stream<T> debounce<T>(Stream<T> source, Duration duration) {
  StreamController<T> controller = StreamController<T>();
  Timer? timer;

  source.listen(
    (data) {
      timer?.cancel();
      timer = Timer(duration, () {
        controller.sink.add(data);
      });
    },
    onError: controller.sink.addError,
    onDone: () {
      timer?.cancel();
      controller.close();
    },
  );

  return controller.stream;
}

Stream<T> throttle<T>(Stream<T> source, Duration duration) {
  StreamController<T> controller = StreamController<T>();
  bool canEmit = true;

  source.listen(
    (data) {
      if (canEmit) {
        controller.sink.add(data);
        canEmit = false;
        Timer(duration, () => canEmit = true);
      }
    },
    onError: controller.sink.addError,
    onDone: controller.close,
  );

  return controller.stream;
}

Stream<String> combineStreams(
  Stream<int> intStream,
  Stream<String> stringStream,
) async* {
  await for (int value in intStream) {
    yield 'Int: $value';
  }

  await for (String value in stringStream) {
    yield 'String: $value';
  }
}

// 9. Real-world examples
Future<void> demonstrateRealWorldExamples() async {
  // Example 1: Chat system
  ChatSystem chatSystem = ChatSystem();

  chatSystem.messageStream.listen((message) {
    print('  [${message.timestamp}] ${message.user}: ${message.content}');
  });

  chatSystem.sendMessage('Alice', 'Hello everyone!');
  chatSystem.sendMessage('Bob', 'Hi Alice!');
  chatSystem.sendMessage('Charlie', 'Good morning!');

  await Future.delayed(Duration(milliseconds: 200));
  chatSystem.close();

  // Example 2: Sensor data processor
  print('Sensor data processing:');
  SensorDataProcessor processor = SensorDataProcessor();

  processor.processedDataStream.listen((data) {
    print('  Processed sensor data: ${data.value} (${data.status})');
  });

  // Simulate sensor readings
  for (int i = 0; i < 5; i++) {
    processor.addRawReading(Random().nextDouble() * 100);
    await Future.delayed(Duration(milliseconds: 100));
  }

  processor.close();
}

class ChatMessage {
  final String user;
  final String content;
  final DateTime timestamp;

  ChatMessage(this.user, this.content) : timestamp = DateTime.now();
}

class ChatSystem {
  final StreamController<ChatMessage> _controller =
      StreamController<ChatMessage>.broadcast();

  Stream<ChatMessage> get messageStream => _controller.stream;

  void sendMessage(String user, String content) {
    _controller.sink.add(ChatMessage(user, content));
  }

  void close() {
    _controller.close();
  }
}

class SensorData {
  final double value;
  final String status;
  final DateTime timestamp;

  SensorData(this.value, this.status) : timestamp = DateTime.now();
}

class SensorDataProcessor {
  final StreamController<double> _rawController = StreamController<double>();
  final StreamController<SensorData> _processedController =
      StreamController<SensorData>();

  SensorDataProcessor() {
    _rawController.stream
        .map(_processReading)
        .listen(_processedController.sink.add);
  }

  Stream<SensorData> get processedDataStream => _processedController.stream;

  void addRawReading(double value) {
    _rawController.sink.add(value);
  }

  SensorData _processReading(double rawValue) {
    String status;
    if (rawValue < 20) {
      status = 'LOW';
    } else if (rawValue > 80) {
      status = 'HIGH';
    } else {
      status = 'NORMAL';
    }

    return SensorData(rawValue, status);
  }

  void close() {
    _rawController.close();
    _processedController.close();
  }
}

// 10. Best practices
void demonstrateBestPractices() {
  print('Stream best practices:');
  print('1. Always close StreamControllers to prevent memory leaks');
  print('2. Use broadcast streams for multiple listeners');
  print('3. Handle errors appropriately in stream subscriptions');
  print('4. Cancel subscriptions when no longer needed');
  print('5. Use async generators for simple stream creation');
  print('6. Consider using StreamTransformers for complex transformations');
  print('7. Be careful with infinite streams - always use take() or similar');
  print('8. Use appropriate patterns like debouncing and throttling');
  print('9. Prefer async/await over nested then() calls');
  print('10. Test stream behavior thoroughly, including error cases');
}
