enum PlanetType { terrestrial, gasGiant, iceGiant, dwarf }

enum Planet {
  mercury(PlanetType.terrestrial),
  venus(PlanetType.terrestrial),
  earth(PlanetType.terrestrial),
  mars(PlanetType.terrestrial),
  jupiter(PlanetType.gasGiant),
  saturn(PlanetType.gasGiant, true), // Saturn has rings
  uranus(PlanetType.iceGiant, true), // Uranus has rings
  neptune(PlanetType.iceGiant),
  pluto(PlanetType.dwarf);

  final PlanetType type;
  final bool hasRings;

  // Constructor with default value for hasRings
  const Planet(this.type, [this.hasRings = false]);
}

// Example 2: Using named parameters with defaults
enum Status {
  pending(),
  inProgress(priority: 2),
  completed(priority: 1, urgent: false),
  cancelled();

  final int priority;
  final bool urgent;

  // Named parameters with default values
  const Status({this.priority = 0, this.urgent = false});
}

// Example 3: Multiple constructors with different defaults
enum TaskStatus {
  todo.withDefaults(),
  inProgress.withPriority(2),
  done.complete(3, true);

  final int priority;
  final bool isUrgent;

  //The part after the colon (:) is called the initializer list.
  // It lets you set the values of member variables before the constructor body runs.
  // Default constructor
  const TaskStatus.withDefaults() : priority = 1, isUrgent = false;

  // Constructor with priority only
  const TaskStatus.withPriority(this.priority) : isUrgent = false;

  // Constructor with all parameters
  const TaskStatus.complete(this.priority, this.isUrgent);
}

void main() {
  // Test the enums
  print('Mercury has rings: ${Planet.mercury.hasRings}'); // false (default)
  print('Saturn has rings: ${Planet.saturn.hasRings}'); // true

  print('Pending status priority: ${Status.pending.priority}'); // 0 (default)
  print('In progress priority: ${Status.inProgress.priority}'); // 2

  print('Todo priority: ${TaskStatus.todo.priority}'); // 1 (default)
  print('Done is urgent: ${TaskStatus.done.isUrgent}'); // true
}
