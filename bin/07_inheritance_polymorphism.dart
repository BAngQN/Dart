// Lesson 07: Inheritance and Polymorphism
// This lesson covers inheritance, method overriding, polymorphism, and the super keyword

void main() {
  print('=== Lesson 07: Inheritance and Polymorphism ===\n');

  // 1. BASIC INHERITANCE
  print('1. Basic Inheritance:');

  Animal genericAnimal = Animal('Generic', 5);
  Dog myDog = Dog('Buddy', 3, 'Golden Retriever');
  Cat myCat = Cat('Whiskers', 2, 'Siamese');

  genericAnimal.makeSound();
  genericAnimal.eat();

  myDog.makeSound();
  myDog.eat();
  myDog.fetch();

  myCat.makeSound();
  myCat.eat();
  myCat.climb();

  // 2. SUPER KEYWORD
  print('\n2. Super Keyword:');

  ElectricCar tesla = ElectricCar('Tesla', 'Model 3', 75);
  tesla.start();
  tesla.charge();
  tesla.displayInfo();

  // 3. METHOD OVERRIDING
  print('\n3. Method Overriding:');

  List<Vehicle> vehicles = [
    Car('Honda', 'Civic'),
    Motorcycle('Harley', 'Davidson'),
    Truck('Ford', 'F-150', 1000),
  ];

  for (Vehicle vehicle in vehicles) {
    vehicle.start(); // Polymorphic behavior
    vehicle.stop();
    print('Max speed: ${vehicle.getMaxSpeed()} km/h');
    print('---');
  }

  // 4. POLYMORPHISM
  print('4. Polymorphism:');

  List<Shape> shapes = [Circle(5), Rectangle(4, 6), Triangle(3, 4, 5)];

  double totalArea = 0;
  for (Shape shape in shapes) {
    double area = shape.calculateArea();
    totalArea += area;
    shape.draw(); // Different implementation for each shape
    print('Area: ${area.toStringAsFixed(2)}');
    print('Perimeter: ${shape.calculatePerimeter().toStringAsFixed(2)}');
    print('---');
  }
  print('Total area of all shapes: ${totalArea.toStringAsFixed(2)}');

  // 5. TYPE CHECKING AND CASTING
  print('\n5. Type Checking and Casting:');

  List<Animal> animals = [
    Dog('Rex', 4, 'German Shepherd'),
    Cat('Fluffy', 1, 'Persian'),
    Bird('Tweety', 1, 'Canary', 0.3),
  ];

  for (Animal animal in animals) {
    animal.makeSound();

    // Type checking
    if (animal is Dog) {
      animal.fetch(); // No casting needed, smart cast
    } else if (animal is Cat) {
      animal.climb();
    } else if (animal is Bird) {
      print('Wingspan: ${animal.wingspan} meters');
      animal.fly();
    }
    print('---');
  }

  // 6. CONSTRUCTOR CHAINING
  print('\n6. Constructor Chaining:');

  SportsCar ferrari = SportsCar('Ferrari', '488', 200, 670);
  ferrari.displayInfo();
  ferrari.activateTurbo();

  // 7. OVERRIDING GETTERS AND SETTERS
  print('\n7. Overriding Getters and Setters:');

  Employee manager = Manager('Alice Johnson', 45, 'M001', 150000, 5);
  Employee developer = Developer('Bob Smith', 30, 'D001', 80000, 'Dart');

  print('Manager: ${manager.name}');
  print('Manager salary: \$${manager.salary}');
  print('Manager bonus: \$${(manager as Manager).calculateBonus()}');

  print('Developer: ${developer.name}');
  print('Developer salary: \$${developer.salary}');
  print('Developer bonus: \$${(developer as Developer).calculateBonus()}');

  // 8. ABSTRACT INHERITANCE
  print('\n8. Abstract Inheritance:');

  List<Instrument> orchestra = [
    Piano('Steinway', 88),
    Guitar('Fender', 6),
    Violin('Stradivarius', 4),
  ];

  print('Orchestra performance:');
  for (Instrument instrument in orchestra) {
    instrument.tune();
    instrument.play();
    print('Price: \$${instrument.getPrice()}');
    print('---');
  }

  // 9. MULTIPLE INHERITANCE (MIXINS PREVIEW)
  print('\n9. Multiple Inheritance Preview (Mixins):');

  Dolphin dolphin = Dolphin('Flipper', 8);
  dolphin.swim();
  dolphin.breathe();
  dolphin.makeSound();

  // 10. COVARIANT PARAMETERS
  print('\n10. Covariant Parameters:');

  AnimalShelter dogShelter = DogShelter();
  AnimalShelter catShelter = CatShelter();

  dogShelter.addAnimal(Dog('Rover', 2, 'Labrador'));
  catShelter.addAnimal(Cat('Mittens', 1, 'Tabby'));

  print('\n=== End of Lesson 07 ===');
}

