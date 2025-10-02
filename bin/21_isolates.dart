/// Lesson 21: Isolates - Concurrent Programming in Dart
///
/// This lesson covers:
/// - Understanding isolates and concurrency
/// - Creating and spawning isolates
/// - Communication between isolates
/// - Sending and receiving messages
/// - Heavy computation in isolates
/// - Isolate pools and management
/// - Error handling in isolates
/// - Platform differences
/// - Performance considerations
/// - Best practices
library;

import 'dart:async';
import 'dart:isolate';
import 'dart:math';

void main() async {
  print('=== Lesson 21: Isolates ===\n');

  // 1. Basic isolate concepts
  print('1. Basic isolate concepts:');
  await demonstrateBasicIsolates();
  print('---');

  // 2. Creating and spawning isolates
  print('2. Creating and spawning isolates:');
  await demonstrateSpawningIsolates();
  print('---');

  // 3. Communication between isolates
  print('3. Communication between isolates:');
  await demonstrateCommunication();
  print('---');

  // 4. Heavy computation in isolates
  print('4. Heavy computation in isolates:');
  await demonstrateHeavyComputation();
  print('---');

  // 5. Bi-directional communication
  print('5. Bi-directional communication:');
  await demonstrateBidirectionalCommunication();
  print('---');

  // 6. Isolate pools
  print('6. Isolate pools:');
  await demonstrateIsolatePool();
  print('---');

  // 7. Error handling in isolates
  print('7. Error handling in isolates:');
  await demonstrateErrorHandling();
  print('---');

  // 8. Compute function (Flutter-style)
  print('8. Compute function (Flutter-style):');
  await demonstrateComputeFunction();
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

// 1. Basic isolate concepts
Future<void> demonstrateBasicIsolates() async {
  print('Main isolate: ${Isolate.current.debugName}');
  print('Available processors: ${await getProcessorCount()}');

  // Simple isolate that prints and exits
  await Isolate.spawn(simpleIsolateEntry, 'Hello from isolate!');

  // Give some time for the isolate to complete
  await Future.delayed(Duration(milliseconds: 100));

  print('Isolates are independent execution contexts');
  print('They have their own memory heap');
  print('They communicate through message passing');
}

// Entry point for simple isolate
void simpleIsolateEntry(String message) {
  print('Isolate received: $message');
  print('Isolate ID: ${Isolate.current.debugName}');
}

Future<int> getProcessorCount() async {
  // Simulate getting processor count
  return 4; // Typically you'd use Platform.numberOfProcessors
}

// 2. Creating and spawning isolates
Future<void> demonstrateSpawningIsolates() async {
  // Spawn isolate with different entry points
  await Isolate.spawn(counterIsolate, 5);
  await Isolate.spawn(mathIsolate, 10);

  // Spawn isolate with URI (for larger applications)
  // This would be used for separate Dart files
  print('Isolates can be spawned from different entry points');

  await Future.delayed(Duration(milliseconds: 200));
}

void counterIsolate(int count) {
  for (int i = 1; i <= count; i++) {
    print('Counter isolate: $i');
  }
}

void mathIsolate(int number) {
  int factorial = 1;
  for (int i = 1; i <= number; i++) {
    factorial *= i;
  }
  print('Math isolate: $number! = $factorial');
}

// 3. Communication between isolates
Future<void> demonstrateCommunication() async {
  // Create a receive port for the main isolate
  ReceivePort mainReceivePort = ReceivePort();

  // Spawn isolate and pass the send port
  await Isolate.spawn(communicatingIsolate, mainReceivePort.sendPort);

  // Listen for messages from the isolate
  print('Waiting for messages from isolate...');

  int messageCount = 0;
  await for (var message in mainReceivePort) {
    print('Main isolate received: $message');
    messageCount++;

    if (messageCount >= 3) {
      mainReceivePort.close();
      break;
    }
  }
}

void communicatingIsolate(SendPort mainSendPort) {
  // Send messages back to main isolate
  mainSendPort.send('Hello from isolate!');
  mainSendPort.send('Message 2');
  mainSendPort.send('Final message');
}

// 4. Heavy computation in isolates
Future<void> demonstrateHeavyComputation() async {
  print('Starting heavy computation...');

  Stopwatch stopwatch = Stopwatch()..start();

  // This would block the main isolate
  // int result = heavyComputation(1000000);

  // Instead, run in separate isolate
  ReceivePort receivePort = ReceivePort();
  await Isolate.spawn(heavyComputationIsolate, {
    'sendPort': receivePort.sendPort,
    'iterations': 1000000,
  });

  // Wait for result
  int result = await receivePort.first as int;
  stopwatch.stop();

  print('Heavy computation result: $result');
  print('Time taken: ${stopwatch.elapsedMilliseconds}ms');
  print('Main isolate remained responsive during computation');
}

void heavyComputationIsolate(Map<String, dynamic> args) {
  SendPort sendPort = args['sendPort'];
  int iterations = args['iterations'];

  // Simulate heavy computation
  int result = 0;
  for (int i = 0; i < iterations; i++) {
    result += (i * i) % 1000;
  }

  sendPort.send(result);
}

// 5. Bi-directional communication
Future<void> demonstrateBidirectionalCommunication() async {
  // Create ports for bi-directional communication
  ReceivePort mainReceivePort = ReceivePort();

  await Isolate.spawn(bidirectionalIsolate, mainReceivePort.sendPort);

  // Wait for the isolate's send port
  SendPort isolateSendPort = await mainReceivePort.first as SendPort;

  // Now we can send messages to the isolate
  isolateSendPort.send('Request 1: Calculate 5!');
  isolateSendPort.send('Request 2: Calculate 7!');
  isolateSendPort.send('STOP');

  // Listen for responses
  await for (var message in mainReceivePort) {
    if (message == 'DONE') {
      mainReceivePort.close();
      break;
    }
    print('Main received response: $message');
  }
}

void bidirectionalIsolate(SendPort mainSendPort) {
  // Create receive port for this isolate
  ReceivePort isolateReceivePort = ReceivePort();

  // Send our send port to main isolate
  mainSendPort.send(isolateReceivePort.sendPort);

  // Listen for messages from main isolate
  isolateReceivePort.listen((message) {
    if (message == 'STOP') {
      mainSendPort.send('DONE');
      isolateReceivePort.close();
      return;
    }

    // Process request
    if (message.toString().contains('Calculate')) {
      String numStr = message.toString().split(' ')[2].replaceAll('!', '');
      int num = int.parse(numStr);
      int result = factorial(num);
      mainSendPort.send('Result: $num! = $result');
    }
  });
}

int factorial(int n) {
  if (n <= 1) return 1;
  return n * factorial(n - 1);
}

// 6. Isolate pool demonstration
Future<void> demonstrateIsolatePool() async {
  IsolatePool pool = IsolatePool(size: 3);
  await pool.initialize();

  print('Created isolate pool with 3 workers');

  // Submit multiple tasks
  List<Future<int>> futures = [];
  for (int i = 1; i <= 10; i++) {
    futures.add(pool.execute('fibonacci', i * 5));
  }

  List<int> results = await Future.wait(futures);
  print('Fibonacci results: $results');

  await pool.close();
}

class IsolatePool {
  final int size;
  final List<IsolateWorker> _workers = [];
  int _nextWorker = 0;

  IsolatePool({required this.size});

  Future<void> initialize() async {
    for (int i = 0; i < size; i++) {
      IsolateWorker worker = IsolateWorker(id: i);
      await worker.initialize();
      _workers.add(worker);
    }
  }

  Future<T> execute<T>(String operation, dynamic data) async {
    IsolateWorker worker = _workers[_nextWorker];
    _nextWorker = (_nextWorker + 1) % size;

    return await worker.execute<T>(operation, data);
  }

  Future<void> close() async {
    for (IsolateWorker worker in _workers) {
      await worker.close();
    }
    _workers.clear();
  }
}

class IsolateWorker {
  final int id;
  late Isolate _isolate;
  late SendPort _sendPort;
  late ReceivePort _receivePort;
  final Map<int, Completer> _pendingRequests = {};
  int _nextRequestId = 0;

  IsolateWorker({required this.id});

  Future<void> initialize() async {
    _receivePort = ReceivePort();

    await Isolate.spawn(_workerEntryPoint, _receivePort.sendPort);

    _sendPort = await _receivePort.first as SendPort;

    // Listen for responses
    _receivePort.listen((message) {
      if (message is Map && message.containsKey('requestId')) {
        int requestId = message['requestId'];
        Completer? completer = _pendingRequests.remove(requestId);

        if (message.containsKey('error')) {
          completer?.completeError(message['error']);
        } else {
          completer?.complete(message['result']);
        }
      }
    });
  }

  Future<T> execute<T>(String operation, dynamic data) async {
    int requestId = _nextRequestId++;
    Completer<T> completer = Completer<T>();
    _pendingRequests[requestId] = completer;

    _sendPort.send({
      'requestId': requestId,
      'operation': operation,
      'data': data,
    });

    return completer.future;
  }

  Future<void> close() async {
    _sendPort.send({'operation': 'STOP'});
    _receivePort.close();
    _isolate.kill();
  }

  static void _workerEntryPoint(SendPort mainSendPort) {
    ReceivePort workerReceivePort = ReceivePort();
    mainSendPort.send(workerReceivePort.sendPort);

    workerReceivePort.listen((message) {
      if (message is Map) {
        if (message['operation'] == 'STOP') {
          workerReceivePort.close();
          return;
        }

        int requestId = message['requestId'];
        String operation = message['operation'];
        dynamic data = message['data'];

        try {
          dynamic result = _executeOperation(operation, data);
          mainSendPort.send({'requestId': requestId, 'result': result});
        } catch (e) {
          mainSendPort.send({'requestId': requestId, 'error': e.toString()});
        }
      }
    });
  }

  static dynamic _executeOperation(String operation, dynamic data) {
    switch (operation) {
      case 'fibonacci':
        return _fibonacci(data as int);
      case 'factorial':
        return factorial(data as int);
      case 'prime':
        return _isPrime(data as int);
      default:
        throw ArgumentError('Unknown operation: $operation');
    }
  }

  static int _fibonacci(int n) {
    if (n <= 1) return n;
    return _fibonacci(n - 1) + _fibonacci(n - 2);
  }

  static bool _isPrime(int n) {
    if (n < 2) return false;
    for (int i = 2; i * i <= n; i++) {
      if (n % i == 0) return false;
    }
    return true;
  }
}

// 7. Error handling in isolates
Future<void> demonstrateErrorHandling() async {
  // Handle isolate errors
  ReceivePort receivePort = ReceivePort();
  ReceivePort errorPort = ReceivePort();

  try {
    await Isolate.spawn(
      errorProneIsolate,
      receivePort.sendPort,
      onError: errorPort.sendPort,
    );

    // Listen for both results and errors
    bool completed = false;

    receivePort.listen((message) {
      print('Received: $message');
      if (!completed) {
        completed = true;
        receivePort.close();
        errorPort.close();
      }
    });

    errorPort.listen((error) {
      print('Isolate error: $error');
      if (!completed) {
        completed = true;
        receivePort.close();
        errorPort.close();
      }
    });

    // Wait for completion
    await Future.delayed(Duration(milliseconds: 500));
  } catch (e) {
    print('Failed to spawn isolate: $e');
  }
}

void errorProneIsolate(SendPort sendPort) {
  try {
    // Simulate some work
    int result = 100 ~/ Random().nextInt(2); // Might divide by zero
    sendPort.send('Result: $result');
  } catch (e) {
    sendPort.send('Error in isolate: $e');
  }
}

// 8. Compute function (Flutter-style)
Future<void> demonstrateComputeFunction() async {
  print('Using compute-style function...');

  // Simulate Flutter's compute function
  int result = await compute(fibonacciCompute, 35);
  print('Fibonacci(35) = $result');

  // Multiple compute operations
  List<Future<int>> futures = [
    compute(fibonacciCompute, 30),
    compute(fibonacciCompute, 32),
    compute(fibonacciCompute, 34),
  ];

  List<int> results = await Future.wait(futures);
  print('Multiple fibonacci results: $results');
}

Future<R> compute<Q, R>(R Function(Q) callback, Q message) async {
  ReceivePort receivePort = ReceivePort();

  await Isolate.spawn(_computeIsolateEntryPoint<Q, R>, {
    'callback': callback,
    'message': message,
    'sendPort': receivePort.sendPort,
  });

  return await receivePort.first as R;
}

void _computeIsolateEntryPoint<Q, R>(Map<String, dynamic> args) {
  R Function(Q) callback = args['callback'];
  Q message = args['message'];
  SendPort sendPort = args['sendPort'];

  try {
    R result = callback(message);
    sendPort.send(result);
  } catch (e) {
    sendPort.send(e);
  }
}

int fibonacciCompute(int n) {
  if (n <= 1) return n;
  return fibonacciCompute(n - 1) + fibonacciCompute(n - 2);
}

// 9. Real-world examples
Future<void> demonstrateRealWorldExamples() async {
  // Example 1: Image processing simulation
  print('Image processing example:');
  ImageProcessor processor = ImageProcessor();
  await processor.initialize();

  List<String> images = ['image1.jpg', 'image2.jpg', 'image3.jpg'];
  List<String> processedImages = await processor.processImages(images);
  print('Processed images: $processedImages');

  await processor.close();

  // Example 2: Data analysis
  print('Data analysis example:');
  DataAnalyzer analyzer = DataAnalyzer();
  await analyzer.initialize();

  List<double> data = List.generate(1000, (i) => Random().nextDouble() * 100);
  AnalysisResult result = await analyzer.analyzeData(data);
  print('Analysis result: ${result.toString()}');

  await analyzer.close();
}

class ImageProcessor {
  late IsolatePool _pool;

  Future<void> initialize() async {
    _pool = IsolatePool(size: 2);
    await _pool.initialize();
  }

  Future<List<String>> processImages(List<String> imagePaths) async {
    List<Future<String>> futures = imagePaths
        .map((path) => _pool.execute<String>('processImage', path))
        .toList();

    return await Future.wait(futures);
  }

  Future<void> close() async {
    await _pool.close();
  }
}

class DataAnalyzer {
  late IsolateWorker _worker;

  Future<void> initialize() async {
    _worker = IsolateWorker(id: 0);
    await _worker.initialize();
  }

  Future<AnalysisResult> analyzeData(List<double> data) async {
    Map<String, dynamic> result = await _worker.execute('analyze', data);
    return AnalysisResult.fromMap(result);
  }

  Future<void> close() async {
    await _worker.close();
  }
}

class AnalysisResult {
  final double mean;
  final double median;
  final double stdDev;
  final double min;
  final double max;

  AnalysisResult({
    required this.mean,
    required this.median,
    required this.stdDev,
    required this.min,
    required this.max,
  });

  factory AnalysisResult.fromMap(Map<String, dynamic> map) {
    return AnalysisResult(
      mean: map['mean'],
      median: map['median'],
      stdDev: map['stdDev'],
      min: map['min'],
      max: map['max'],
    );
  }

  @override
  String toString() {
    return 'AnalysisResult(mean: ${mean.toStringAsFixed(2)}, '
        'median: ${median.toStringAsFixed(2)}, '
        'stdDev: ${stdDev.toStringAsFixed(2)}, '
        'min: ${min.toStringAsFixed(2)}, '
        'max: ${max.toStringAsFixed(2)})';
  }
}

// 10. Best practices
void demonstrateBestPractices() {
  print('Isolate best practices:');
  print('1. Use isolates for CPU-intensive tasks');
  print('2. Keep isolate communication minimal');
  print('3. Serialize data appropriately for message passing');
  print('4. Handle isolate errors gracefully');
  print('5. Use isolate pools for multiple concurrent tasks');
  print('6. Clean up resources when isolates are no longer needed');
  print('7. Consider the overhead of isolate creation');
  print('8. Use compute() function for simple one-off computations');
  print('9. Monitor isolate performance and resource usage');
  print('10. Test isolate code thoroughly for race conditions');

  print('\nWhen to use isolates:');
  print('- Heavy mathematical computations');
  print('- Image/video processing');
  print('- Large data parsing (JSON, CSV)');
  print('- Cryptographic operations');
  print('- File I/O operations');

  print('\nWhen NOT to use isolates:');
  print('- Simple operations that complete quickly');
  print('- Operations that require frequent communication');
  print('- When the overhead exceeds the benefit');
  print('- UI-related operations (use async/await instead)');
}
