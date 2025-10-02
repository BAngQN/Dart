// Lesson 15: Generics and Type Parameters
// This lesson covers generic programming, type parameters, bounds, and advanced generic patterns

void main() {
  print('=== Lesson 15: Generics and Type Parameters ===\n');

  // 1. BASIC GENERICS INTRODUCTION
  print('1. Basic Generics:');

  // Without generics (less safe)
  var anyList = []; // List<dynamic>
  anyList.add(1);
  anyList.add('hello');
  anyList.add(true);

  print('Dynamic list: $anyList');

  // With generics (type safe)
  List<int> intList = [1, 2, 3];
  List<String> stringList = ['a', 'b', 'c'];
  List<bool> boolList = [true, false, true];

  print('Int list: $intList');
  print('String list: $stringList');
  print('Bool list: $boolList');

  // Generic collections
  Map<String, int> ages = {'Alice': 30, 'Bob': 25};
  Set<double> prices = {19.99, 29.99, 39.99};

  print('Ages map: $ages');
  print('Prices set: $prices');

  // 2. GENERIC FUNCTIONS
  print('\n2. Generic Functions:');

  // Generic function to swap two values
  T swap<T>(T a, T b, bool condition) {
    return condition ? b : a;
  }

  int swappedInt = swap<int>(10, 20, true);
  String swappedString = swap<String>('hello', 'world', false);

  print('Swapped int: $swappedInt');
  print('Swapped string: $swappedString');

  // Type inference works
  var swappedInferred = swap(100, 200, true); // T inferred as int
  print('Swapped inferred: $swappedInferred');

  // Generic function with multiple type parameters
  Pair<T, U> makePair<T, U>(T first, U second) {
    return Pair(first, second);
  }

  var stringIntPair = makePair('age', 25);
  var boolDoublePair = makePair(true, 3.14);

  print('String-Int pair: ${stringIntPair.first}, ${stringIntPair.second}');
  print('Bool-Double pair: ${boolDoublePair.first}, ${boolDoublePair.second}');

  // 3. GENERIC CLASSES
  print('\n3. Generic Classes:');

  // Simple generic container
  Container<String> stringContainer = Container('Hello, Generics!');
  Container<int> intContainer = Container(42);
  Container<List<String>> listContainer = Container(['a', 'b', 'c']);

  print('String container: ${stringContainer.getValue()}');
  print('Int container: ${intContainer.getValue()}');
  print('List container: ${listContainer.getValue()}');

  stringContainer.setValue('Updated value');
  print('Updated string container: ${stringContainer.getValue()}');

  // Generic stack implementation
  Stack<int> intStack = Stack<int>();
  intStack.push(1);
  intStack.push(2);
  intStack.push(3);

  print('Stack size: ${intStack.size}');
  print('Stack top: ${intStack.peek()}');
  print('Popped: ${intStack.pop()}');
  print('New top: ${intStack.peek()}');

  // 4. TYPE BOUNDS AND CONSTRAINTS
  print('\n4. Type Bounds and Constraints:');

  // Generic class with upper bound
  NumberProcessor<int> intProcessor = NumberProcessor(10);
  NumberProcessor<double> doubleProcessor = NumberProcessor(3.14);

  print('Int processor result: ${intProcessor.process()}');
  print('Double processor result: ${doubleProcessor.process()}');

  // This would cause a compile error:
  // NumberProcessor<String> stringProcessor = NumberProcessor('hello');

  // Generic function with bounds
  T getMax<T extends Comparable<T>>(T a, T b) {
    return a.compareTo(b) > 0 ? a : b;
  }

  // For num types, we need to be more specific
  num maxNum = getMax<num>(10, 20);
  String maxString = getMax('apple', 'banana');
  DateTime maxDate = getMax(DateTime(2023, 1, 1), DateTime(2023, 12, 31));

  print('Max number: $maxNum');
  print('Max string: $maxString');
  print('Max date: $maxDate');

  // 5. GENERIC INTERFACES AND MIXINS
  print('\n5. Generic Interfaces and Mixins:');

  // Using generic interface
  Repository<User> userRepo = UserRepository();
  User user = User('1', 'Alice', 'alice@example.com');

  userRepo.save(user);
  User? foundUser = userRepo.findById('1');
  List<User> allUsers = userRepo.findAll();

  print('Found user: ${foundUser?.name}');
  print('All users count: ${allUsers.length}');

  // Using generic mixin
  CachedUserService service = CachedUserService();
  service.save(user);
  User? cachedUser = service.findById('1');

  print('Cached user: ${cachedUser?.name}');

  // 6. COVARIANCE AND CONTRAVARIANCE
  print('\n6. Covariance and Contravariance:');

  // Covariance example
  List<Animal> animals = <Dog>[Dog('Buddy'), Dog('Max')]; // This works
  print('Animals list: ${animals.map((a) => a.name).toList()}');

  // Function types and variance
  animalHandler(Dog dog) => print('Handling dog: ${dog.name}');
  dogHandler(Animal animal) => print('Handling animal: ${animal.name}');

  Dog myDog = Dog('Rex');
  animalHandler(myDog);
  dogHandler(myDog);

  // 7. GENERIC TYPE ALIASES
  print('\n7. Generic Type Aliases:');

  // Type aliases for complex generic types
  StringIntMap map1 = {'count': 10, 'total': 100};
  void stringHandler(String data) => print('String event: $data');
  processor(int input) => 'Processed: $input';

  print('String-Int map: $map1');
  stringHandler('test data');
  print(processor(42));

  // Optional type alias
  OptionalString optStr1 = 'hello';
  OptionalString optStr2;

  print('Optional string 1: $optStr1');
  print('Optional string 2: $optStr2');

  // 8. ADVANCED GENERIC PATTERNS
  print('\n8. Advanced Generic Patterns:');

  // Generic builder pattern
  QueryBuilder<User> query = QueryBuilder<User>()
      .where('age', '>', 18)
      .orderBy('name')
      .limit(10);

  String sql = query.build();
  print('Generated SQL: $sql');

  // Generic visitor pattern
  Calculator calc = Calculator();

  AddExpression addExpr = AddExpression(
    NumberExpression(5),
    NumberExpression(3),
  );
  MultiplyExpression mulExpr = MultiplyExpression(
    NumberExpression(4),
    NumberExpression(2),
  );

  int addResult = addExpr.accept(calc);
  int mulResult = mulExpr.accept(calc);

  print('Addition result: $addResult');
  print('Multiplication result: $mulResult');

  // 9. GENERIC COLLECTIONS AND UTILITIES
  print('\n9. Generic Collections and Utilities:');

  // Custom generic collection
  CircularBuffer<String> buffer = CircularBuffer<String>(3);

  buffer.add('first');
  buffer.add('second');
  buffer.add('third');
  buffer.add('fourth'); // This will overwrite 'first'

  print('Buffer contents: ${buffer.toList()}');

  // Generic utility functions
  List<int> numbers = [1, 2, 3, 4, 5];
  List<String> words = ['apple', 'banana', 'cherry'];

  List<int> reversedNumbers = reverse(numbers);
  List<String> reversedWords = reverse(words);

  print('Original numbers: $numbers');
  print('Reversed numbers: $reversedNumbers');
  print('Original words: $words');
  print('Reversed words: $reversedWords');

  // Batch processing
  List<List<int>> batches = batchProcess(numbers, 2);
  print('Number batches: $batches');

  // 10. GENERIC ERROR HANDLING
  print('\n10. Generic Error Handling:');

  // Result type for error handling
  Result<int> successResult = Result.success(42);
  Result<int> errorResult = Result.error('Something went wrong');

  handleResult(successResult);
  handleResult(errorResult);

  // Chaining operations
  Result<String> chainedResult = successResult
      .map((value) => value * 2)
      .map((value) => 'Result: $value');

  handleStringResult(chainedResult);

  // 11. REAL-WORLD GENERIC EXAMPLES
  print('\n11. Real-World Examples:');

  // HTTP client with generic responses
  ApiClient client = ApiClient();

  // These would be async in real code
  print('Simulating API calls...');
  User apiUser = client.get<User>('/users/1', (json) => User.fromJson(json));
  List<User> apiUsers = client.getList<User>(
    '/users',
    (json) => User.fromJson(json),
  );

  print('API user: ${apiUser.name}');
  print('API users count: ${apiUsers.length}');

  // Generic state management
  StateManager<AppState> stateManager = StateManager(
    AppState(counter: 0, message: 'Hello'),
  );

  AppState currentState = stateManager.getState();
  print('Current state: ${currentState.counter}, ${currentState.message}');

  stateManager.updateState(
    AppState(counter: currentState.counter + 1, message: 'Updated'),
  );
  print(
    'Updated state: ${stateManager.getState().counter}, ${stateManager.getState().message}',
  );

  print('\n=== End of Lesson 15 ===');
}