// Base Animal class
class Animal {
  String name;
  int age;

  Animal(this.name, this.age);

  void makeSound() {
    print('$name makes a generic animal sound');
  }

  void eat() {
    print('$name is eating');
  }

  void sleep() {
    print('$name is sleeping');
  }
}

// Inherited classes
class Dog extends Animal {
  String breed;

  Dog(super.name, super.age, this.breed);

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

  Cat(super.name, super.age, this.breed);

  @override
  void makeSound() {
    print('$name meows: Meow! Meow!');
  }

  void climb() {
    print('$name is climbing a tree');
  }
}

class Bird extends Animal {
  String species;
  double wingspan;

  Bird(super.name, super.age, this.species, this.wingspan);

  @override
  void makeSound() {
    print('$name chirps: Tweet! Tweet!');
  }

  void fly() {
    print('$name is flying with ${wingspan}m wingspan');
  }
}

// Vehicle hierarchy for polymorphism
class Vehicle {
  String brand;
  String model;

  Vehicle(this.brand, this.model);

  void start() {
    print('$brand $model is starting');
  }

  void stop() {
    print('$brand $model is stopping');
  }

  int getMaxSpeed() {
    return 100; // Default speed
  }
}

class Car extends Vehicle {
  Car(super.brand, super.model);

  @override
  void start() {
    print('$brand $model car engine is starting');
  }

  @override
  int getMaxSpeed() {
    return 200;
  }
}

class Motorcycle extends Vehicle {
  Motorcycle(super.brand, super.model);

  @override
  void start() {
    print('$brand $model motorcycle is revving up');
  }

  @override
  int getMaxSpeed() {
    return 180;
  }
}

class Truck extends Vehicle {
  int loadCapacity;

  Truck(super.brand, super.model, this.loadCapacity);

  @override
  void start() {
    print('$brand $model truck is starting with ${loadCapacity}kg capacity');
  }

  @override
  int getMaxSpeed() {
    return 120;
  }
}

// Electric car with super usage
class ElectricCar extends Car {
  int batteryCapacity;

  ElectricCar(super.brand, super.model, this.batteryCapacity);

  @override
  void start() {
    super.start(); // Call parent method
    print('Electric motor is silent and ready');
  }

  void charge() {
    print('Charging ${batteryCapacity}kWh battery');
  }

  void displayInfo() {
    print('$brand $model - Battery: ${batteryCapacity}kWh');
  }
}

// Shape hierarchy for polymorphism
abstract class Shape {
  double calculateArea();
  double calculatePerimeter();
  void draw();
}

class Circle extends Shape {
  double radius;

  Circle(this.radius);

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

  Rectangle(this.width, this.height);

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

  Triangle(this.side1, this.side2, this.side3);

