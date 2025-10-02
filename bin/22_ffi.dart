/// Lesson 22: FFI (Foreign Function Interface) - Interacting with Native Code
///
/// This lesson covers:
/// - Understanding FFI in Dart
/// - Setting up FFI bindings
/// - Basic data types and conversions
/// - Calling C functions from Dart
/// - Memory management
/// - Structs and pointers
/// - Callbacks and function pointers
/// - Error handling in FFI
/// - Platform-specific considerations
/// - Best practices and limitations
///
/// NOTE: This is a demonstration file. Real FFI requires:
/// - Native libraries (.so, .dll, .dylib)
/// - Proper package dependencies (package:ffi)
/// - C/C++ code compilation
library;

import 'dart:ffi' as ffi;
import 'dart:io';

void main() {
  print('=== Lesson 22: FFI (Foreign Function Interface) ===\n');
  print(
    '⚠️  NOTE: This is a demonstration. Real FFI requires native libraries.\n',
  );

  // 1. FFI basics and concepts
  print('1. FFI basics and concepts:');
  demonstrateFFIBasics();
  print('---');

  // 2. Basic data types and conversions
  print('2. Basic data types and conversions:');
  demonstrateDataTypes();
  print('---');

  // 3. Memory management
  print('3. Memory management:');
  demonstrateMemoryManagement();
  print('---');

  // 4. Working with strings
  print('4. Working with strings:');
  demonstrateStringHandling();
  print('---');

  // 5. Structs and complex data
  print('5. Structs and complex data:');
  demonstrateStructs();
  print('---');

  // 6. Arrays and collections
  print('6. Arrays and collections:');
  demonstrateArrays();
  print('---');

  // 7. Function pointers and callbacks
  print('7. Function pointers and callbacks:');
  demonstrateFunctionPointers();
  print('---');

  // 8. Error handling in FFI
  print('8. Error handling in FFI:');
  demonstrateErrorHandling();
  print('---');

  // 9. Real-world examples
  print('9. Real-world examples:');
  demonstrateRealWorldExamples();
  print('---');

  // 10. Best practices
  print('10. Best practices:');
  demonstrateBestPractices();
  print('---');
}

// 1. FFI basics and concepts
void demonstrateFFIBasics() {
  print('FFI (Foreign Function Interface) allows Dart to:');
  print('- Call functions written in C/C++');
  print('- Access native libraries (.so, .dll, .dylib)');
  print('- Perform high-performance operations');
  print('- Integrate with existing native code');
  print('- Access platform-specific APIs');

  // Example of loading a native library (conceptual)
  print('\nExample library loading:');
  print('DynamicLibrary.open("libnative.so")  // Linux');
  print('DynamicLibrary.open("native.dll")    // Windows');
  print('DynamicLibrary.open("libnative.dylib") // macOS');

  // Platform detection
  print('\nCurrent platform: ${Platform.operatingSystem}');
  print('Architecture: ${ffi.Abi.current()}');
}

// 2. Basic data types and conversions
void demonstrateDataTypes() {
  print('FFI type mappings:');
  print('Dart int       <-> C int32_t/int64_t');
  print('Dart double    <-> C float/double');
  print('Dart bool      <-> C bool/int');
  print('Dart String    <-> C char*/wchar_t*');
  print('Dart Pointer   <-> C void*/T*');

  print('\nBasic pointer operations (demonstration):');
  print('Would allocate memory for an integer');
  print('Would set int value to 42');
  print('Would free int memory');

  print('Would allocate memory for a double');
  print('Would set double value to 3.14159');
  print('Would free double memory');

  print('Working with pointer arithmetic (demonstration):');
  print('Would allocate array of 5 integers');
  print('Array values:');
  for (int i = 0; i < 5; i++) {
    print('  arrayPtr[$i] = ${i * 10}');
  }
  print('Would free array memory');
}