// Generic classes and interfaces

class Pair<T, U> {
  final T first;
  final U second;

  Pair(this.first, this.second);
}

class Container<T> {
  T _value;

  Container(this._value);

  T getValue() => _value;
  void setValue(T value) => _value = value;
}

class Stack<T> {
  final List<T> _items = [];

  void push(T item) => _items.add(item);
  T pop() => _items.removeLast();
  T peek() => _items.last;
  bool get isEmpty => _items.isEmpty;
  int get size => _items.length;
}

// Generic class with type bounds
class NumberProcessor<T extends num> {
  final T value;

  NumberProcessor(this.value);

  T process() => value;
}

// Generic interfaces
abstract class Repository<T> {
  void save(T item);
  T? findById(String id);
  List<T> findAll();
  void delete(String id);
}

// Generic mixin
mixin Cacheable<T> {
  final Map<String, T> _cache = {};

  void cacheItem(String key, T item) {
    _cache[key] = item;
  }

  T? getCachedItem(String key) {
    return _cache[key];
  }

  void clearCache() {
    _cache.clear();
  }
}

// Example classes
class User {
  final String id;
  final String name;
  final String email;

  User(this.id, this.name, this.email);

  factory User.fromJson(Map<String, dynamic> json) {
    return User(json['id'], json['name'], json['email']);
  }
}

