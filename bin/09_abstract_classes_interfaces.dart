// Lesson 09: Abstract Classes and Interfaces
// This lesson covers abstract classes, interfaces, and implementing contracts

void main() {
  print('=== Lesson 09: Abstract Classes and Interfaces ===\n');

  // 1. ABSTRACT CLASSES
  print('1. Abstract Classes:');

  List<Shape> shapes = [
    Circle(5.0),
    Rectangle(4.0, 6.0),
    Triangle(3.0, 4.0, 5.0),
  ];

  for (Shape shape in shapes) {
    shape.displayInfo();
    print('Area: ${shape.calculateArea().toStringAsFixed(2)}');
    print('Perimeter: ${shape.calculatePerimeter().toStringAsFixed(2)}');
    shape.draw();
    print('---');
  }

  // 2. INTERFACES (IMPLICIT)
  print('2. Interfaces (Implicit):');

  List<Drawable> drawableObjects = [Button('Save'), Icon('home')];

  for (Drawable drawable in drawableObjects) {
    drawable.draw();
  }

  // 3. IMPLEMENTING MULTIPLE INTERFACES
  print('\n3. Implementing Multiple Interfaces:');

  SmartPhone phone = SmartPhone();

  // As Communicator
  phone.makeCall('123-456-7890');
  phone.sendMessage('Hello, World!');

  // As MediaDevice
  phone.playMusic();
  phone.takePhoto();

  // As NetworkDevice
  phone.connect();
  phone.disconnect();

  // 4. ABSTRACT METHODS AND CONCRETE METHODS
  print('\n4. Abstract and Concrete Methods:');

  Dog dog = Dog('Buddy', 'Golden Retriever');
  Cat cat = Cat('Whiskers', 'Persian');

  dog.sleep(); // Concrete method from Animal
  dog.makeSound(); // Abstract method implementation
  dog.fetch(); // Dog-specific method

  cat.sleep(); // Concrete method from Animal
  cat.makeSound(); // Abstract method implementation
  cat.climb(); // Cat-specific method

  // 5. TEMPLATE METHOD PATTERN
  print('\n5. Template Method Pattern:');

  CoffeeRecipe espresso = EspressoRecipe();
  CoffeeRecipe latte = LatteRecipe();

  print('=== Making Espresso ===');
  espresso.makeCoffee();

  print('\n=== Making Latte ===');
  latte.makeCoffee();

  // 6. FACTORY PATTERN WITH ABSTRACT CLASSES
  print('\n6. Factory Pattern:');

  Vehicle car = VehicleFactory.createVehicle('car', 'Honda Civic');
  Vehicle bike = VehicleFactory.createVehicle('bike', 'Mountain Bike');
  Vehicle truck = VehicleFactory.createVehicle('truck', 'Ford F-150');

  car.start();
  car.move();
  car.stop();

  bike.start();
  bike.move();
  bike.stop();

  truck.start();
  truck.move();
  truck.stop();

  // 7. MIXIN WITH INTERFACES
  print('\n7. Mixin with Interfaces:');

  WebService apiService = WebService();
  apiService.authenticate('user123', 'password');
  apiService.makeRequest('GET', '/api/users');
  apiService.logRequest('GET /api/users');
  apiService.cacheResponse('/api/users', {'users': []});

  // 8. ABSTRACT GETTERS AND SETTERS
  print('\n8. Abstract Getters and Setters:');

  DatabaseConfig mysqlConfig = MySQLConfig();
  DatabaseConfig postgresConfig = PostgreSQLConfig();

  print('MySQL Connection: ${mysqlConfig.connectionString}');
  print('MySQL Port: ${mysqlConfig.port}');

  print('PostgreSQL Connection: ${postgresConfig.connectionString}');
  print('PostgreSQL Port: ${postgresConfig.port}');

  // 9. INTERFACE SEGREGATION
  print('\n9. Interface Segregation:');

  Printable basicPrinter = BasicPrinter();
  MultiFunctionPrinter mfp = MultiFunctionPrinter();

  basicPrinter.print('Basic document');

  mfp.print('Multi-function document');
  mfp.scan('Photo.jpg');
  mfp.fax('Document.pdf', '555-1234');

  // 10. DEPENDENCY INJECTION PATTERN
  print('\n10. Dependency Injection:');

  UserRepository fileRepo = FileUserRepository();
  UserRepository dbRepo = DatabaseUserRepository();

  UserService fileService = UserService(fileRepo);
  UserService dbService = UserService(dbRepo);

  fileService.createUser('John', 'john@example.com');
  dbService.createUser('Jane', 'jane@example.com');

  print('\n=== End of Lesson 09 ===');
}