  @override
  double calculateArea() {
    // Using Heron's formula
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

// Sports car with constructor chaining
class SportsCar extends Car {
  int topSpeed;
  int horsepower;

  SportsCar(super.brand, super.model, this.topSpeed, this.horsepower);

  @override
  void start() {
    super.start();
    print('Sports car mode activated!');
  }

  void activateTurbo() {
    print('Turbo activated! Extra ${horsepower}hp unleashed!');
  }

  void displayInfo() {
    print('$brand $model - Sports Car');
    print('Top speed: ${topSpeed}km/h, Power: ${horsepower}hp');
  }
}

// Employee hierarchy with getter/setter overriding
class Employee {
  String name;
  int age;
  String employeeId;
  double _baseSalary;

  Employee(this.name, this.age, this.employeeId, this._baseSalary);

  double get salary => _baseSalary;

  set salary(double value) {
    if (value > 0) {
      _baseSalary = value;
    }
  }
}

class Manager extends Employee {
  int teamSize;

  Manager(
    super.name,
    super.age,
    super.employeeId,
    super.baseSalary,
    this.teamSize,
  );

  @override
  double get salary => _baseSalary * 1.5; // 50% bonus for managers

  double calculateBonus() {
    return teamSize * 1000; // $1000 per team member
  }
}

class Developer extends Employee {
  String programmingLanguage;

  Developer(
    super.name,
    super.age,
    super.employeeId,
    super.baseSalary,
    this.programmingLanguage,
  );

  double calculateBonus() {
    return _baseSalary * 0.1; // 10% of base salary
  }
}

// Abstract inheritance
abstract class Instrument {
  String brand;

  Instrument(this.brand);

  void tune();
  void play();
  double getPrice();
}

class Piano extends Instrument {
  int keys;

  Piano(super.brand, this.keys);

  @override
  void tune() {
    print('Tuning $brand piano with $keys keys');
  }

  @override
  void play() {
    print('Playing beautiful melody on the piano');
  }

  @override
  double getPrice() {
    return 5000.0;
  }
}

class Guitar extends Instrument {
  int strings;

  Guitar(super.brand, this.strings);

  @override
  void tune() {
    print('Tuning $brand guitar with $strings strings');
  }

  @override
  void play() {
    print('Strumming chords on the guitar');
  }

  @override
  double getPrice() {
    return 800.0;
  }
}

class Violin extends Instrument {
  int strings;

  Violin(super.brand, this.strings);

  @override
  void tune() {
    print('Tuning $brand violin with perfect pitch');
  }

  @override
  void play() {
    print('Playing elegant notes on the violin');
  }

  @override
  double getPrice() {
    return 2000.0;
  }
}

// Mixins preview (multiple inheritance)
mixin Swimmer {
  void swim() {
    print('Swimming gracefully through water');
  }
}

mixin Breather {
  void breathe() {
    print('Taking a breath of air');
  }
}

class Dolphin extends Animal with Swimmer, Breather {
  Dolphin(super.name, super.age);

  @override
  void makeSound() {
    print('$name clicks and whistles');
  }
}

// Covariant parameters
abstract class AnimalShelter {
  void addAnimal(covariant Animal animal);
}

class DogShelter extends AnimalShelter {
  @override
  void addAnimal(covariant Dog dog) {
    print('Adding ${dog.breed} dog ${dog.name} to dog shelter');
  }
}

class CatShelter extends AnimalShelter {
  @override
  void addAnimal(covariant Cat cat) {
    print('Adding ${cat.breed} cat ${cat.name} to cat shelter');
  }
}

/*
KEY TAKEAWAYS:
1. Inheritance enables code reuse and specialization
2. Method overriding allows customizing inherited behavior
3. Polymorphism enables treating different objects uniformly
4. Super keyword accesses parent class members
5. Type checking (is) and smart casting improve safety
6. Constructor chaining passes data up the hierarchy
7. Abstract classes define contracts for subclasses
8. Covariant parameters enable specialized method signatures
9. Mixins provide multiple inheritance capabilities
10. Inheritance models "is-a" relationships

INHERITANCE PRINCIPLES:
1. Single inheritance: Class extends one parent
2. Interface inheritance: Class implements multiple interfaces
3. Mixin inheritance: Class uses multiple mixins
4. Abstract inheritance: Class extends abstract parent

METHOD OVERRIDING RULES:
1. Use @override annotation
2. Same method signature as parent
3. Can change implementation completely
4. Can call super.method() for parent behavior
5. Cannot reduce visibility (private to public not allowed)

POLYMORPHISM BENEFITS:
1. Code flexibility and extensibility
2. Uniform treatment of related objects
3. Runtime method binding
4. Easier maintenance and testing
5. Plugin architecture support

BEST PRACTICES:
1. Use inheritance for "is-a" relationships
2. Prefer composition over inheritance when possible
3. Keep inheritance hierarchies shallow
4. Use abstract classes for shared behavior
5. Override toString(), ==, and hashCode consistently
6. Document inheritance contracts clearly
7. Use super() in constructors appropriately
8. Consider mixins for shared functionality
9. Use covariant judiciously for type safety
10. Test polymorphic behavior thoroughly

COMMON PITFALLS:
1. Deep inheritance hierarchies
2. Breaking Liskov Substitution Principle
3. Overriding without @override annotation
4. Forgetting to call super() in constructors
5. Inappropriate use of inheritance vs composition
*/
