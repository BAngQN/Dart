// Lesson 13: Sets and Unique Collections
// This lesson covers Set collection in detail with operations and mathematical set theory

void main() {
  print('=== Lesson 13: Sets and Unique Collections ===\n');

  // 1. SET CREATION AND INITIALIZATION
  print('1. Set Creation and Initialization:');

  // Different ways to create sets
  Set<int> numbers = {1, 2, 3, 4, 5};
  Set<String> fruits = {'apple', 'banana', 'orange'};
  var colors = <String>{'red', 'green', 'blue'};
  Set<double> prices = <double>{};
  Set<String> names = {'Alice', 'Bob', 'Charlie'};

  print('Numbers: $numbers');
  print('Fruits: $fruits');
  print('Colors: $colors');
  print('Prices (empty): $prices');
  print('Names from list: $names');

  // Set from list (removes duplicates)
  List<int> duplicateNumbers = [1, 2, 2, 3, 3, 3, 4, 4, 5];
  Set<int> uniqueNumbers = duplicateNumbers.toSet();

  print('Original list: $duplicateNumbers');
  print('Unique set: $uniqueNumbers');

  // 2. SET PROPERTIES
  print('\n2. Set Properties:');

  Set<String> animals = {'cat', 'dog', 'bird', 'fish'};

  print('Animals: $animals');
  print('Length: ${animals.length}');
  print('Is empty: ${animals.isEmpty}');
  print('Is not empty: ${animals.isNotEmpty}');
  print('First element: ${animals.first}');
  print('Last element: ${animals.last}');
  print('Single element (throws if more than one): ${{"single"}.single}');

  // 3. CHECKING MEMBERSHIP
  print('\n3. Checking Membership:');

  Set<String> programming = {'Dart', 'Flutter', 'Java', 'Python'};

  print('Programming technologies: $programming');
  print('Contains Dart: ${programming.contains('Dart')}');
  print('Contains Ruby: ${programming.contains('Ruby')}');
  print(
    'Contains any mobile tech: ${programming.any((tech) => tech == 'Flutter')}',
  );
  print('All are languages: ${programming.every((tech) => tech.isNotEmpty)}');

  // lookup method
  String? foundLanguage = programming.lookup('Dart');
  String? notFound = programming.lookup('Ruby');

  print('Lookup Dart: $foundLanguage');
  print('Lookup Ruby: $notFound');

  // 4. MODIFYING SETS
  print('\n4. Modifying Sets:');

  Set<String> cities = {'New York', 'London'};
  print('Original cities: $cities');

  // Adding elements
  cities.add('Tokyo');
  cities.addAll(['Paris', 'Sydney', 'Tokyo']); // Tokyo won't be added twice

  print('After additions: $cities');

  // Removing elements
  bool removed = cities.remove('London');
  print('Removed London: $removed');
  print('After removing London: $cities');

  cities.removeWhere((city) => city.startsWith('S'));
  print('After removing cities starting with S: $cities');

  // Clear all elements
  Set<String> tempSet = Set.from(cities);
  tempSet.clear();
  print('After clear: $tempSet');

  // 5. SET ITERATION
  print('\n5. Set Iteration:');

  Set<int> fibonacci = {1, 2, 3, 5, 8, 13, 21, 34};

  print('Fibonacci set: $fibonacci');

  // For-in loop
  print('Using for-in loop:');
  for (int number in fibonacci) {
    print('  $number');
  }

  // forEach method
  print('Using forEach:');
  for (var number in fibonacci) {
    print('  Fibonacci: $number');
  }

  // Converting to list for indexed access
  List<int> fibonacciList = fibonacci.toList();
  print('As list: $fibonacciList');
  for (int i = 0; i < fibonacciList.length; i++) {
    print('  Index $i: ${fibonacciList[i]}');
  }

  // 6. SET OPERATIONS (Mathematical Set Theory)
  print('\n6. Set Operations:');

  Set<int> setA = {1, 2, 3, 4, 5};
  Set<int> setB = {4, 5, 6, 7, 8};
  Set<int> setC = {1, 2};

  print('Set A: $setA');
  print('Set B: $setB');
  print('Set C: $setC');

  // Union (all elements from both sets)
  Set<int> union = setA.union(setB);
  print('A ∪ B (Union): $union');

  // Intersection (common elements)
  Set<int> intersection = setA.intersection(setB);
  print('A ∩ B (Intersection): $intersection');

  // Difference (elements in A but not in B)
  Set<int> difference = setA.difference(setB);
  Set<int> reverseDifference = setB.difference(setA);
  print('A - B (Difference): $difference');
  print('B - A (Reverse Difference): $reverseDifference');

  // Subset checking
  bool isCSubsetOfA = setC.difference(setA).isEmpty;
  print('C ⊆ A (C is subset of A): $isCSubsetOfA');

  // Symmetric difference (elements in either set, but not in both)
  Set<int> symmetricDiff = setA.union(setB).difference(setA.intersection(setB));
  print('A ⊕ B (Symmetric Difference): $symmetricDiff');

  // 7. SET TRANSFORMATION AND FILTERING
  print('\n7. Set Transformation and Filtering:');

  Set<int> originalNumbers = {1, 2, 3, 4, 5, 6, 7, 8, 9, 10};

  print('Original numbers: $originalNumbers');

  // Map transformation
  Set<int> squared = originalNumbers.map((n) => n * n).toSet();
  Set<String> numberStrings = originalNumbers.map((n) => 'Number: $n').toSet();

  print('Squared: $squared');
  print('As strings: ${numberStrings.take(5).toList()}...'); // Show first 5

  // Where filtering
  Set<int> evenNumbers = originalNumbers.where((n) => n % 2 == 0).toSet();
  Set<int> primes = originalNumbers.where((n) => isPrime(n)).toSet();

  print('Even numbers: $evenNumbers');
  print('Prime numbers: $primes');

  // Expand (flatten)
  Set<Set<int>> nestedSets = {
    {1, 2},
    {3, 4},
    {5, 6},
  };
  Set<int> flattened = nestedSets.expand((set) => set).toSet();

  print('Nested sets: $nestedSets');
  print('Flattened: $flattened');

  // 8. SET AGGREGATION AND ANALYSIS
  print('\n8. Set Aggregation and Analysis:');

  Set<double> temperatures = {23.5, 25.0, 22.3, 28.7, 24.1, 26.9, 21.8};

  print('Temperatures: $temperatures');

  // Statistical operations
  double sum = temperatures.reduce((a, b) => a + b);
  double average = sum / temperatures.length;
  double max = temperatures.reduce((a, b) => a > b ? a : b);
  double min = temperatures.reduce((a, b) => a < b ? a : b);

  print('Sum: ${sum.toStringAsFixed(1)}°C');
  print('Average: ${average.toStringAsFixed(1)}°C');
  print('Maximum: $max°C');
  print('Minimum: $min°C');

  // Count by condition
  int hotDays = temperatures.where((temp) => temp > 25.0).length;
  int coldDays = temperatures.where((temp) => temp < 23.0).length;

  print('Hot days (>25°C): $hotDays');
  print('Cold days (<23°C): $coldDays');

  // 9. COMPLEX SET OPERATIONS
  print('\n9. Complex Set Operations:');

  Set<String> frontend = {'HTML', 'CSS', 'JavaScript', 'React', 'Vue'};
  Set<String> backend = {'Python', 'Java', 'JavaScript', 'Node.js', 'PHP'};
  Set<String> mobile = {'Java', 'Kotlin', 'Swift', 'Dart', 'Flutter'};

  print('Frontend: $frontend');
  print('Backend: $backend');
  print('Mobile: $mobile');

  // Multi-set operations
  Set<String> fullStack = frontend.intersection(backend);
  Set<String> allTechnologies = frontend.union(backend).union(mobile);
  Set<String> webOnly = frontend.union(backend).difference(mobile);

  print('Full-stack technologies: $fullStack');
  print('All technologies: $allTechnologies');
  print('Web-only technologies: $webOnly');

  // Find technologies used in multiple domains
  Set<String> multiDomain = <String>{};
  for (String tech in allTechnologies) {
    int domainCount = 0;
    if (frontend.contains(tech)) domainCount++;
    if (backend.contains(tech)) domainCount++;
    if (mobile.contains(tech)) domainCount++;

    if (domainCount > 1) {
      multiDomain.add(tech);
    }
  }

  print('Multi-domain technologies: $multiDomain');

  // 10. PRACTICAL SET APPLICATIONS
  print('\n10. Practical Set Applications:');

  // Duplicate detection
  List<String> emailList = [
    'user1@example.com',
    'user2@example.com',
    'user1@example.com', // Duplicate
    'user3@example.com',
    'user2@example.com', // Duplicate
  ];

  Set<String> uniqueEmails = emailList.toSet();
  List<String> duplicates = [];
  Set<String> seen = <String>{};

  for (String email in emailList) {
    if (seen.contains(email)) {
      duplicates.add(email);
    } else {
      seen.add(email);
    }
  }

  print('Original email list: $emailList');
  print('Unique emails: $uniqueEmails');
  print('Duplicates found: ${duplicates.toSet()}');

  // Permission system
  Set<String> userPermissions = {'read', 'write', 'delete'};
  Set<String> requiredPermissions = {'read', 'write'};
  Set<String> adminPermissions = {'read', 'write', 'delete', 'admin'};

  bool hasRequired = requiredPermissions.difference(userPermissions).isEmpty;
  bool isAdmin = adminPermissions
      .intersection(userPermissions)
      .contains('admin');
  Set<String> missingPerms = requiredPermissions.difference(userPermissions);

  print('User permissions: $userPermissions');
  print('Required permissions: $requiredPermissions');
  print('Has required permissions: $hasRequired');
  print('Is admin: $isAdmin');
  print('Missing permissions: $missingPerms');

  // Tag system
  Map<String, Set<String>> articleTags = {
    'article1': {'programming', 'dart', 'mobile'},
    'article2': {'programming', 'web', 'javascript'},
    'article3': {'design', 'ui', 'mobile'},
    'article4': {'programming', 'dart', 'flutter'},
  };

  print('Article tags: $articleTags');

  // Find articles by tag
  Set<String> programmingArticles = articleTags.entries
      .where((entry) => entry.value.contains('programming'))
      .map((entry) => entry.key)
      .toSet();

  Set<String> dartArticles = articleTags.entries
      .where((entry) => entry.value.contains('dart'))
      .map((entry) => entry.key)
      .toSet();

  print('Programming articles: $programmingArticles');
  print('Dart articles: $dartArticles');

  // Find all unique tags
  Set<String> allTags = articleTags.values.expand((tags) => tags).toSet();

  print('All unique tags: $allTags');

  // 11. SET PERFORMANCE AND BEST PRACTICES
  print('\n11. Set Performance and Best Practices:');

  // Measuring performance difference
  List<int> largeList = List.generate(10000, (i) => i % 100); // Many duplicates

  Stopwatch stopwatch = Stopwatch()..start();
  Set<int> uniqueFromList = largeList.toSet();
  stopwatch.stop();

  print('List size: ${largeList.length}');
  print('Unique elements: ${uniqueFromList.length}');
  print('Conversion time: ${stopwatch.elapsedMicroseconds} microseconds');

  // Efficient membership testing
  Set<String> blacklist = {'spam', 'virus', 'malware', 'phishing'};
  List<String> messages = ['hello', 'spam', 'welcome', 'virus', 'thanks'];

  List<String> cleanMessages = messages
      .where((message) => !blacklist.contains(message))
      .toList();

  print('Original messages: $messages');
  print('Clean messages: $cleanMessages');

  print('\n=== End of Lesson 13 ===');
}

