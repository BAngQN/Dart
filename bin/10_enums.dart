// Lesson 10: Enums and Advanced Enum Features
// This lesson covers enums, enhanced enums (Dart 2.17+), and enum best practices

void main() {
  print('=== Lesson 10: Enums and Advanced Enum Features ===\n');

  // 1. BASIC ENUMS
  print('1. Basic Enums:');

  Day today = Day.monday;
  print('Today is: $today');
  print('Today index: ${today.index}');
  print('Today name: ${today.name}');

  // Iterating through enum values
  print('\nAll days:');
  for (Day day in Day.values) {
    print('  ${day.name} (index: ${day.index})');
  }

  // 2. SWITCH WITH ENUMS
  print('\n2. Switch with Enums:');

  String workSchedule = getWorkSchedule(today);
  print('Work schedule for $today: $workSchedule');

  for (Day day in Day.values) {
    print('${day.name}: ${getWorkSchedule(day)}');
  }

  // 8. ENUM PATTERNS (simplified example)
  print('\n8. Enum Patterns:');

  // Simple enum usage for different patterns
  OrderStatus currentStatus = OrderStatus.pending;
  print('Order status: $currentStatus');

  switch (currentStatus) {
    case OrderStatus.pending:
      print('Order is waiting for processing');
      break;
    case OrderStatus.processing:
      print('Order is being processed');
      break;
    case OrderStatus.shipped:
      print('Order has been shipped');
      break;
    case OrderStatus.delivered:
      print('Order has been delivered');
      break;
  }

  // 3. ENHANCED ENUMS (Dart 2.17+)
  print('\n3. Enhanced Enums:');

  Planet earth = Planet.earth;
  print('Planet: ${earth.name}');
  print('Mass: ${earth.mass} kg');
  print('Radius: ${earth.radius} km');
  print('Gravity: ${earth.surfaceGravity().toStringAsFixed(2)} m/s²');
  print('Type: ${earth.type}');

  // Compare planets
  Planet mars = Planet.mars;
  print('\nComparing Earth and Mars:');
  print('Earth gravity: ${earth.surfaceGravity().toStringAsFixed(2)} m/s²');
  print('Mars gravity: ${mars.surfaceGravity().toStringAsFixed(2)} m/s²');
  print(
    'Earth has more gravity: ${earth.surfaceGravity() > mars.surfaceGravity()}',
  );

  // 4. ENUM WITH CONSTRUCTORS AND METHODS
  print('\n4. Enum with Constructors and Methods:');

  Color red = Color.red;
  Color blue = Color.blue;
  Color purple = Color.purple;

  print('Red: ${red.toHex()}');
  print('Blue: ${blue.toHex()}');
  print('Purple: ${purple.toHex()}');

  print('Red is primary: ${red.isPrimary()}');
  print('Purple is primary: ${purple.isPrimary()}');

  // Color mixing
  Color? mixed = red.mix(blue);
  print('Red + Blue = ${mixed?.name ?? 'Unknown'}');

  // 5. ENUM WITH INTERFACES
  print('\n5. Enum with Interfaces:');

  List<Drawable> drawables = [Shape.circle, Shape.rectangle, Shape.triangle];

  for (Drawable drawable in drawables) {
    drawable.draw();
  }

  // 6. ENUM WITH DIFFERENT CONSTRUCTORS
  print('\n6. Enum with Multiple Constructors:');

  HttpStatus ok = HttpStatus.ok;
  HttpStatus notFound = HttpStatus.notFound;
  HttpStatus internalError = HttpStatus.internalServerError;

  print('${ok.code}: ${ok.message} (${ok.category})');
  print('${notFound.code}: ${notFound.message} (${notFound.category})');
  print(
    '${internalError.code}: ${internalError.message} (${internalError.category})',
  );

  print('\nIs success status:');
  for (HttpStatus status in [ok, notFound, internalError]) {
    print('${status.code}: ${status.isSuccess()}');
  }

  // 7. ENUM STATE MACHINE
  print('\n7. Enum State Machine:');

  OrderState order = OrderState.pending;
  print('Order state: ${order.name} - ${order.description}');

  // Transition through states
  List<OrderState> transitions = [
    OrderState.confirmed,
    OrderState.processing,
    OrderState.shipped,
    OrderState.delivered,
  ];

  for (OrderState nextState in transitions) {
    if (order.canTransitionTo(nextState)) {
      order = nextState;
      print('Transitioned to: ${order.name} - ${order.description}');
    } else {
      print('Cannot transition from ${order.name} to ${nextState.name}');
    }
  }

  // 8. ENUM WITH GENERICS
  print('\n8. Enum with Generics:');

  Result<String> success = Success('Operation completed successfully');
  Result<String> failure = Failure('Network connection failed');

  handleResult(success);
  handleResult(failure);

  Result<int> numberResult = Success(42);
  print('Number result: ${(numberResult as Success<int>).value}');

  // 9. ENUM COMPARISONS AND OPERATIONS
  print('\n9. Enum Comparisons:');

  Priority high = Priority.high;
  Priority medium = Priority.medium;
  Priority low = Priority.low;

  print('High priority value: ${high.value}');
  print('Medium priority value: ${medium.value}');
  print('Low priority value: ${low.value}');

  // Comparison
  print('High > Medium: ${high.value > medium.value}');
  print('Medium > Low: ${medium.value > low.value}');

  // Sorting
  List<Priority> priorities = [low, high, medium];
  priorities.sort((a, b) => b.value.compareTo(a.value)); // Descending
  print('Sorted priorities: ${priorities.map((p) => p.name).join(', ')}');

  // 10. PRACTICAL ENUM EXAMPLES
  print('\n10. Practical Examples:');

  // File operations
  FileOperation operation = FileOperation.read;
  print('File operation: ${operation.description}');
  print('Required permission: ${operation.requiredPermission}');
  print('Is destructive: ${operation.isDestructive()}');

  // API endpoints
  ApiEndpoint usersEndpoint = ApiEndpoint.users;
  print('Users endpoint: ${usersEndpoint.url}');
  print('HTTP method: ${usersEndpoint.method}');
  print('Requires auth: ${usersEndpoint.requiresAuth}');

  // Log levels
  Logger logger = Logger();
  logger.log(LogLevel.info, 'Application started');
  logger.log(LogLevel.warning, 'Low memory warning');
  logger.log(LogLevel.error, 'Database connection failed');

  print('\n=== End of Lesson 10 ===');
}