// 1. Abstract Classes
abstract class Shape {
  String name;

  Shape(this.name);

  // Abstract methods - must be implemented by subclasses
  double calculateArea();
  double calculatePerimeter();
  void draw();

  // Concrete method - can be used by all subclasses
  void displayInfo() {
    print('Shape: $name');
  }

  // Concrete method with implementation
  String getDescription() {
    return 'This is a $name with area ${calculateArea().toStringAsFixed(2)}';
  }
}

class Circle extends Shape {
  double radius;

  Circle(this.radius) : super('Circle');

  @override
  double calculateArea() {
    return 3.14159 * radius * radius;
  }

  @override
  double calculatePerimeter() {
    return 2 * 3.14159 * radius;
  }

  @override
  void draw() {
    print('Drawing a circle with radius $radius');
  }
}

class Rectangle extends Shape {
  double width;
  double height;

  Rectangle(this.width, this.height) : super('Rectangle');

  @override
  double calculateArea() {
    return width * height;
  }

  @override
  double calculatePerimeter() {
    return 2 * (width + height);
  }

  @override
  void draw() {
    print('Drawing a rectangle ${width}x$height');
  }
}

class Triangle extends Shape {
  double side1, side2, side3;

  Triangle(this.side1, this.side2, this.side3) : super('Triangle');

  @override
  double calculateArea() {
    double s = (side1 + side2 + side3) / 2;
    return (s * (s - side1) * (s - side2) * (s - side3));
  }

  @override
  double calculatePerimeter() {
    return side1 + side2 + side3;
  }

  @override
  void draw() {
    print('Drawing a triangle with sides $side1, $side2, $side3');
  }
}

// 2. Interfaces (using class as interface)
abstract class Drawable {
  void draw();
}

class Button implements Drawable {
  String label;

  Button(this.label);

  @override
  void draw() {
    print('Drawing button with label: $label');
  }
}

class Icon implements Drawable {
  String iconName;

  Icon(this.iconName);

  @override
  void draw() {
    print('Drawing icon: $iconName');
  }
}

// 3. Multiple Interfaces
abstract class Communicator {
  void makeCall(String number);
  void sendMessage(String message);
}

abstract class MediaDevice {
  void playMusic();
  void takePhoto();
}

abstract class NetworkDevice {
  void connect();
  void disconnect();
}

class SmartPhone implements Communicator, MediaDevice, NetworkDevice {
  @override
  void makeCall(String number) {
    print('Calling $number...');
  }

  @override
  void sendMessage(String message) {
    print('Sending message: $message');
  }

  @override
  void playMusic() {
    print('🎵 Playing music...');
  }

  @override
  void takePhoto() {
    print('📸 Taking photo...');
  }

  @override
  void connect() {
    print('📶 Connected to network');
  }

  @override
  void disconnect() {
    print('📵 Disconnected from network');
  }
}

// 4. Abstract and Concrete Methods
abstract class Animal {
  String name;
  String species;

  Animal(this.name, this.species);

  // Abstract method
  void makeSound();

  // Concrete methods
  void sleep() {
    print('$name is sleeping...');
  }

  void eat() {
    print('$name is eating...');
  }

  String getInfo() {
    return '$name is a $species';
  }
}

class Dog extends Animal {
  String breed;

  Dog(String name, this.breed) : super(name, 'Dog');

  @override
  void makeSound() {
    print('$name barks: Woof! Woof!');
  }

  void fetch() {
    print('$name is fetching the ball');
  }
}

