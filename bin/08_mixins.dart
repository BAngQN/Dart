// Lesson 08: Mixins and Multiple Inheritance
// This lesson covers mixins, multiple inheritance patterns, and composition

void main() {
  print('=== Lesson 08: Mixins and Multiple Inheritance ===\n');

  // 1. BASIC MIXINS
  print('1. Basic Mixins:');

  Bird robin = Bird('Robin');
  Fish salmon = Fish('Salmon');
  Amphibian frog = Amphibian('Frog');

  robin.move();
  robin.fly();

  salmon.move();
  salmon.swim();

  frog.move();
  frog.swim();
  frog.walk();

  // 2. MIXIN ORDER AND LINEARIZATION
  print('\n2. Mixin Order and Linearization:');

  SuperHero superman = SuperHero('Superman');
  superman.walk();
  superman.fly();
  superman.swim();
  superman.useSuperpowers();
  superman.whoAmI(); // Shows method resolution order

  // 3. MIXIN WITH CONSTRUCTORS
  print('\n3. Mixin with State:');

  SmartPhone phone = SmartPhone('iPhone', 'Apple');
  phone.turnOn();
  phone.connectWifi('HomeNetwork', 'password123');
  phone.enableGPS();
  phone.takePhoto();
  phone.playMusic();
  phone.showBatteryStatus();

  // 4. MIXIN CONSTRAINTS
  print('\n4. Mixin Constraints:');

  ElectricCar tesla = ElectricCar('Tesla Model S');
  tesla.start();
  tesla.charge();
  tesla.enableAutopilot();
  tesla.trackEnergyUsage();

  HybridCar prius = HybridCar('Toyota Prius');
  prius.start();
  prius.charge();
  prius.switchToElectricMode();

  // 5. ABSTRACT MIXINS
  print('\n5. Abstract Mixins:');

  DatabaseService dbService = DatabaseService();
  dbService.connect();
  dbService.create('User', {'name': 'John', 'age': 30});
  Map<String, dynamic>? user = dbService.read('User', '1');
  print('Read user: $user');
  dbService.logOperation('Database operation completed');

  // 6. MIXIN COMPOSITION PATTERNS
  print('\n6. Mixin Composition Patterns:');

  TextEditor editor = TextEditor();
  editor.openFile('document.txt');
  editor.undo();
  editor.saveFile();
  editor.copy();
  editor.paste();
  editor.showLastOperation();

  // 7. CONDITIONAL MIXIN APPLICATION
  print('\n7. Conditional Mixin Features:');

  StreamingDevice smartTV = StreamingDevice('Smart TV');
  smartTV.turnOn();
  smartTV.connectWifi('HomeWifi', 'wifi123');
  smartTV.playVideo(); // Call without parameter
  smartTV.adjustVolume(75);

  // 8. MIXIN VS INHERITANCE
  print('\n8. Mixin vs Inheritance Comparison:');

  print('=== Using Inheritance ===');
  SportsCar ferrari = SportsCar('Ferrari');
  ferrari.start();
  ferrari.accelerate();

  print('\n=== Using Mixins ===');
  RacingCar formula1 = RacingCar('Formula 1');
  formula1.start();
  formula1.accelerate();
  formula1.activateBoost();
  formula1.monitorTelemetry();

  // 9. MIXIN METHODS AND PROPERTIES
  print('\n9. Mixin Methods and Properties:');

  LoggingDatabase logDB = LoggingDatabase();
  logDB.connect();
  logDB.query('SELECT * FROM users');
  logDB.showLogs();
  logDB.showTimestamp();

  // 10. PRACTICAL MIXIN EXAMPLES
  print('\n10. Practical Mixin Examples:');

  WebApiService apiService = WebApiService();
  apiService.makeRequest('/users', 'GET');
  apiService.handleRetry();
  apiService.cacheResponse('/users', {
    'users': ['John', 'Jane'],
  });

  print('\n=== End of Lesson 08 ===');
}

// 1. Basic Mixins
mixin Flyable {
  void fly() {
    print('Flying through the air');
  }
}

mixin Swimmable {
  void swim() {
    print('Swimming through water');
  }
}

mixin Walkable {
  void walk() {
    print('Walking on land');
  }
}

class Animal {
  String name;
  Animal(this.name);

  void move() {
    print('$name is moving');
  }
}

class Bird extends Animal with Flyable {
  Bird(super.name);
}

class Fish extends Animal with Swimmable {
  Fish(super.name);
}

class Amphibian extends Animal with Swimmable, Walkable {
  Amphibian(super.name);
}

// 2. Mixin Order and Method Resolution
mixin A {
  void whoAmI() => print('I am A');
}

mixin B {
  void whoAmI() => print('I am B');
}

mixin C {
  void whoAmI() => print('I am C');
}

class SuperHero extends Animal with Walkable, Flyable, Swimmable, A, B, C {
  SuperHero(super.name);

  void useSuperpowers() {
    print('$name is using superpowers!');
  }