// 1. Basic enum
enum Day { monday, tuesday, wednesday, thursday, friday, saturday, sunday }

// OrderStatus enum for pattern examples
enum OrderStatus { pending, processing, shipped, delivered }

// Switch with enum
String getWorkSchedule(Day day) {
  switch (day) {
    case Day.monday:
    case Day.tuesday:
    case Day.wednesday:
    case Day.thursday:
    case Day.friday:
      return 'Work day (9 AM - 5 PM)';
    case Day.saturday:
      return 'Half day (9 AM - 1 PM)';
    case Day.sunday:
      return 'Rest day';
  }
}

// 3. Enhanced enum with properties and methods
enum PlanetType { terrestrial, gasGiant, iceGiant }

enum Planet {
  mercury(3.303e+23, 2.4397e6, PlanetType.terrestrial),
  venus(4.869e+24, 6.0518e6, PlanetType.terrestrial),
  earth(5.976e+24, 6.37814e6, PlanetType.terrestrial),
  mars(6.421e+23, 3.3972e6, PlanetType.terrestrial),
  jupiter(1.9e+27, 7.1492e7, PlanetType.gasGiant),
  saturn(5.688e+26, 6.0268e7, PlanetType.gasGiant),
  uranus(8.686e+25, 2.5559e7, PlanetType.iceGiant),
  neptune(1.024e+26, 2.4746e7, PlanetType.iceGiant);

  const Planet(this.mass, this.radius, this.type);

  final double mass; // in kilograms
  final double radius; // in meters
  final PlanetType type;

  // Universal gravitational constant  (m3 kg-1 s-2)
  static const double G = 6.67300E-11;