class Animal {
  final String name;
  Animal(this.name);
}

class Dog extends Animal {
  Dog(super.name);
}

// Implementations
class UserRepository implements Repository<User> {
  final List<User> _users = [];

  @override
  void save(User user) {
    _users.add(user);
  }

  @override
  User? findById(String id) {
    return _users.firstWhere((user) => user.id == id);
  }

  @override
  List<User> findAll() {
    return List.from(_users);
  }

  @override
  void delete(String id) {
    _users.removeWhere((user) => user.id == id);
  }
}

class CachedUserService with Cacheable<User> implements Repository<User> {
  final Repository<User> _repository = UserRepository();

  @override
  void save(User user) {
    _repository.save(user);
    cacheItem(user.id, user);
  }

  @override
  User? findById(String id) {
    User? cached = getCachedItem(id);
    if (cached != null) return cached;

    User? user = _repository.findById(id);
    if (user != null) cacheItem(id, user);
    return user;
  }

  @override
  List<User> findAll() => _repository.findAll();

  @override
  void delete(String id) {
    _repository.delete(id);
    _cache.remove(id);
  }
}

// Type aliases
typedef StringIntMap = Map<String, int>;
typedef EventHandler<T> = void Function(T data);
typedef DataProcessor<I, O> = O Function(I input);
typedef OptionalString = String?;

// Advanced patterns
class QueryBuilder<T> {
  final List<String> _conditions = [];
  String? _orderBy;
  int? _limit;

  QueryBuilder<T> where(String field, String operator, dynamic value) {
    _conditions.add('$field $operator $value');
    return this;
  }

  QueryBuilder<T> orderBy(String field) {
    _orderBy = field;
    return this;
  }

  QueryBuilder<T> limit(int count) {
    _limit = count;
    return this;
  }

  String build() {
    String sql = 'SELECT * FROM ${T.toString().toLowerCase()}';
    if (_conditions.isNotEmpty) {
      sql += ' WHERE ${_conditions.join(' AND ')}';
    }
    if (_orderBy != null) {
      sql += ' ORDER BY $_orderBy';
    }
    if (_limit != null) {
      sql += ' LIMIT $_limit';
    }
    return sql;
  }
}

// Visitor pattern with generics
abstract class Expression {
  T accept<T>(ExpressionVisitor<T> visitor);
}

abstract class ExpressionVisitor<T> {
  T visitNumber(NumberExpression expr);
  T visitAdd(AddExpression expr);
  T visitMultiply(MultiplyExpression expr);
}

class NumberExpression extends Expression {
  final int value;
  NumberExpression(this.value);

  @override
  T accept<T>(ExpressionVisitor<T> visitor) => visitor.visitNumber(this);
}

class AddExpression extends Expression {
  final Expression left, right;
  AddExpression(this.left, this.right);

  @override
  T accept<T>(ExpressionVisitor<T> visitor) => visitor.visitAdd(this);
}

class MultiplyExpression extends Expression {
  final Expression left, right;
  MultiplyExpression(this.left, this.right);

  @override
  T accept<T>(ExpressionVisitor<T> visitor) => visitor.visitMultiply(this);
}

class Calculator implements ExpressionVisitor<int> {
  @override
  int visitNumber(NumberExpression expr) => expr.value;

  @override
  int visitAdd(AddExpression expr) =>
      expr.left.accept(this) + expr.right.accept(this);

  @override
  int visitMultiply(MultiplyExpression expr) =>
      expr.left.accept(this) * expr.right.accept(this);
}

// Generic collections
class CircularBuffer<T> {
  final List<T> _buffer;
  final int _capacity;
  int _index = 0;

  CircularBuffer(this._capacity) : _buffer = List.filled(_capacity, null as T);

  void add(T item) {
    _buffer[_index] = item;
    _index = (_index + 1) % _capacity;
  }

  List<T> toList() => List.from(_buffer);
}

