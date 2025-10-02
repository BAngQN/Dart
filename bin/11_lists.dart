// Lesson 11: Lists and List Operations
// This lesson covers List collection in detail with all operations and patterns

void main() {
  print('=== Lesson 11: Lists and List Operations ===\n');

  // 1. LIST CREATION AND INITIALIZATION
  print('1. List Creation and Initialization:');

  // Different ways to create lists
  List<int> numbers = [1, 2, 3, 4, 5];
  List<String> fruits = ['apple', 'banana', 'orange'];
  var colors = <String>['red', 'green', 'blue'];
  List<double> prices = List.filled(3, 0.0); // Fixed length with default value
  List<String> names = List.empty(growable: true); // Empty growable list

  print('Numbers: $numbers');
  print('Fruits: $fruits');
  print('Colors: $colors');
  print('Prices: $prices');
  print('Names: $names');

  // List literals with different types
  var mixedList = [1, 'hello', true, 3.14]; // List<Object>
  List<dynamic> dynamicList = [1, 'world', false];

  print('Mixed list: $mixedList');
  print('Dynamic list: $dynamicList');

  // 2. LIST PROPERTIES
  print('\n2. List Properties:');

  List<String> animals = ['cat', 'dog', 'bird', 'fish'];

  print('Animals: $animals');
  print('Length: ${animals.length}');
  print('Is empty: ${animals.isEmpty}');
  print('Is not empty: ${animals.isNotEmpty}');
  print('First element: ${animals.first}');
  print('Last element: ${animals.last}');
  print('Reversed: ${animals.reversed.toList()}');

  // 3. ACCESSING ELEMENTS
  print('\n3. Accessing Elements:');

  List<int> scores = [85, 92, 78, 96, 88];

  print('Scores: $scores');
  print('First score: ${scores[0]}');
  print('Last score: ${scores[scores.length - 1]}');
  print('Middle score: ${scores[scores.length ~/ 2]}');

  // Safe access with bounds checking
  int index = 10;
  if (index < scores.length) {
    print('Score at index $index: ${scores[index]}');
  } else {
    print('Index $index is out of bounds');
  }

  // Using elementAt
  print('Element at index 2: ${scores.elementAt(2)}');

  // 4. MODIFYING LISTS
  print('\n4. Modifying Lists:');

  List<String> cities = ['New York', 'London'];
  print('Original cities: $cities');

  // Adding elements
  cities.add('Tokyo');
  cities.addAll(['Paris', 'Sydney']);
  cities.insert(1, 'Berlin');
  cities.insertAll(0, ['Mumbai', 'Cairo']);

  print('After additions: $cities');

  // Removing elements
  cities.remove('Cairo');
  cities.removeAt(0);
  cities.removeLast();
  cities.removeWhere((city) => city.startsWith('S'));

  print('After removals: $cities');

  // Updating elements
  cities[0] = 'Los Angeles';
  cities.replaceRange(1, 3, ['Chicago', 'Boston']);

  print('After updates: $cities');

  // 5. LIST SEARCHING AND CHECKING
  print('\n5. List Searching and Checking:');

  List<String> programming = [
    'Dart',
    'Flutter',
    'Java',
    'Python',
    'JavaScript',
  ];

  print('Programming languages: $programming');
  print('Contains Dart: ${programming.contains('Dart')}');
  print('Contains Ruby: ${programming.contains('Ruby')}');
  print('Index of Java: ${programming.indexOf('Java')}');
  print(
    'Index of Ruby: ${programming.indexOf('Ruby')}',
  ); // Returns -1 if not found
  print('Last index of Dart: ${programming.lastIndexOf('Dart')}');

  // Using where to find elements
  var pythonLanguages = programming.where((lang) => lang.contains('Python'));
  print('Languages containing Python: ${pythonLanguages.toList()}');

  // 6. LIST ITERATION
  print('\n6. List Iteration:');

  List<int> fibonacci = [1, 1, 2, 3, 5, 8, 13, 21];

  print('Fibonacci sequence: $fibonacci');

  // For-in loop
  print('Using for-in loop:');
  for (int number in fibonacci) {
    print('  $number');
  }

  // Traditional for loop
  print('Using traditional for loop:');
  for (int i = 0; i < fibonacci.length; i++) {
    print('  Index $i: ${fibonacci[i]}');
  }

  // forEach method
  print('Using forEach:');
  for (var number in fibonacci) {
    print('  Number: $number');
  }

  // asMap for index-value pairs
  print('Using asMap:');
  fibonacci.asMap().forEach((index, value) {
    print('  Index $index: $value');
  });

  // 7. LIST TRANSFORMATION
  print('\n7. List Transformation:');

  List<int> originalNumbers = [1, 2, 3, 4, 5];

  // Map transformation
  List<int> squared = originalNumbers.map((n) => n * n).toList();
  List<String> numberStrings = originalNumbers
      .map((n) => 'Number: $n')
      .toList();

  print('Original: $originalNumbers');
  print('Squared: $squared');
  print('As strings: $numberStrings');

  // Where filtering
  List<int> evenNumbers = originalNumbers.where((n) => n % 2 == 0).toList();
  List<int> greaterThanThree = originalNumbers.where((n) => n > 3).toList();

  print('Even numbers: $evenNumbers');
  print('Greater than 3: $greaterThanThree');

  // Expand (flatten)
  List<List<int>> nestedLists = [
    [1, 2],
    [3, 4],
    [5, 6],
  ];
  List<int> flattened = nestedLists.expand((list) => list).toList();

  print('Nested lists: $nestedLists');
  print('Flattened: $flattened');

  // 8. LIST AGGREGATION
  print('\n8. List Aggregation:');

  List<double> expenses = [25.50, 67.80, 15.25, 89.95, 45.60];

  print('Expenses: $expenses');

  // Reduce operations
  double total = expenses.reduce((a, b) => a + b);
  double max = expenses.reduce((a, b) => a > b ? a : b);
  double min = expenses.reduce((a, b) => a < b ? a : b);

  print('Total expenses: \$${total.toStringAsFixed(2)}');
  print('Maximum expense: \$${max.toStringAsFixed(2)}');
  print('Minimum expense: \$${min.toStringAsFixed(2)}');

  // Fold operations
  double totalWithTax = expenses.fold(
    0.0,
    (sum, expense) => sum + (expense * 1.08),
  );
  String expenseReport = expenses.fold(
    'Expenses: ',
    (report, expense) => '$report\$${expense.toStringAsFixed(2)} ',
  );

  print('Total with tax (8%): \$${totalWithTax.toStringAsFixed(2)}');
  print('Expense report: $expenseReport');

  // 9. LIST SORTING
  print('\n9. List Sorting:');

  List<String> unsortedFruits = [
    'banana',
    'apple',
    'orange',
    'grape',
    'cherry',
  ];
  List<int> unsortedNumbers = [64, 34, 25, 12, 22, 11, 90];

  print('Unsorted fruits: $unsortedFruits');
  print('Unsorted numbers: $unsortedNumbers');

  // Simple sorting
  List<String> sortedFruits = [...unsortedFruits]..sort();
  List<int> sortedNumbers = [...unsortedNumbers]..sort();

  print('Sorted fruits: $sortedFruits');
  print('Sorted numbers: $sortedNumbers');

  // Custom sorting
  List<String> fruitsByLength = [...unsortedFruits]
    ..sort((a, b) => a.length.compareTo(b.length));
  List<int> numbersDescending = [...unsortedNumbers]
    ..sort((a, b) => b.compareTo(a));

  print('Fruits by length: $fruitsByLength');
  print('Numbers descending: $numbersDescending');

  // 10. ADVANCED LIST OPERATIONS
  print('\n10. Advanced List Operations:');

  List<int> list1 = [1, 2, 3];
  List<int> list2 = [4, 5, 6];
  List<int> list3 = [1, 3, 5, 7, 9];

  // Concatenation
  List<int> combined = [...list1, ...list2];
  List<int> combinedAlt = list1 + list2;

  print('List1: $list1');
  print('List2: $list2');
  print('Combined (spread): $combined');
  print('Combined (operator): $combinedAlt');

  // Set operations
  List<int> uniqueFromCombined = combined.toSet().toList();
  List<int> intersection = list1.where((x) => list3.contains(x)).toList();

  print('Unique elements: $uniqueFromCombined');
  print('Intersection of list1 and list3: $intersection');

  // Sublist operations
  List<int> sublist = list3.sublist(1, 4);
  List<int> getRange = list3.getRange(2, 5).toList();

  print('List3: $list3');
  print('Sublist (1-4): $sublist');
  print('Range (2-5): $getRange');

  // List validation
  bool allPositive = list1.every((n) => n > 0);
  bool anyEven = list1.any((n) => n % 2 == 0);

  print('All positive in list1: $allPositive');
  print('Any even in list1: $anyEven');

  // 11. LIST PATTERNS AND BEST PRACTICES
  print('\n11. List Patterns and Best Practices:');

  // Null-safe operations
  List<String>? nullableList;
  List<String> safeList = nullableList ?? [];
  print('Safe list: $safeList');

  // Conditional list building
  bool includeExtra = true;
  List<String> conditionalList = [
    'always',
    'included',
    if (includeExtra) 'extra',
    for (int i = 1; i <= 3; i++) 'item_$i',
  ];
  print('Conditional list: $conditionalList');

  // List of maps (common pattern)
  List<Map<String, dynamic>> users = [
    {'name': 'Alice', 'age': 30, 'active': true},
    {'name': 'Bob', 'age': 25, 'active': false},
    {'name': 'Charlie', 'age': 35, 'active': true},
  ];

  print('Users: $users');

  // Filter active users
  List<Map<String, dynamic>> activeUsers = users
      .where((user) => user['active'] == true)
      .toList();
  print('Active users: $activeUsers');

  // Extract names
  List<String> userNames = users.map((user) => user['name'] as String).toList();
  print('User names: $userNames');

  print('\n=== End of Lesson 11 ===');
}