  double surfaceGravity() => G * mass / (radius * radius);

  double surfaceWeight(double otherMass) => otherMass * surfaceGravity();
}

// 4. Enum with constructors and methods
enum Color {
  red(255, 0, 0),
  green(0, 255, 0),
  blue(0, 0, 255),
  yellow(255, 255, 0),
  purple(128, 0, 128),
  orange(255, 165, 0);

  const Color(this.r, this.g, this.b);

  final int r, g, b;

  String toHex() =>
      '#${r.toRadixString(16).padLeft(2, '0')}'
      '${g.toRadixString(16).padLeft(2, '0')}'
      '${b.toRadixString(16).padLeft(2, '0')}';

  bool isPrimary() =>
      this == Color.red || this == Color.green || this == Color.blue;

  Color? mix(Color other) {
    // Simple color mixing logic
    if (this == Color.red && other == Color.blue) return Color.purple;
    if (this == Color.red && other == Color.green) return Color.yellow;
    if (this == Color.blue && other == Color.green)
      return null; // Not implemented
    return null;
  }
}

// 5. Enum implementing interface
abstract class Drawable {
  void draw();
}

enum Shape implements Drawable {
  circle,
  rectangle,
  triangle;

  @override
  void draw() {
    switch (this) {
      case Shape.circle:
        print('Drawing a circle ⭕');
        break;
      case Shape.rectangle:
        print('Drawing a rectangle ▭');
        break;
      case Shape.triangle:
        print('Drawing a triangle ▲');
        break;
    }
  }
}

// 6. Enum with different constructors
enum HttpStatus {
  // Success responses
  ok(200, 'OK', StatusCategory.success),
  created(201, 'Created', StatusCategory.success),

  // Client error responses
  badRequest(400, 'Bad Request', StatusCategory.clientError),
  unauthorized(401, 'Unauthorized', StatusCategory.clientError),
  notFound(404, 'Not Found', StatusCategory.clientError),

  // Server error responses
  internalServerError(500, 'Internal Server Error', StatusCategory.serverError),
  badGateway(502, 'Bad Gateway', StatusCategory.serverError);

  const HttpStatus(this.code, this.message, this.category);

  final int code;
  final String message;
  final StatusCategory category;

  bool isSuccess() => category == StatusCategory.success;
  bool isClientError() => category == StatusCategory.clientError;
  bool isServerError() => category == StatusCategory.serverError;
}

enum StatusCategory { success, clientError, serverError }

// 7. Enum state machine
enum OrderState {
  pending('Order received and pending confirmation'),
  confirmed('Order confirmed by customer'),
  processing('Order is being processed'),
  shipped('Order has been shipped'),
  delivered('Order delivered successfully'),
  cancelled('Order cancelled');

  const OrderState(this.description);

  final String description;

  bool canTransitionTo(OrderState newState) {
    switch (this) {
      case OrderState.pending:
        return newState == OrderState.confirmed ||
            newState == OrderState.cancelled;
      case OrderState.confirmed:
        return newState == OrderState.processing ||
            newState == OrderState.cancelled;
      case OrderState.processing:
        return newState == OrderState.shipped ||
            newState == OrderState.cancelled;
      case OrderState.shipped:
        return newState == OrderState.delivered;
      case OrderState.delivered:
      case OrderState.cancelled:
        return false; // Terminal states
    }
  }
}

// 8. Enum-like pattern for results (using sealed classes approach)
sealed class Result<T> {
  const Result();
}

class Success<T> extends Result<T> {
  final T value;
  const Success(this.value);
}

class Failure<T> extends Result<T> {
  final String error;
  const Failure(this.error);
}

void handleResult<T>(Result<T> result) {
  switch (result) {
    case Success<T>(value: var value):
      print('✅ Success: $value');
      break;
    case Failure<T>(error: var error):
      print('❌ Failure: $error');
      break;
  }
}

// 9. Enum with comparable values
enum Priority {
  low(1),
  medium(5),
  high(10);

  const Priority(this.value);

  final int value;
}