class Cat extends Animal {
  String breed;

  Cat(String name, this.breed) : super(name, 'Cat');

  @override
  void makeSound() {
    print('$name meows: Meow! Meow!');
  }

  void climb() {
    print('$name is climbing a tree');
  }
}

// 5. Template Method Pattern
abstract class CoffeeRecipe {
  // Template method - defines the algorithm structure
  void makeCoffee() {
    boilWater();
    brewCoffee();
    pourInCup();
    addCondiments();
  }

  // Concrete methods
  void boilWater() {
    print('Boiling water...');
  }

  void pourInCup() {
    print('Pouring coffee into cup...');
  }

  // Abstract methods - subclasses must implement
  void brewCoffee();
  void addCondiments();
}

class EspressoRecipe extends CoffeeRecipe {
  @override
  void brewCoffee() {
    print('Brewing espresso with high pressure...');
  }

  @override
  void addCondiments() {
    print('Adding sugar if desired...');
  }
}

class LatteRecipe extends CoffeeRecipe {
  @override
  void brewCoffee() {
    print('Brewing espresso base...');
  }

  @override
  void addCondiments() {
    print('Adding steamed milk and foam...');
  }
}

// 6. Factory Pattern
abstract class Vehicle {
  String name;

  Vehicle(this.name);

  void start();
  void move();
  void stop();
}

class Car extends Vehicle {
  Car(super.name);

  @override
  void start() {
    print('$name car engine starting...');
  }

  @override
  void move() {
    print('$name car is driving on the road');
  }

  @override
  void stop() {
    print('$name car is stopping');
  }
}

class Bike extends Vehicle {
  Bike(super.name);

  @override
  void start() {
    print('$name bike is ready to pedal...');
  }

  @override
  void move() {
    print('$name bike is cycling');
  }

  @override
  void stop() {
    print('$name bike is stopping');
  }
}

class Truck extends Vehicle {
  Truck(super.name);

  @override
  void start() {
    print('$name truck engine starting...');
  }

  @override
  void move() {
    print('$name truck is hauling cargo');
  }

  @override
  void stop() {
    print('$name truck is stopping');
  }
}

class VehicleFactory {
  static Vehicle createVehicle(String type, String name) {
    switch (type.toLowerCase()) {
      case 'car':
        return Car(name);
      case 'bike':
        return Bike(name);
      case 'truck':
        return Truck(name);
      default:
        throw ArgumentError('Unknown vehicle type: $type');
    }
  }
}

// 7. Mixin with Interfaces
abstract class Authenticatable {
  void authenticate(String username, String password);
}

abstract class HttpClient {
  void makeRequest(String method, String url);
}

mixin Loggable {
  void logRequest(String request) {
    print('[LOG] ${DateTime.now()}: $request');
  }
}

mixin Cacheable {
  final Map<String, dynamic> _cache = {};

  void cacheResponse(String key, dynamic response) {
    _cache[key] = response;
    print('Cached response for: $key');
  }

  dynamic getCachedResponse(String key) {
    return _cache[key];
  }
}

class WebService
    with Loggable, Cacheable
    implements Authenticatable, HttpClient {
  @override
  void authenticate(String username, String password) {
    print('Authenticating user: $username');
    logRequest('Authentication attempt for $username');
  }

  @override
  void makeRequest(String method, String url) {
    print('Making $method request to: $url');
    logRequest('$method $url');
  }
}

// 8. Abstract Getters and Setters
abstract class DatabaseConfig {
  String get host;
  int get port;
  String get database;
  String get username;

  String get connectionString => '$host:$port/$database';

  void connect() {
    print('Connecting to: $connectionString');
  }
}

class MySQLConfig extends DatabaseConfig {
  @override
  String get host => 'mysql.example.com';

  @override
  int get port => 3306;

  @override
  String get database => 'myapp_db';

  @override
  String get username => 'mysql_user';
}

class PostgreSQLConfig extends DatabaseConfig {
  @override
  String get host => 'postgres.example.com';

  @override
  int get port => 5432;