// Helper function to check if a number is prime
bool isPrime(int n) {
  if (n < 2) return false;
  if (n == 2) return true;
  if (n % 2 == 0) return false;

  for (int i = 3; i * i <= n; i += 2) {
    if (n % i == 0) return false;
  }
  return true;
}

/*
KEY TAKEAWAYS:
1. Sets store unique elements only
2. No duplicate elements allowed
3. Unordered collection (no indexing)
4. Efficient membership testing O(1)
5. Mathematical set operations supported
6. Useful for duplicate removal
7. Perfect for permissions and tags
8. High performance for lookups
9. Ideal for uniqueness constraints
10. Supports all collection operations

SET CREATION METHODS:
1. Literal: {1, 2, 3}
2. Set<T>() constructor
3. Set.from(iterable)
4. Set.of(iterable)
5. iterable.toSet()
6. {...spread} operator
7. Set.identity() for reference equality

MATHEMATICAL SET OPERATIONS:
- Union (∪): setA.union(setB) - all elements
- Intersection (∩): setA.intersection(setB) - common elements
- Difference (-): setA.difference(setB) - elements in A but not B
- Symmetric Difference (⊕): union minus intersection
- Subset (⊆): setA.difference(setB).isEmpty
- Superset (⊇): setB.difference(setA).isEmpty

PERFORMANCE CHARACTERISTICS:
- Lookup: O(1) average, O(n) worst case
- Insertion: O(1) average, O(n) worst case
- Deletion: O(1) average, O(n) worst case
- Union/Intersection: O(n + m)
- Iteration: O(n)

BEST PRACTICES:
1. Use sets for uniqueness constraints
2. Prefer sets over lists for membership testing
3. Use set operations instead of manual loops
4. Convert lists to sets to remove duplicates
5. Use sets for permissions and access control
6. Leverage set operations for filtering
7. Use hashable objects as set elements
8. Consider LinkedHashSet for insertion order
9. Use sets for tag systems
10. Profile performance for large datasets

COMMON USE CASES:
1. Duplicate removal: list.toSet()
2. Membership testing: set.contains(element)
3. Permission systems: user.intersection(required)
4. Tag filtering: articles.where(tags.contains)
5. Unique identifiers: Set<String> ids
6. Blacklist/whitelist: !blacklist.contains(item)
7. Category systems: Set<Category>
8. Feature flags: Set<String> features
9. User groups: Set<User> admins
10. Data validation: required.difference(provided)

COMPARISON WITH OTHER COLLECTIONS:

SET vs LIST:
✅ Unique elements only
✅ Fast membership testing
✅ Mathematical operations
❌ No indexing
❌ No ordering guarantees
❌ No duplicates allowed

SET vs MAP:
✅ Simpler for membership
✅ Mathematical operations
❌ No key-value pairs
❌ No associated data
❌ Single value per element

AVOID:
- Using sets when order matters
- Storing mutable objects that change
- Using sets for small collections (<10 items)
- Modifying objects after adding to set
- Using dynamic unnecessarily
- Assuming any iteration order
- Using sets for indexed access
- Comparing sets with == (use SetEquality)
*/