  @override
  void whoAmI() {
    super.whoAmI(); // Calls the rightmost mixin (C)
    print('But I am $name, a SuperHero!');
  }
}

// 3. Mixins with State
mixin Powered {
  bool _isOn = false;

  void turnOn() {
    _isOn = true;
    print('Device powered on');
  }

  void turnOff() {
    _isOn = false;
    print('Device powered off');
  }

  bool get isOn => _isOn;
}

mixin WiFiCapable {
  String? _connectedNetwork;

  void connectWifi(String network, String password) {
    _connectedNetwork = network;
    print('Connected to WiFi: $network');
  }

  void disconnectWifi() {
    print('Disconnected from $_connectedNetwork');
    _connectedNetwork = null;
  }

  bool get isConnected => _connectedNetwork != null;
}

mixin GPSCapable {
  bool _gpsEnabled = false;

  void enableGPS() {
    _gpsEnabled = true;
    print('GPS enabled');
  }

  void disableGPS() {
    _gpsEnabled = false;
    print('GPS disabled');
  }

  String getCurrentLocation() {
    return _gpsEnabled ? 'Current location: 40.7128, -74.0060' : 'GPS disabled';
  }
}

mixin Camera {
  void takePhoto() {
    print('📸 Photo taken!');
  }

  void recordVideo() {
    print('🎥 Recording video...');
  }
}

mixin MediaPlayer {
  void playMusic() {
    print('🎵 Playing music...');
  }

  void playVideo() {
    print('🎬 Playing video...');
  }
}

mixin Battery {
  int _batteryLevel = 100;

  void showBatteryStatus() {
    print('🔋 Battery level: $_batteryLevel%');
  }

  void chargeBattery() {
    _batteryLevel = 100;
    print('🔌 Battery fully charged!');
  }
}

class SmartPhone
    with Powered, WiFiCapable, GPSCapable, Camera, MediaPlayer, Battery {
  String model;
  String brand;

  SmartPhone(this.model, this.brand);
}

// 4. Mixin Constraints
mixin Chargeable on Vehicle {
  void charge() {
    print('${name} is charging...');
  }
}

mixin Autonomous on Vehicle {
  void enableAutopilot() {
    print('${name} autopilot enabled');
  }
}

mixin EnergyEfficient on Vehicle {
  void trackEnergyUsage() {
    print('${name} energy usage: 95% efficient');
  }
}

class Vehicle {
  String name;
  Vehicle(this.name);

  void start() {
    print('$name starting...');
  }
}

class ElectricCar extends Vehicle with Chargeable, Autonomous, EnergyEfficient {
  ElectricCar(super.name);
}

class HybridCar extends Vehicle with Chargeable {
  HybridCar(super.name);

  void switchToElectricMode() {
    print('$name switched to electric mode');
  }
}

// 5. Abstract Mixins
mixin Loggable {
  void logOperation(String operation) {
    print('[${DateTime.now()}] $operation');
  }

  void logError(String error) {
    print('[ERROR] ${DateTime.now()} $error');
  }
}

mixin Cacheable {
  final Map<String, dynamic> _cache = {};

  void cacheData(String key, dynamic data) {
    _cache[key] = data;
    print('Cached data with key: $key');
  }

  dynamic getCachedData(String key) {
    return _cache[key];
  }

  void clearCache() {
    _cache.clear();
    print('Cache cleared');
  }
}

abstract mixin class Persistable {
  void save();
  void load();
  void delete();
}

class DatabaseService with Loggable, Cacheable {
  void connect() {
    print('Connected to database');
    logOperation('Database connection established');
  }

  void create(String table, Map<String, dynamic> data) {
    print('Creating record in $table: $data');
    logOperation('Created record in $table');
  }

  Map<String, dynamic>? read(String table, String id) {
    Map<String, dynamic> mockData = {'id': id, 'name': 'John Doe'};
    cacheData('${table}_$id', mockData);
    return mockData;
  }
}

// 6. Mixin Composition Patterns
mixin Undoable {
  final List<String> _history = [];

  void addToHistory(String operation) {
    _history.add(operation);
  }

  void undo() {
    if (_history.isNotEmpty) {
      String lastOp = _history.removeLast();
      print('Undoing: $lastOp');
    }
  }

  void showLastOperation() {
    if (_history.isNotEmpty) {
      print('Last operation: ${_history.last}');
    }
  }
}

mixin Saveable {
  void saveFile() {
    print('File saved successfully');
  }

  void autoSave() {
    print('Auto-saving...');
  }
}

mixin Clipboard {
  String? _clipboardContent;

  void copy() {
    _clipboardContent = 'Copied content';
    print('Content copied to clipboard');
  }

  void paste() {
    if (_clipboardContent != null) {
      print('Pasted: $_clipboardContent');
    }
  }
}

class TextEditor with Undoable, Saveable, Clipboard {
  void openFile(String filename) {
    print('Opened file: $filename');
    addToHistory('Open $filename');
  }

  void editText(String text) {
    print('Editing: $text');
    addToHistory('Edit text');
  }
}