  @override
  String get database => 'myapp_db';

  @override
  String get username => 'postgres_user';
}

// 9. Interface Segregation
abstract class Printable {
  void print(String document);
}

abstract class Scannable {
  void scan(String document);
}

abstract class Faxable {
  void fax(String document, String number);
}

class BasicPrinter implements Printable {
  @override
  void print(String document) {
    print('Printing: $document');
  }
}

class MultiFunctionPrinter implements Printable, Scannable, Faxable {
  @override
  void print(String document) {
    print('MFP Printing: $document');
  }

  @override
  void scan(String document) {
    print('MFP Scanning: $document');
  }

  @override
  void fax(String document, String number) {
    print('MFP Faxing: $document to $number');
  }
}

// 10. Dependency Injection
abstract class UserRepository {
  void save(String name, String email);
  Map<String, String>? findByEmail(String email);
}

class FileUserRepository implements UserRepository {
  @override
  void save(String name, String email) {
    print('Saving user to file: $name ($email)');
  }

  @override
  Map<String, String>? findByEmail(String email) {
    print('Finding user in file by email: $email');
    return {'name': 'File User', 'email': email};
  }
}

class DatabaseUserRepository implements UserRepository {
  @override
  void save(String name, String email) {
    print('Saving user to database: $name ($email)');
  }

  @override
  Map<String, String>? findByEmail(String email) {
    print('Finding user in database by email: $email');
    return {'name': 'DB User', 'email': email};
  }
}

class UserService {
  final UserRepository _repository;

  UserService(this._repository);

  void createUser(String name, String email) {
    print('Creating user: $name');
    _repository.save(name, email);
  }

  void findUser(String email) {
    Map<String, String>? user = _repository.findByEmail(email);
    if (user != null) {
      print('Found user: ${user['name']}');
    }
  }
}

/*
KEY TAKEAWAYS:
1. Abstract classes cannot be instantiated directly
2. Abstract methods must be implemented by subclasses
3. Abstract classes can contain both abstract and concrete methods
4. Use implements keyword for interface implementation
5. Classes can implement multiple interfaces
6. Abstract classes support the template method pattern
7. Factory pattern works well with abstract classes
8. Mixins can be combined with interfaces
9. Abstract getters/setters define property contracts
10. Interface segregation improves code design

ABSTRACT CLASS vs INTERFACE:
ABSTRACT CLASS:
- Can have concrete methods
- Can have instance variables
- Single inheritance only
- Use 'extends' keyword
- Can have constructors

INTERFACE (implemented as abstract class):
- Only method signatures (in Dart)
- No instance variables (conceptually)
- Multiple implementation allowed
- Use 'implements' keyword
- No constructors inherited

WHEN TO USE ABSTRACT CLASSES:
✅ Shared code among related classes
✅ Template method pattern
✅ Common state or behavior
✅ When you need constructors
✅ Default implementations

WHEN TO USE INTERFACES:
✅ Contracts for unrelated classes
✅ Multiple inheritance needs
✅ Plugin architecture
✅ Dependency inversion
✅ Testing with mocks

DESIGN PATTERNS:
1. Template Method: Abstract class defines algorithm structure
2. Factory Method: Abstract factory creates concrete objects
3. Strategy Pattern: Interface defines strategy contract
4. Observer Pattern: Interface for observers
5. Dependency Injection: Interface for loose coupling

BEST PRACTICES:
1. Prefer interfaces over abstract classes when possible
2. Use abstract classes for code reuse
3. Follow Interface Segregation Principle
4. Keep interfaces focused and cohesive
5. Use factory constructors with abstract classes
6. Document abstract method contracts
7. Consider composition over inheritance
8. Use dependency injection for testability
9. Name interfaces descriptively (-able, -er)
10. Keep abstract hierarchies shallow

SOLID PRINCIPLES:
- Single Responsibility: One reason to change
- Open/Closed: Open for extension, closed for modification
- Liskov Substitution: Subtypes must be substitutable
- Interface Segregation: Many specific interfaces > one general
- Dependency Inversion: Depend on abstractions, not concretions
*/