// 3. Memory management
void demonstrateMemoryManagement() {
  print('Memory management in FFI:');
  print('- Use calloc.allocate() or calloc<T>() to allocate');
  print('- Always free allocated memory with calloc.free()');
  print('- Be careful with pointer lifetime');
  print('- Use try-finally for cleanup');

  print('\nSafe memory allocation pattern (demonstration):');
  print('Would allocate array of 10 integers');
  print('Would fill array with squares');
  List<int> squares = List.generate(10, (i) => i * i);
  print('Filled array with squares: $squares');
  print('Would free memory');

  print('\nUsing Arena for automatic cleanup (demonstration):');
  List<double> doubles = [1.1, 2.2, 3.3, 4.4, 5.5];
  print('Would allocate double array: $doubles');
  print('Arena automatically freed');
}

// Arena-like functionality for automatic memory management (demonstration)
void using(void Function(dynamic arena) callback) {
  print('Creating arena for automatic memory management');
  callback('mock_arena');
  print('Arena cleaned up automatically');
}

// 4. Working with strings
void demonstrateStringHandling() {
  print('String handling in FFI:');
  print('- Convert Dart String to C char*');
  print('- Convert C char* back to Dart String');
  print('- Handle UTF-8 encoding/decoding');
  print('- Manage string memory allocation');

  String dartString = 'Hello, FFI World!';
  print('\nOriginal Dart string: "$dartString"');

  print('Would convert to C string');
  print('Would get C string length: ${dartString.length}');
  print('Would convert back to Dart: "$dartString"');
  print('Would free C string memory');

  print('\nString array handling (demonstration):');
  List<String> dartStrings = ['Hello', 'FFI', 'World'];
  print('Original strings: $dartStrings');

  print('Would create C string array');
  for (int i = 0; i < dartStrings.length; i++) {
    print('  [$i]: "${dartStrings[i]}"');
  }
  print('Would free string array');
}

// 5. Structs and complex data
void demonstrateStructs() {
  print('Working with structs:');
  print('- Define struct layout with @Packed annotation');
  print('- Access struct fields directly');
  print('- Allocate and free struct memory');
  print('- Handle nested structs');

  print('\nPoint struct (demonstration):');
  print('Would allocate Point struct');
  print('point.x = 10.5');
  print('point.y = 20.3');
  print('Point: (10.5, 20.3)');
  print('Would free Point memory');

  print('\nRectangle struct (demonstration):');
  print('Would allocate Rectangle struct');
  print('rect.topLeft = Point(0, 0)');
  print('rect.bottomRight = Point(100, 50)');
  print('Rectangle: top-left(0.0, 0.0), bottom-right(100.0, 50.0)');
  print('Width: 100.0, Height: 50.0');
  print('Area: 5000.0');
  print('Would free Rectangle memory');
}

// Define FFI structs (demonstration)
final class Point extends ffi.Struct {
  @ffi.Double()
  external double x;

  @ffi.Double()
  external double y;
}

final class Rectangle extends ffi.Struct {
  external Point topLeft;
  external Point bottomRight;
}

// 6. Arrays and collections
void demonstrateArrays() {
  print('Working with arrays:');
  print('- Allocate fixed-size arrays');
  print('- Access elements by index');
  print('- Convert between Dart Lists and C arrays');
  print('- Handle array bounds safely');

  print('\nInteger array operations (demonstration):');
  List<int> dartArray = [1, 2, 3, 4, 5];
  print('Dart array: $dartArray');
  print('Would create C array from Dart list');
  print('Array sum: ${dartArray.reduce((a, b) => a + b)}');

  print('\nDouble array operations (demonstration):');
  List<double> doubleArray = [1.1, 2.2, 3.3, 4.4, 5.5];
  print('Double array: $doubleArray');
  print('Would process in C');
  print('Average: ${doubleArray.reduce((a, b) => a + b) / doubleArray.length}');
}

// 7. Function pointers and callbacks
void demonstrateFunctionPointers() {
  print('Function pointers and callbacks:');
  print('- Pass Dart functions to C');
  print('- Receive callbacks from C');
  print('- Handle different function signatures');
  print('- Manage callback lifecycle');

  print('\nCallback example (demonstration):');
  print('Comparing 5 and 3:');
  int result = _simulateCallback(5, 3);
  print('Comparison result: $result');

  print('\nMath operation callbacks (demonstration):');
  print('Addition: 10 + 5 = ${_simulateMathCallback(10, 5)}');
  print('Multiplication: 7 * 6 = 42'); // Simulated
}

