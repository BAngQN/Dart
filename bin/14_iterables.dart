// Lesson 14: Iterables and Collection Processing
// This lesson covers Iterable interface, lazy evaluation, and advanced collection processing

void main() {
  print('=== Lesson 14: Iterables and Collection Processing ===\n');

  // 1. UNDERSTANDING ITERABLES
  print('1. Understanding Iterables:');

  // All collections implement Iterable
  List<int> list = [1, 2, 3, 4, 5];
  Set<int> set = {1, 2, 3, 4, 5};
  Map<String, int> map = {'a': 1, 'b': 2, 'c': 3};

  print('List: $list');
  print('Set: $set');
  print('Map keys: ${map.keys}');
  print('Map values: ${map.values}');

  // All are iterables (demonstrating Iterable interface)
  print('List implements Iterable: true');
  print('Set implements Iterable: true');
  print('Map.keys implements Iterable: true');

  // 2. LAZY EVALUATION CONCEPT
  print('\n2. Lazy Evaluation:');

  Iterable<int> numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10];

  // These operations are lazy - no computation happens yet
  print('Creating lazy operations...');
  Iterable<int> evenNumbers = numbers.where((n) => n % 2 == 0);
  Iterable<int> doubled = evenNumbers.map((n) => n * 2);
  Iterable<int> limited = doubled.take(3);

  print('Operations defined, but not executed yet');

  // Only when we materialize the result does computation happen
  print('Materializing result:');
  List<int> result = limited.toList();
  print('Final result: $result');

  // 3. ITERABLE METHODS AND OPERATIONS
  print('\n3. Iterable Methods:');

  Iterable<String> words = ['apple', 'banana', 'cherry', 'date', 'elderberry'];

  print('Original words: ${words.toList()}');

  // Basic properties
  print('Length: ${words.length}');
  print('Is empty: ${words.isEmpty}');
  print('Is not empty: ${words.isNotEmpty}');
  print('First: ${words.first}');
  print('Last: ${words.last}');
  print('Single (if only one): ${["single"].single}');

  // Element access
  print('Element at index 2: ${words.elementAt(2)}');
  print('First where length > 5: ${words.firstWhere((w) => w.length > 5)}');
  print(
    'Last where starts with "a": ${words.lastWhere((w) => w.startsWith('a'), orElse: () => 'none')}',
  );

  // 4. FILTERING WITH WHERE
  print('\n4. Filtering with Where:');

  List<int> scores = [85, 92, 67, 78, 96, 82, 88, 74, 91, 69];

  print('All scores: $scores');

  // Various filtering examples
  Iterable<int> passingScores = scores.where((score) => score >= 80);
  Iterable<int> highScores = scores.where((score) => score >= 90);
  Iterable<int> midRangeScores = scores.where(
    (score) => score >= 75 && score < 90,
  );

  print('Passing scores (>=80): ${passingScores.toList()}');
  print('High scores (>=90): ${highScores.toList()}');
  print('Mid-range scores (75-89): ${midRangeScores.toList()}');

  // Chaining where clauses
  Iterable<int> filteredScores = scores
      .where((score) => score >= 70)
      .where((score) => score <= 95);

  print('Scores between 70-95: ${filteredScores.toList()}');

  // 5. TRANSFORMATION WITH MAP
  print('\n5. Transformation with Map:');

  List<String> names = ['alice', 'bob', 'charlie', 'diana'];

  print('Original names: $names');

  // Various transformations
  Iterable<String> capitalized = names.map((name) => name.toUpperCase());
  Iterable<int> lengths = names.map((name) => name.length);
  Iterable<String> greetings = names.map((name) => 'Hello, $name!');

  print('Capitalized: ${capitalized.toList()}');
  print('Name lengths: ${lengths.toList()}');
  print('Greetings: ${greetings.toList()}');

  // Complex transformations
  List<Map<String, dynamic>> users = [
    {'name': 'Alice', 'age': 30, 'city': 'New York'},
    {'name': 'Bob', 'age': 25, 'city': 'London'},
    {'name': 'Charlie', 'age': 35, 'city': 'Tokyo'},
  ];

  Iterable<String> userSummaries = users.map(
    (user) => '${user['name']} (${user['age']}) from ${user['city']}',
  );

  print('User summaries: ${userSummaries.toList()}');

  // 6. EXPANDING AND FLATTENING
  print('\n6. Expanding and Flattening:');

  List<String> sentences = ['Hello world', 'Dart is awesome', 'Flutter rocks'];

  print('Original sentences: $sentences');

  // Expand each sentence into words
  Iterable<String> allWords = sentences.expand(
    (sentence) => sentence.split(' '),
  );
  print('All words: ${allWords.toList()}');

  // Expand with transformation
  Iterable<String> uppercaseWords = sentences
      .expand((sentence) => sentence.split(' '))
      .map((word) => word.toUpperCase());

  print('Uppercase words: ${uppercaseWords.toList()}');

  // Expand numbers into ranges
  List<int> limits = [3, 2, 4];
  Iterable<int> expandedNumbers = limits.expand(
    (limit) => List.generate(limit, (i) => i + 1),
  );

  print('Limits: $limits');
  print('Expanded numbers: ${expandedNumbers.toList()}');

  // 7. TAKING AND SKIPPING ELEMENTS
  print('\n7. Taking and Skipping Elements:');

  List<int> fibonacci = [1, 1, 2, 3, 5, 8, 13, 21, 34, 55, 89, 144];

  print('Fibonacci sequence: $fibonacci');

  // Take operations
  Iterable<int> firstFive = fibonacci.take(5);
  Iterable<int> takeWhileSmall = fibonacci.takeWhile((n) => n < 20);

  print('First 5: ${firstFive.toList()}');
  print('Take while < 20: ${takeWhileSmall.toList()}');

  // Skip operations
  Iterable<int> skipFirstFive = fibonacci.skip(5);
  Iterable<int> skipWhileSmall = fibonacci.skipWhile((n) => n < 20);

  print('Skip first 5: ${skipFirstFive.toList()}');
  print('Skip while < 20: ${skipWhileSmall.toList()}');

  // Combining take and skip (pagination)
  int pageSize = 3;
  int pageNumber = 2; // 0-based
  Iterable<int> page = fibonacci.skip(pageNumber * pageSize).take(pageSize);

  print('Page $pageNumber (size $pageSize): ${page.toList()}');

  // 8. AGGREGATION OPERATIONS
  print('\n8. Aggregation Operations:');

  List<double> prices = [19.99, 29.99, 15.50, 45.00, 12.99, 89.99];

  print('Prices: $prices');

  // Reduce operations
  double total = prices.reduce((a, b) => a + b);
  double maxPrice = prices.reduce((a, b) => a > b ? a : b);
  double minPrice = prices.reduce((a, b) => a < b ? a : b);

  print('Total: \$${total.toStringAsFixed(2)}');
  print('Max price: \$${maxPrice.toStringAsFixed(2)}');
  print('Min price: \$${minPrice.toStringAsFixed(2)}');

  // Fold operations
  double average =
      prices.fold(0.0, (sum, price) => sum + price) / prices.length;
  String priceList = prices.fold(
    'Prices: ',
    (list, price) => '$list\$${price.toStringAsFixed(2)} ',
  );

  print('Average: \$${average.toStringAsFixed(2)}');
  print('Price list: $priceList');

  // Count operations
  int expensiveItems = prices.where((price) => price > 30.0).length;
  print('Expensive items (>\$30): $expensiveItems');

  // 9. VALIDATION AND TESTING
  print('\n9. Validation and Testing:');

  List<int> testNumbers = [2, 4, 6, 8, 10];
  List<int> mixedNumbers = [1, 2, 3, 4, 5];
  List<String> emails = ['user@example.com', 'admin@test.org', 'invalid-email'];

  // Every and any operations
  bool allEven = testNumbers.every((n) => n % 2 == 0);
  bool anyEven = mixedNumbers.any((n) => n % 2 == 0);
  bool allOdd = mixedNumbers.every((n) => n % 2 == 1);

  print('Test numbers: $testNumbers');
  print('All even: $allEven');
  print('Mixed numbers: $mixedNumbers');
  print('Any even: $anyEven');
  print('All odd: $allOdd');

  // Email validation
  bool isValidEmail(String email) => email.contains('@') && email.contains('.');

  bool allValidEmails = emails.every(isValidEmail);
  bool anyValidEmails = emails.any(isValidEmail);

  print('Emails: $emails');
  print('All valid: $allValidEmails');
  print('Any valid: $anyValidEmails');

  // 10. ADVANCED ITERABLE PATTERNS
  print('\n10. Advanced Iterable Patterns:');

  // Chunking data
  List<int> data = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12];
  int chunkSize = 3;

  List<List<int>> chunks = [];
  for (int i = 0; i < data.length; i += chunkSize) {
    chunks.add(data.skip(i).take(chunkSize).toList());
  }

  print('Original data: $data');
  print('Chunks of $chunkSize: $chunks');

  // Window sliding
  List<List<int>> windows = [];
  int windowSize = 3;
  for (int i = 0; i <= data.length - windowSize; i++) {
    windows.add(data.skip(i).take(windowSize).toList());
  }

  print('Sliding windows of $windowSize: $windows');

  // Grouping by property
  List<Map<String, dynamic>> people = [
    {'name': 'Alice', 'age': 25, 'department': 'Engineering'},
    {'name': 'Bob', 'age': 30, 'department': 'Marketing'},
    {'name': 'Charlie', 'age': 25, 'department': 'Engineering'},
    {'name': 'Diana', 'age': 28, 'department': 'Marketing'},
  ];

  Map<String, List<Map<String, dynamic>>> byDepartment = {};
  for (var person in people) {
    String dept = person['department'];
    byDepartment.putIfAbsent(dept, () => []).add(person);
  }

  print('Grouped by department: $byDepartment');

  // 11. CUSTOM ITERABLES AND GENERATORS
  print('\n11. Custom Iterables:');

  // Simple range generator
  Iterable<int> range(int start, int end) sync* {
    for (int i = start; i < end; i++) {
      yield i;
    }
  }

  print('Range 5-10: ${range(5, 10).toList()}');

  // Fibonacci generator (infinite)
  Iterable<int> fibonacciGenerator() sync* {
    int a = 1, b = 1;
    while (true) {
      yield a;
      int temp = a + b;
      a = b;
      b = temp;
    }
  }

  Iterable<int> firstTenFib = fibonacciGenerator().take(10);
  print('First 10 Fibonacci: ${firstTenFib.toList()}');

  // Prime number generator
  Iterable<int> primes() sync* {
    yield 2;
    int candidate = 3;
    while (true) {
      bool isPrime = true;
      for (int i = 2; i * i <= candidate; i++) {
        if (candidate % i == 0) {
          isPrime = false;
          break;
        }
      }
      if (isPrime) yield candidate;
      candidate += 2; // Skip even numbers
    }
  }

  Iterable<int> firstTenPrimes = primes().take(10);
  print('First 10 primes: ${firstTenPrimes.toList()}');

  // 12. PERFORMANCE CONSIDERATIONS
  print('\n12. Performance Considerations:');

  // Lazy vs Eager evaluation
  List<int> largeList = List.generate(1000000, (i) => i);

  print('Processing large list...');

  Stopwatch stopwatch = Stopwatch()..start();

  // Lazy chain - only processes what's needed
  Iterable<int> lazyResult = largeList
      .where((n) => n % 2 == 0)
      .map((n) => n * n)
      .take(5);

  List<int> materializedResult = lazyResult.toList();
  stopwatch.stop();

  print('Lazy processing result: $materializedResult');
  print('Time taken: ${stopwatch.elapsedMilliseconds}ms');

  // Memory efficiency demonstration
  print('Lazy iterables are memory efficient');
  print('They don\'t store intermediate results');

  print('\n=== End of Lesson 14 ===');
}