// 7. Advanced Mixin Features
mixin AudioCapable {
  int _volume = 50;

  void adjustVolume(int level) {
    _volume = level.clamp(0, 100);
    print('Volume adjusted to $_volume%');
  }

  void mute() {
    print('Audio muted');
  }
}

class StreamingDevice with Powered, WiFiCapable, MediaPlayer, AudioCapable {
  String deviceType;

  StreamingDevice(this.deviceType);
}

// 8. Inheritance vs Mixins Comparison
class Car extends Vehicle {
  Car(super.name);

  void accelerate() {
    print('$name is accelerating');
  }
}

class SportsCar extends Car {
  SportsCar(super.name);

  @override
  void accelerate() {
    print('$name is accelerating rapidly!');
  }
}

// Using mixins instead
mixin HighPerformance {
  void activateBoost() {
    print('Boost activated! 🚀');
  }
}

mixin Telemetry {
  void monitorTelemetry() {
    print('📊 Monitoring performance data...');
  }
}

class RacingCar extends Vehicle with HighPerformance, Telemetry {
  RacingCar(super.name);

  void accelerate() {
    print('$name racing at maximum speed!');
  }
}

// 9. Mixin with Properties and Methods
mixin Timestamped {
  DateTime get timestamp => DateTime.now();

  void showTimestamp() {
    print('Current timestamp: $timestamp');
  }
}

mixin LogStorage {
  final List<String> _logs = [];

  void addLog(String message) {
    _logs.add('${DateTime.now()}: $message');
  }

  void showLogs() {
    print('=== Logs ===');
    for (String log in _logs) {
      print(log);
    }
  }
}

class LoggingDatabase with LogStorage, Timestamped {
  void connect() {
    addLog('Database connected');
    print('Database connected at $timestamp');
  }

  void query(String sql) {
    addLog('Executed query: $sql');
    print('Query executed: $sql');
  }
}

// 10. Practical Mixins
mixin Retryable {
  int _retryCount = 0;
  final int maxRetries = 3;

  void handleRetry() {
    if (_retryCount < maxRetries) {
      _retryCount++;
      print('Retry attempt $_retryCount/$maxRetries');
    } else {
      print('Max retries reached');
    }
  }
}

mixin ResponseCaching {
  final Map<String, Map<String, dynamic>> _responseCache = {};

  void cacheResponse(String endpoint, Map<String, dynamic> response) {
    _responseCache[endpoint] = response;
    print('Response cached for $endpoint');
  }

  Map<String, dynamic>? getCachedResponse(String endpoint) {
    return _responseCache[endpoint];
  }
}

class WebApiService with Retryable, ResponseCaching, Loggable {
  void makeRequest(String endpoint, String method) {
    print('Making $method request to $endpoint');
    logOperation('API request: $method $endpoint');
  }
}

/*
KEY TAKEAWAYS:
1. Mixins enable multiple inheritance in Dart
2. Mixins are applied left-to-right, resolved right-to-left
3. Use 'on' clause to constrain mixins to specific types
4. Mixins can contain state, methods, and properties
5. Abstract mixins define contracts like interfaces
6. Mixin order matters for method resolution
7. Mixins promote code reuse across unrelated classes
8. Use mixins for "has-a" or "can-do" relationships
9. Mixins are linearized to avoid diamond problem
10. Prefer mixins over deep inheritance hierarchies

MIXIN SYNTAX:
1. Define: mixin MixinName { ... }
2. Constrain: mixin MixinName on ClassName { ... }
3. Use: class MyClass with Mixin1, Mixin2 { ... }
4. Abstract: abstract mixin class AbstractMixin { ... }

MIXIN RESOLUTION ORDER:
- For class C extends A with B, D:
- Order: Object → A → B → D → C
- Method calls resolve from right to left (D, then B, then A)

WHEN TO USE MIXINS:
✅ Shared behavior across unrelated classes
✅ Optional features that can be mixed and matched
✅ Cross-cutting concerns (logging, caching, etc.)
✅ Avoiding deep inheritance hierarchies
✅ Composing functionality from multiple sources

WHEN NOT TO USE MIXINS:
❌ Simple inheritance relationships
❌ Core class functionality
❌ When single inheritance is sufficient
❌ Complex state management across mixins
❌ Performance-critical code (small overhead)

BEST PRACTICES:
1. Keep mixins focused and cohesive
2. Use descriptive names ending with -able
3. Document mixin dependencies and constraints
4. Avoid complex state in mixins
5. Test mixin combinations thoroughly
6. Use 'on' constraints to ensure type safety
7. Consider mixin order carefully
8. Prefer composition over mixin complexity
9. Use abstract mixins for contracts
10. Keep mixin interfaces stable

COMMON PATTERNS:
1. Capability mixins (Flyable, Swimmable)
2. Cross-cutting concerns (Loggable, Cacheable)
3. Optional features (WiFiCapable, GPSCapable)
4. Behavioral extensions (Undoable, Saveable)
5. Utility mixins (Timestamped, Retryable)
*/