// Define callback function signatures (demonstration)
typedef CompareFunction = ffi.Int32 Function(ffi.Int32 a, ffi.Int32 b);
typedef MathOperation = ffi.Int32 Function(ffi.Int32 a, ffi.Int32 b);

// Callback implementations
int compareInts(int a, int b) {
  if (a < b) return -1;
  if (a > b) return 1;
  return 0;
}

int addInts(int a, int b) {
  return a + b;
}

int multiplyInts(int a, int b) {
  return a * b;
}

// Simulate calling a callback (normally this would be done by native code)
int _simulateCallback(int a, int b) {
  // In real FFI, this would be called from C code
  return compareInts(a, b);
}

int _simulateMathCallback(int a, int b) {
  // Simulate different operations
  return addInts(a, b);
}

// 8. Error handling in FFI
void demonstrateErrorHandling() {
  print('Error handling in FFI:');
  print('- Check for null pointers');
  print('- Validate memory allocation');
  print('- Handle C function return codes');
  print('- Use try-catch for Dart exceptions');
  print('- Implement proper cleanup in finally blocks');

  print('\nSafe FFI operations (demonstration):');

  try {
    print('Would attempt memory allocation');
    print('Would check if allocation succeeded');
    print('Would perform operations');
    print('Operations completed successfully');
  } catch (e) {
    print('Error occurred: $e');
  } finally {
    print('Would cleanup resources');
  }

  print('\nValidation patterns (demonstration):');
  print('Would validate pointer is not null');
  print('Would check array bounds');
  print('Would verify function return codes');
}

// 9. Real-world examples
void demonstrateRealWorldExamples() {
  print('Real-world FFI applications:');
  print('- Image processing libraries');
  print('- Mathematical computations');
  print('- Database drivers');
  print('- System APIs');
  print('- Game engines');

  _simulateImageProcessing();
  _simulateMathLibrary();
  _simulateDataSerialization();
}

void _simulateImageProcessing() {
  print('\nImage Processing Example (simulation):');
  print('Would load image processing library');
  print('Would allocate image buffer (1920x1080x4 bytes)');
  int width = 1920, height = 1080, channels = 4;
  int totalBytes = width * height * channels;
  print('Image size: ${width}x$height, Total bytes: $totalBytes');

  print('Would apply blur filter');
  print('Would adjust brightness');
  print('Would save processed image');
  print('Would free image buffer');
}

void _simulateMathLibrary() {
  print('\nMath Library Example (simulation):');
  print('Would load BLAS/LAPACK library');

  List<double> matrix = [1, 2, 3, 4];
  print('Matrix: $matrix');
  print('Would perform matrix multiplication');
  print('Would calculate eigenvalues');
  print('Result computed efficiently in C');
}

void _simulateDataSerialization() {
  print('\nData Serialization Example (simulation):');
  print('Would serialize Dart object to C struct');

  Map<String, dynamic> person = {
    'name': 'John Doe',
    'age': 30,
    'email': 'john@example.com',
  };
  print('Dart object: $person');
  print('Would convert to PersonData struct');
  print('Would write to binary format');
  print('Would read back and convert to Dart');
}

// Data structure for serialization example (demonstration)
final class PersonData extends ffi.Struct {
  @ffi.Array(32)
  external ffi.Array<ffi.Uint8> name;

  @ffi.Int32()
  external int age;

  @ffi.Array(64)
  external ffi.Array<ffi.Uint8> email;
}

// 10. Best practices
void demonstrateBestPractices() {
  print('FFI Best Practices:');
  print('1. Always validate pointers before use');
  print('2. Use arena/RAII for automatic cleanup');
  print('3. Minimize FFI calls (batch operations)');
  print('4. Handle platform differences');
  print('5. Use proper error handling');
  print('6. Test on all target platforms');
  print('7. Document memory ownership clearly');
  print('8. Use typed pointers when possible');
  print('9. Avoid passing large structs by value');
  print('10. Profile performance critical paths');
}