/*
KEY TAKEAWAYS:
1. Iterable is the base interface for all collections
2. Operations are lazy by default - computed on demand
3. Chain operations efficiently without intermediate collections
4. Rich API for filtering, transforming, and aggregating
5. Generator functions create infinite sequences
6. Memory efficient for large datasets
7. Composable operations for complex processing
8. Type-safe with generic support
9. Supports both finite and infinite sequences
10. Foundation for functional programming patterns

ITERABLE INTERFACE HIERARCHY:
Object
└── Iterable<E>
    ├── List<E>
    ├── Set<E>
    ├── Queue<E>
    └── (Map keys/values return Iterable)

CORE OPERATIONS:
Filtering:
- where(test) - filter elements
- whereType<T>() - filter by type

Transformation:
- map<T>(transform) - transform elements
- expand<T>(flatten) - flatten nested iterables

Selection:
- take(count) - first n elements
- takeWhile(test) - while condition is true
- skip(count) - skip first n elements
- skipWhile(test) - skip while condition is true

Access:
- first, last, single - access elements
- elementAt(index) - access by index
- firstWhere(test) - first matching element
- lastWhere(test) - last matching element

Aggregation:
- reduce(combine) - combine all elements
- fold<T>(initial, combine) - combine with initial value
- every(test) - all elements match
- any(test) - any element matches

LAZY EVALUATION BENEFITS:
1. Memory efficiency - no intermediate collections
2. Performance - only compute what's needed
3. Composability - chain operations naturally
4. Infinite sequences - generators can be infinite
5. Early termination - stop when result is found

PERFORMANCE CHARACTERISTICS:
- Lazy operations: O(1) to define, O(n) to materialize
- Chained operations: Single pass through data
- Memory usage: Constant for lazy chains
- Early termination: Can improve performance significantly

BEST PRACTICES:
1. Use lazy operations for large datasets
2. Chain operations instead of intermediate variables
3. Use take() to limit infinite sequences
4. Prefer where() over manual filtering
5. Use expand() for flattening operations
6. Materialize results only when needed
7. Use generators for infinite sequences
8. Consider memory usage for large chains
9. Use appropriate collection type for final result
10. Profile performance for critical paths

COMMON PATTERNS:
1. Filter-Map-Reduce: data.where(test).map(transform).reduce(combine)
2. Pagination: data.skip(page * size).take(size)
3. Windowing: generate sliding windows
4. Chunking: split data into fixed-size groups
5. Grouping: organize data by properties
6. Validation: data.every(isValid)
7. Search: data.firstWhere(matches, orElse: () => default)
8. Transformation pipeline: multiple chained operations
9. Infinite sequences: generators with take()
10. Conditional processing: where() before expensive operations

GENERATOR FUNCTIONS:
- sync* for synchronous generators
- yield for producing values
- yield* for delegating to another iterable
- Can be infinite or finite
- Memory efficient for large sequences

AVOID:
- Converting to List unnecessarily
- Multiple passes through large datasets
- Materializing intermediate results
- Using length on infinite iterables
- Modifying source during iteration
- Using dynamic types unnecessarily
- Creating deeply nested chains
- Ignoring lazy evaluation benefits
*/
