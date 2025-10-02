// Lesson 12: Maps and Key-Value Operations
// This lesson covers Map collection in detail with all operations and patterns

void main() {
  print('=== Lesson 12: Maps and Key-Value Operations ===\n');

  // 1. MAP CREATION AND INITIALIZATION
  print('1. Map Creation and Initialization:');

  // Different ways to create maps
  Map<String, int> ages = {'Alice': 30, 'Bob': 25, 'Charlie': 35};
  Map<String, String> capitals = {
    'USA': 'Washington D.C.',
    'France': 'Paris',
    'Japan': 'Tokyo',
  };

  var scores = <String, double>{'Math': 95.5, 'Science': 88.0, 'English': 92.3};
  Map<int, String> months = Map.from({1: 'January', 2: 'February', 3: 'March'});
  Map<String, dynamic> userData = <String, dynamic>{};

  print('Ages: $ages');
  print('Capitals: $capitals');
  print('Scores: $scores');
  print('Months: $months');
  print('User data (empty): $userData');

  // Different value types
  Map<String, Object> mixedMap = {
    'name': 'John',
    'age': 30,
    'active': true,
    'salary': 50000.0,
  };
  print('Mixed map: $mixedMap');

  // 2. MAP PROPERTIES
  print('\n2. Map Properties:');

  Map<String, String> colors = {
    'primary': 'red',
    'secondary': 'blue',
    'accent': 'green',
  };

  print('Colors: $colors');
  print('Length: ${colors.length}');
  print('Is empty: ${colors.isEmpty}');
  print('Is not empty: ${colors.isNotEmpty}');
  print('Keys: ${colors.keys}');
  print('Values: ${colors.values}');
  print('Entries: ${colors.entries}');

  // 3. ACCESSING AND CHECKING VALUES
  print('\n3. Accessing and Checking Values:');

  Map<String, double> prices = {
    'apple': 1.50,
    'banana': 0.80,
    'orange': 2.00,
    'grape': 3.50,
  };

  print('Prices: $prices');
  print('Apple price: ${prices['apple']}');
  print('Mango price: ${prices['mango']}'); // Returns null

  // Safe access with null checking
  double? mangoPrice = prices['mango'];
  print('Mango price (safe): ${mangoPrice ?? 'Not available'}');

  // Using containsKey and containsValue
  print('Contains apple: ${prices.containsKey('apple')}');
  print('Contains mango: ${prices.containsKey('mango')}');
  print('Contains price 1.50: ${prices.containsValue(1.50)}');
  print('Contains price 5.00: ${prices.containsValue(5.00)}');

  // 4. MODIFYING MAPS
  print('\n4. Modifying Maps:');

  Map<String, String> countries = {
    'US': 'United States',
    'UK': 'United Kingdom',
  };
  print('Original countries: $countries');

  // Adding/updating entries
  countries['CA'] = 'Canada';
  countries['FR'] = 'France';
  countries.addAll({'DE': 'Germany', 'IT': 'Italy'});

  print('After additions: $countries');

  // Updating existing entries
  countries['US'] = 'United States of America';
  countries.update('UK', (value) => 'United Kingdom of Great Britain');
  countries.updateAll((key, value) => value.toUpperCase());

  print('After updates: $countries');

  // Using putIfAbsent
  countries.putIfAbsent('JP', () => 'Japan');
  countries.putIfAbsent('US', () => 'Will not be added'); // Key already exists

  print('After putIfAbsent: $countries');

  // Removing entries
  countries.remove('IT');
  countries.removeWhere((key, value) => key.length > 2);

  print('After removals: $countries');

  // 5. MAP ITERATION
  print('\n5. Map Iteration:');

  Map<String, int> inventory = {
    'laptops': 15,
    'phones': 32,
    'tablets': 8,
    'headphones': 45,
  };

  print('Inventory: $inventory');

  // Iterating over keys
  print('Iterating over keys:');
  for (String item in inventory.keys) {
    print('  $item: ${inventory[item]} units');
  }

  // Iterating over values
  print('Iterating over values:');
  for (int quantity in inventory.values) {
    print('  Quantity: $quantity');
  }

  // Iterating over entries
  print('Iterating over entries:');
  for (MapEntry<String, int> entry in inventory.entries) {
    print('  ${entry.key}: ${entry.value} units');
  }

  // Using forEach
  print('Using forEach:');
  inventory.forEach((item, quantity) {
    print('  $item: $quantity ${quantity == 1 ? 'unit' : 'units'}');
  });

  // 6. MAP TRANSFORMATION
  print('\n6. Map Transformation:');

  Map<String, double> originalPrices = {
    'shirt': 25.99,
    'pants': 45.50,
    'shoes': 89.99,
  };

  print('Original prices: $originalPrices');

  // Transform values
  Map<String, double> discountedPrices = originalPrices.map(
    (item, price) => MapEntry(item, price * 0.8), // 20% discount
  );

  Map<String, String> priceStrings = originalPrices.map(
    (item, price) => MapEntry(item, '\$${price.toStringAsFixed(2)}'),
  );

  print('Discounted prices (20% off): $discountedPrices');
  print('Price strings: $priceStrings');

  // Transform keys
  Map<String, double> uppercaseKeys = originalPrices.map(
    (item, price) => MapEntry(item.toUpperCase(), price),
  );

  print('Uppercase keys: $uppercaseKeys');

  // 7. MAP FILTERING AND SEARCHING
  print('\n7. Map Filtering and Searching:');

  Map<String, int> studentGrades = {
    'Alice': 95,
    'Bob': 78,
    'Charlie': 85,
    'Diana': 92,
    'Eve': 67,
  };

  print('Student grades: $studentGrades');

  // Filter by condition
  Map<String, int> passingGrades = Map.fromEntries(
    studentGrades.entries.where((entry) => entry.value >= 80),
  );

  Map<String, int> highGrades = Map.fromEntries(
    studentGrades.entries.where((entry) => entry.value >= 90),
  );

  print('Passing grades (>=80): $passingGrades');
  print('High grades (>=90): $highGrades');

  // Find specific entries
  MapEntry<String, int>? topStudent = studentGrades.entries.reduce(
    (a, b) => a.value > b.value ? a : b,
  );

  MapEntry<String, int>? bottomStudent = studentGrades.entries.reduce(
    (a, b) => a.value < b.value ? a : b,
  );

  print('Top student: ${topStudent.key} with ${topStudent.value}');
  print('Bottom student: ${bottomStudent.key} with ${bottomStudent.value}');

  // 8. NESTED MAPS AND COMPLEX STRUCTURES
  print('\n8. Nested Maps and Complex Structures:');

  Map<String, Map<String, dynamic>> employees = {
    'emp001': {
      'name': 'John Doe',
      'department': 'Engineering',
      'salary': 75000,
      'skills': ['Dart', 'Flutter', 'Firebase'],
    },
    'emp002': {
      'name': 'Jane Smith',
      'department': 'Design',
      'salary': 65000,
      'skills': ['UI/UX', 'Figma', 'Adobe Creative Suite'],
    },
    'emp003': {
      'name': 'Mike Johnson',
      'department': 'Engineering',
      'salary': 80000,
      'skills': ['Python', 'Django', 'PostgreSQL'],
    },
  };

  print('Employees: $employees');

  // Accessing nested data
  String johnName = employees['emp001']!['name'];
  List<String> johnSkills = employees['emp001']!['skills'];

  print('John\'s name: $johnName');
  print('John\'s skills: $johnSkills');

  // Finding employees by criteria
  Map<String, Map<String, dynamic>> engineers = Map.fromEntries(
    employees.entries.where(
      (entry) => entry.value['department'] == 'Engineering',
    ),
  );

  print('Engineers: $engineers');

  // Calculate average salary
  double averageSalary =
      employees.values
          .map((emp) => emp['salary'] as int)
          .reduce((a, b) => a + b) /
      employees.length;

  print('Average salary: \$${averageSalary.toStringAsFixed(2)}');

  // 9. MAP AGGREGATION AND STATISTICS
  print('\n9. Map Aggregation and Statistics:');

  Map<String, int> citySizes = {
    'New York': 8400000,
    'Los Angeles': 3900000,
    'Chicago': 2700000,
    'Houston': 2300000,
    'Phoenix': 1700000,
  };

  print('City sizes: $citySizes');

  // Total population
  int totalPopulation = citySizes.values.reduce((a, b) => a + b);
  print('Total population: $totalPopulation');

  // Largest and smallest cities
  MapEntry<String, int> largest = citySizes.entries.reduce(
    (a, b) => a.value > b.value ? a : b,
  );
  MapEntry<String, int> smallest = citySizes.entries.reduce(
    (a, b) => a.value < b.value ? a : b,
  );

  print('Largest city: ${largest.key} (${largest.value})');
  print('Smallest city: ${smallest.key} (${smallest.value})');

  // Cities above average
  double averageSize = totalPopulation / citySizes.length;
  Map<String, int> aboveAverage = Map.fromEntries(
    citySizes.entries.where((entry) => entry.value > averageSize),
  );

  print('Average city size: ${averageSize.toStringAsFixed(0)}');
  print('Cities above average: $aboveAverage');

  // 10. MAP OPERATIONS AND UTILITIES
  print('\n10. Map Operations and Utilities:');

  Map<String, int> map1 = {'a': 1, 'b': 2, 'c': 3};
  Map<String, int> map2 = {'b': 20, 'c': 30, 'd': 4};

  print('Map 1: $map1');
  print('Map 2: $map2');

  // Merge maps (map2 overwrites map1)
  Map<String, int> merged = {...map1, ...map2};
  print('Merged (map2 overwrites): $merged');

  // Merge with custom logic
  Map<String, int> mergedSum = {...map1};
  map2.forEach((key, value) {
    mergedSum[key] = (mergedSum[key] ?? 0) + value;
  });
  print('Merged with sum: $mergedSum');

  // Keys intersection and difference
  Set<String> commonKeys = map1.keys.toSet().intersection(map2.keys.toSet());
  Set<String> uniqueToMap1 = map1.keys.toSet().difference(map2.keys.toSet());
  Set<String> allKeys = map1.keys.toSet().union(map2.keys.toSet());

  print('Common keys: $commonKeys');
  print('Unique to map1: $uniqueToMap1');
  print('All keys: $allKeys');

  // 11. PRACTICAL MAP PATTERNS
  print('\n11. Practical Map Patterns:');

  // Configuration map
  Map<String, dynamic> config = {
    'apiUrl': 'https://api.example.com',
    'timeout': 30,
    'retries': 3,
    'debug': true,
    'features': ['auth', 'analytics', 'notifications'],
  };

  print('Configuration: $config');

  // Grouping data
  List<Map<String, dynamic>> transactions = [
    {'id': 1, 'amount': 100.0, 'category': 'food'},
    {'id': 2, 'amount': 50.0, 'category': 'transport'},
    {'id': 3, 'amount': 200.0, 'category': 'food'},
    {'id': 4, 'amount': 75.0, 'category': 'entertainment'},
    {'id': 5, 'amount': 25.0, 'category': 'transport'},
  ];

  // Group by category
  Map<String, List<Map<String, dynamic>>> groupedTransactions = {};
  for (var transaction in transactions) {
    String category = transaction['category'];
    groupedTransactions.putIfAbsent(category, () => []).add(transaction);
  }

  print('Grouped transactions: $groupedTransactions');

  // Calculate totals by category
  Map<String, double> categoryTotals = {};
  groupedTransactions.forEach((category, txns) {
    double total = txns.fold(0.0, (sum, txn) => sum + txn['amount']);
    categoryTotals[category] = total;
  });

  print('Category totals: $categoryTotals');

  // Caching pattern
  Map<String, String> cache = {};

  String fetchData(String key) {
    return cache.putIfAbsent(key, () {
      print('  Fetching data for: $key');
      return 'Data for $key';
    });
  }

  print('Cache demo:');
  print('First call: ${fetchData('user123')}');
  print('Second call: ${fetchData('user123')}'); // From cache
  print('Cache contents: $cache');

  print('\n=== End of Lesson 12 ===');
}