/*
KEY TAKEAWAYS:
1. Lists are ordered, indexable collections
2. Lists can be fixed-length or growable
3. Use [] syntax for element access and modification
4. Rich API for adding, removing, and searching elements
5. Powerful iteration methods (for-in, forEach, asMap)
6. Transformation methods (map, where, expand)
7. Aggregation methods (reduce, fold)
8. Built-in sorting with custom comparators
9. Set operations and sublist extraction
10. Null-safe operations and conditional building

LIST CREATION METHODS:
1. Literal: [1, 2, 3]
2. List.filled(length, element)
3. List.empty(growable: true)
4. List.from(iterable)
5. List.of(iterable)
6. List.generate(length, generator)
7. [...spread] operator

COMMON OPERATIONS:
- Access: list[index], list.elementAt(index)
- Add: add(), addAll(), insert(), insertAll()
- Remove: remove(), removeAt(), removeLast(), removeWhere()
- Search: contains(), indexOf(), lastIndexOf()
- Transform: map(), where(), expand()
- Aggregate: reduce(), fold(), every(), any()
- Sort: sort(), sort(comparator)

PERFORMANCE CONSIDERATIONS:
- Access by index: O(1)
- Add to end: O(1) amortized
- Insert at beginning: O(n)
- Remove by index: O(n)
- Search: O(n)
- Sort: O(n log n)

BEST PRACTICES:
1. Use type annotations for clarity
2. Prefer immutable operations when possible
3. Use spread operator for copying
4. Check bounds before accessing elements
5. Use where() instead of manual filtering
6. Use map() for transformations
7. Prefer List.from() for type conversion
8. Use conditional elements in list literals
9. Consider performance for large lists
10. Use appropriate list type (fixed vs growable)

COMMON PATTERNS:
1. Filtering: list.where(condition).toList()
2. Mapping: list.map(transform).toList()
3. Finding: list.firstWhere(condition)
4. Checking: list.any(condition), list.every(condition)
5. Grouping: group by using map and fold
6. Flattening: list.expand(flatten).toList()
7. Unique elements: list.toSet().toList()
8. Null safety: list ?? []
9. Conditional building: [if (condition) item]
10. Index-value pairs: list.asMap().entries

AVOID:
- Modifying list while iterating
- Using dynamic unless necessary
- Ignoring bounds checking
- Inefficient nested loops
- Creating unnecessary intermediate lists
*/