// Generic utility functions
List<T> reverse<T>(List<T> list) {
  return list.reversed.toList();
}

List<List<T>> batchProcess<T>(List<T> items, int batchSize) {
  List<List<T>> batches = [];
  for (int i = 0; i < items.length; i += batchSize) {
    batches.add(items.skip(i).take(batchSize).toList());
  }
  return batches;
}

// Generic error handling
class Result<T> {
  final T? _value;
  final String? _error;

  Result.success(T value) : _value = value, _error = null;
  Result.error(String error) : _value = null, _error = error;

  bool get isSuccess => _error == null;
  bool get isError => _error != null;

  T get value => _value!;
  String get error => _error!;

  Result<U> map<U>(U Function(T) transform) {
    if (isSuccess) {
      return Result.success(transform(value));
    } else {
      return Result.error(error);
    }
  }
}

void handleResult(Result<int> result) {
  if (result.isSuccess) {
    print('Success: ${result.value}');
  } else {
    print('Error: ${result.error}');
  }
}

void handleStringResult(Result<String> result) {
  if (result.isSuccess) {
    print('String success: ${result.value}');
  } else {
    print('String error: ${result.error}');
  }
}

// Real-world examples
class ApiClient {
  T get<T>(String path, T Function(Map<String, dynamic>) fromJson) {
    // Simulate API call
    Map<String, dynamic> mockResponse = {
      'id': '1',
      'name': 'Alice',
      'email': 'alice@example.com',
    };
    return fromJson(mockResponse);
  }

  List<T> getList<T>(String path, T Function(Map<String, dynamic>) fromJson) {
    // Simulate API call
    List<Map<String, dynamic>> mockResponse = [
      {'id': '1', 'name': 'Alice', 'email': 'alice@example.com'},
      {'id': '2', 'name': 'Bob', 'email': 'bob@example.com'},
    ];
    return mockResponse.map(fromJson).toList();
  }
}

class AppState {
  final int counter;
  final String message;

  AppState({required this.counter, required this.message});
}

class StateManager<T> {
  T _state;

  StateManager(this._state);

  T getState() => _state;
  void updateState(T newState) => _state = newState;
}

/*
KEY TAKEAWAYS:
1. Generics provide type safety and code reuse
2. Type parameters use <T, U, V> syntax
3. Functions, classes, and interfaces can be generic
4. Type bounds constrain generic parameters
5. Covariance and contravariance affect type relationships
6. Type aliases simplify complex generic types
7. Generic patterns enable powerful abstractions
8. Collections are heavily based on generics
9. Error handling benefits from generic types
10. Real-world applications use generics extensively

GENERIC SYNTAX:
- Declaration: class Container<T>
- Usage: Container<String>
- Function: T process<T>(T input)
- Bounds: <T extends Comparable<T>>
- Multiple: <T, U, V>
- Type alias: typedef Handler<T> = void Function(T)

TYPE BOUNDS:
- Upper bound: <T extends SuperType>
- Multiple bounds: <T extends A & B>
- Lower bound: Not directly supported in Dart
- Wildcard: Not available (use Object? or dynamic)

VARIANCE:
- Covariant: List<Dog> can be assigned to List<Animal>
- Contravariant: Function parameters are contravariant
- Invariant: Most generic types are invariant by default
- Use covariant keyword for method parameters

BEST PRACTICES:
1. Use meaningful type parameter names (T, E, K, V)
2. Prefer specific types over dynamic
3. Use type bounds to constrain operations
4. Document generic contracts clearly
5. Avoid deep generic nesting
6. Use type aliases for complex signatures
7. Leverage type inference when possible
8. Consider variance for API design
9. Test with different type arguments
10. Follow naming conventions

COMMON PATTERNS:
1. Container types: Box<T>, Optional<T>
2. Collection types: List<T>, Map<K, V>
3. Function types: Handler<T>, Processor<I, O>
4. Result types: Result<T>, Either<L, R>
5. Builder pattern: Builder<T>
6. Visitor pattern: Visitor<T>
7. Repository pattern: Repository<T>
8. State management: State<T>
9. Event handling: Event<T>
10. Serialization: Serializer<T>

AVOID:
- Overusing dynamic
- Deep generic nesting
- Violating type bounds
- Ignoring variance rules
- Complex generic hierarchies
- Unnecessary type parameters
- Poor generic naming
- Missing type annotations
- Raw types without parameters
- Breaking generic contracts

ADVANCED TOPICS:
- Generic type inference
- Type promotion with generics
- Generic mixins and interfaces
- Recursive generic types
- Generic factory constructors
- Phantom types
- Higher-kinded types (limited support)
- Generic method overriding
- Type erasure considerations
- Performance implications
*/