// 10. Practical examples
enum FileOperation {
  read('Read file contents', 'READ', false),
  write('Write to file', 'WRITE', false),
  delete('Delete file', 'DELETE', true),
  move('Move file', 'WRITE', false),
  copy('Copy file', 'READ', false);

  const FileOperation(
    this.description,
    this.requiredPermission,
    this._isDestructive,
  );

  final String description;
  final String requiredPermission;
  final bool _isDestructive;

  bool isDestructive() => _isDestructive;
}

enum ApiEndpoint {
  users('/api/users', 'GET', true),
  createUser('/api/users', 'POST', true),
  updateUser('/api/users', 'PUT', true),
  deleteUser('/api/users', 'DELETE', true),
  publicData('/api/public', 'GET', false);

  const ApiEndpoint(this.url, this.method, this.requiresAuth);

  final String url;
  final String method;
  final bool requiresAuth;
}

enum LogLevel {
  debug(0, 'DEBUG', '🐛'),
  info(1, 'INFO', 'ℹ️'),
  warning(2, 'WARNING', '⚠️'),
  error(3, 'ERROR', '❌'),
  fatal(4, 'FATAL', '💀');

  const LogLevel(this.level, this.name, this.emoji);

  final int level;
  final String name;
  final String emoji;

  bool shouldLog(LogLevel currentLevel) => level >= currentLevel.level;
}

class Logger {
  LogLevel _currentLevel = LogLevel.info;

  void log(LogLevel level, String message) {
    if (level.shouldLog(_currentLevel)) {
      print('${level.emoji} [${level.name}] ${DateTime.now()}: $message');
    }
  }

  void setLevel(LogLevel level) {
    _currentLevel = level;
  }
}

/*
KEY TAKEAWAYS:
1. Enums represent a fixed set of constants
2. Enhanced enums (Dart 2.17+) support constructors, methods, and interfaces
3. Enums have built-in index and name properties
4. Switch statements work well with enums
5. Enums can implement interfaces and mixins
6. Enums support different constructor patterns
7. Enums are useful for state machines
8. Enums can be generic (with limitations)
9. Enums are comparable and can have ordering
10. Enums improve type safety and code readability

ENUM FEATURES:
Basic Enums:
- Fixed set of named constants
- Automatic index assignment
- Built-in name property
- values list for iteration

Enhanced Enums (Dart 2.17+):
- Constructor parameters
- Instance methods and getters
- Static methods and properties
- Interface implementation
- Mixin usage
- Generic support (limited)

ENUM BEST PRACTICES:
1. Use enums for fixed sets of values
2. Prefer enhanced enums for complex behavior
3. Use descriptive names for enum values
4. Implement interfaces when needed
5. Use switch statements for exhaustive handling
6. Consider ordering for comparable enums
7. Document enum behavior clearly
8. Use enums for state machines
9. Prefer enums over string/int constants
10. Use factory constructors for complex creation

COMMON PATTERNS:
1. Status codes and states
2. Configuration options
3. Error types and categories
4. API endpoints and methods
5. Log levels and priorities
6. File operations and permissions
7. UI themes and modes
8. Game states and levels
9. Database operations
10. Network protocols

ENUM vs ALTERNATIVES:
ENUM vs CONSTANTS:
✅ Type safety
✅ IDE support
✅ Compile-time checking
✅ Built-in iteration
✅ Pattern matching support

ENUM vs CLASSES:
❌ Cannot be extended
❌ Limited inheritance
✅ Lighter weight
✅ Built-in utilities
✅ Better for fixed sets

WHEN TO USE ENUMS:
✅ Fixed set of values
✅ State representation
✅ Configuration options
✅ Type-safe constants
✅ Switch statement targets
✅ API response codes
✅ Error categories
✅ Logging levels
✅ Priority systems
✅ File operations

ADVANCED FEATURES:
- Abstract methods in enum interfaces
- Mixin composition with enums
- Generic enum parameters
- Enum state transitions
- Complex constructor patterns
- Interface segregation with enums
- Factory patterns with enums
- Comparable enum implementations
- JSON serialization patterns
- Testing strategies for enums
*/