/*
KEY TAKEAWAYS:
1. Maps store key-value pairs with unique keys
2. Keys must be hashable (String, int, etc.)
3. Values can be any type, including null
4. Access values using [] notation
5. Rich API for modification and querying
6. Efficient lookup, insertion, and deletion
7. Support for complex nested structures
8. Powerful iteration and transformation methods
9. Useful for configuration, caching, and grouping
10. Type-safe with generics

MAP CREATION METHODS:
1. Literal: {'key': 'value'}
2. Map<K, V>() constructor
3. Map.from(other)
4. Map.of(other)
5. Map.fromEntries(entries)
6. Map.fromIterables(keys, values)
7. {...spread} operator

COMMON OPERATIONS:
- Access: map[key], map.containsKey(key)
- Modify: map[key] = value, map.addAll(other)
- Remove: map.remove(key), map.removeWhere(test)
- Transform: map.map(transform)
- Iterate: map.forEach(action)
- Check: map.containsValue(value), map.isEmpty

PERFORMANCE CHARACTERISTICS:
- Lookup: O(1) average, O(n) worst case
- Insertion: O(1) average, O(n) worst case
- Deletion: O(1) average, O(n) worst case
- Iteration: O(n)
- Space: O(n)

BEST PRACTICES:
1. Use appropriate key types (immutable objects)
2. Handle null values appropriately
3. Use putIfAbsent for conditional insertion
4. Prefer map operations over manual loops
5. Use type annotations for clarity
6. Consider using records for simple key-value pairs
7. Use containsKey before accessing
8. Leverage spread operator for merging
9. Use Map.fromEntries for filtering
10. Cache expensive computations

COMMON PATTERNS:
1. Configuration: Map<String, dynamic>
2. Caching: cache.putIfAbsent(key, () => compute())
3. Grouping: group.putIfAbsent(key, () => []).add(item)
4. Counting: count[item] = (count[item] ?? 0) + 1
5. Lookup tables: Map<String, Function>
6. Memoization: Map<input, output>
7. Index mapping: Map<id, object>
8. Nested data: Map<String, Map<String, dynamic>>
9. Transformation: map.map((k, v) => MapEntry(newK, newV))
10. Filtering: Map.fromEntries(map.entries.where(test))

AVOID:
- Using mutable objects as keys
- Modifying map during iteration
- Ignoring null value possibilities
- Using dynamic unnecessarily
- Creating unnecessary intermediate maps
- O(n) operations in loops
- Comparing maps with == (use MapEquality)
- Assuming key order (use LinkedHashMap if needed)
*/
