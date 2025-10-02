/// Lesson 24: Packages and Libraries - Creating and Using Dart Packages
///
/// This lesson covers:
/// - Understanding Dart packages
/// - Creating packages with pubspec.yaml
/// - Package structure and organization
/// - Publishing to pub.dev
/// - Versioning and dependencies
/// - Creating reusable libraries
/// - Documentation and examples
/// - Testing packages
/// - Package maintenance
/// - Best practices
library;

void main() {
  print('=== Lesson 24: Packages and Libraries ===\n');

  // 1. Package fundamentals
  print('1. Package fundamentals:');
  demonstratePackageFundamentals();
  print('---');

  // 2. Package structure
  print('2. Package structure:');
  demonstratePackageStructure();
  print('---');

  // 3. pubspec.yaml configuration
  print('3. pubspec.yaml configuration:');
  demonstratePubspecConfiguration();
  print('---');

  // 4. Creating libraries
  print('4. Creating libraries:');
  demonstrateCreatingLibraries();
  print('---');

  // 5. Export and import patterns
  print('5. Export and import patterns:');
  demonstrateExportImportPatterns();
  print('---');

  // 6. Package dependencies
  print('6. Package dependencies:');
  demonstratePackageDependencies();
  print('---');

  // 7. Versioning strategies
  print('7. Versioning strategies:');
  demonstrateVersioningStrategies();
  print('---');

  // 8. Documentation and examples
  print('8. Documentation and examples:');
  demonstrateDocumentationAndExamples();
  print('---');

  // 9. Publishing and maintenance
  print('9. Publishing and maintenance:');
  demonstratePublishingAndMaintenance();
  print('---');

  // 10. Best practices
  print('10. Best practices:');
  demonstrateBestPractices();
  print('---');
}

// 1. Package fundamentals
void demonstratePackageFundamentals() {
  print('What are Dart packages?');
  print('- Reusable units of code');
  print('- Shared libraries and tools');
  print('- Managed by pub package manager');
  print('- Distributed via pub.dev');

  print('\nTypes of packages:');
  print('- Library packages: Provide reusable code');
  print('- Application packages: Executable applications');
  print('- Plugin packages: Platform-specific functionality');
  print('- Tool packages: Command-line tools and utilities');

  print('\nPackage ecosystem:');
  print('- pub.dev: Official package repository');
  print('- pub tool: Package manager (part of Dart SDK)');
  print('- pubspec.yaml: Package configuration file');
  print('- .pub-cache: Local package cache');

  print('\nCommon package commands:');
  print('- dart pub get: Install dependencies');
  print('- dart pub upgrade: Update dependencies');
  print('- dart pub add <package>: Add new dependency');
  print('- dart pub remove <package>: Remove dependency');
  print('- dart pub publish: Publish package to pub.dev');
  print('- dart pub deps: Show dependency tree');
}

// 2. Package structure
void demonstratePackageStructure() {
  print('Standard package structure:');

  String packageStructure = '''
my_package/
├── lib/                     # Main library code
│   ├── my_package.dart      # Main library file
│   ├── src/                 # Private implementation
│   │   ├── models/          # Data models
│   │   ├── services/        # Business logic
│   │   └── utils/           # Utility functions
│   └── extensions/          # Public extensions
├── bin/                     # Executable scripts
├── test/                    # Test files
├── example/                 # Usage examples
├── doc/                     # Additional documentation
├── tool/                    # Development tools
├── web/                     # Web demo (if applicable)
├── pubspec.yaml             # Package configuration
├── README.md                # Package description
├── CHANGELOG.md             # Version history
└── LICENSE                  # License file
''';

  print(packageStructure);

  print('Key directories explained:');
  print('- lib/: Contains the public API and implementation');
  print('- lib/src/: Private code, not exported by default');
  print('- test/: Unit and integration tests');
  print('- example/: Demonstrates package usage');
  print('- bin/: Executable scripts that can be run globally');

  print('\nNaming conventions:');
  print('- Package names: lowercase_with_underscores');
  print('- Library files: match package name');
  print('- Private files: prefix with underscore');
  print('- Constants: SCREAMING_SNAKE_CASE');
  print('- Classes: PascalCase');
  print('- Functions/variables: camelCase');
}

// 3. pubspec.yaml configuration
void demonstratePubspecConfiguration() {
  print('pubspec.yaml structure and options:');

  String pubspecExample = '''
name: my_awesome_package
description: A fantastic package that does amazing things
version: 1.2.3+4
repository: https://github.com/user/my_awesome_package
homepage: https://mypackage.dev
documentation: https://docs.mypackage.dev
issue_tracker: https://github.com/user/my_awesome_package/issues

environment:
  sdk: '>=3.0.0 <4.0.0'
  flutter: '>=3.10.0'

dependencies:
  http: ^1.1.0
  meta: ^1.9.0
  collection: ^1.17.0

dev_dependencies:
  test: ^1.24.0
  build_runner: ^2.4.0
  json_annotation: ^4.8.0
  json_serializable: ^6.6.0
  lints: ^2.1.0

dependency_overrides:
  some_package: ^2.0.0

executables:
  my_tool: my_tool
  
topics:
  - utilities
  - networking
  - json

platforms:
  android:
  ios:
  linux:
  macos:
  web:
  windows:

screenshots:
  - description: 'Package in action'
    path: screenshots/demo.png

funding:
  - https://github.com/sponsors/username
''';

  print(pubspecExample);

  print('\nKey pubspec.yaml fields:');
  print('- name: Package identifier (must be unique on pub.dev)');
  print('- description: Brief package description');
  print('- version: Semantic version (major.minor.patch+build)');
  print('- environment: Dart/Flutter SDK constraints');
  print('- dependencies: Runtime dependencies');
  print('- dev_dependencies: Development-only dependencies');
  print('- executables: Command-line tools provided');
  print('- topics: Searchable keywords');
  print('- platforms: Supported platforms');

  print('\nVersion constraints:');
  print('- ^1.2.3: Compatible with 1.2.3, allows updates to <2.0.0');
  print('- >=1.2.3 <2.0.0: Explicit range');
  print('- any: Any version (not recommended)');
  print('- 1.2.3: Exact version');
}

// 4. Creating libraries
void demonstrateCreatingLibraries() {
  print('Creating a library structure:');

  // Example library main file
  print('\nlib/my_package.dart (main library file):');
  String mainLibrary = '''
/// A comprehensive utility package for Dart applications.
/// 
/// This library provides utilities for string manipulation,
/// mathematical operations, and data validation.
library my_package;

// Export public APIs
export 'src/string_utils.dart';
export 'src/math_utils.dart';
export 'src/validators.dart';

// Export extensions
export 'extensions/string_extensions.dart';
export 'extensions/number_extensions.dart';

// Optionally export specific classes/functions
export 'src/models/result.dart' show Result, Success, Failure;
''';
  print(mainLibrary);

  // Example implementation file
  print('\nlib/src/string_utils.dart (implementation):');
  String stringUtils = '''
/// Utility functions for string manipulation.
class StringUtils {
  StringUtils._(); // Private constructor to prevent instantiation
  
  /// Capitalizes the first letter of each word.
  static String titleCase(String input) {
    return input.split(' ')
        .map((word) => word.isEmpty ? word : 
             word[0].toUpperCase() + word.substring(1).toLowerCase())
        .join(' ');
  }
  
  /// Checks if a string is a valid email address.
  static bool isValidEmail(String email) {
    return RegExp(r'^[\\w-\\.]+@([\\w-]+\\.)+[\\w-]{2,4}\$').hasMatch(email);
  }
  
  /// Truncates a string to the specified length.
  static String truncate(String input, int maxLength, {String suffix = '...'}) {
    if (input.length <= maxLength) return input;
    return input.substring(0, maxLength - suffix.length) + suffix;
  }
}
''';
  print(stringUtils);

  // Example model
  print('\nlib/src/models/result.dart (data model):');
  String resultModel = '''
/// Represents the result of an operation that can succeed or fail.
abstract class Result<T> {
  const Result();
  
  /// Creates a successful result.
  factory Result.success(T value) = Success<T>;
  
  /// Creates a failed result.
  factory Result.failure(String error) = Failure<T>;
  
  /// Whether this result represents a success.
  bool get isSuccess;
  
  /// Whether this result represents a failure.
  bool get isFailure => !isSuccess;
  
  /// Gets the value if successful, throws if failed.
  T get value;
  
  /// Gets the error message if failed, throws if successful.
  String get error;
  
  /// Maps the value if successful, returns unchanged if failed.
  Result<U> map<U>(U Function(T) mapper);
}

/// Successful result implementation.
class Success<T> extends Result<T> {
  final T _value;
  
  const Success(this._value);
  
  @override
  bool get isSuccess => true;
  
  @override
  T get value => _value;
  
  @override
  String get error => throw StateError('Success has no error');
  
  @override
  Result<U> map<U>(U Function(T) mapper) => Result.success(mapper(_value));
  
  @override
  String toString() => 'Success(\$_value)';
}

/// Failed result implementation.
class Failure<T> extends Result<T> {
  final String _error;
  
  const Failure(this._error);
  
  @override
  bool get isSuccess => false;
  
  @override
  T get value => throw StateError('Failure has no value');
  
  @override
  String get error => _error;
  
  @override
  Result<U> map<U>(U Function(T) mapper) => Result.failure(_error);
  
  @override
  String toString() => 'Failure(\$_error)';
}
''';
  print(resultModel);
}

// 5. Export and import patterns
void demonstrateExportImportPatterns() {
  print('Export and import patterns:');

  print('\n1. Basic exports:');
  String basicExports = '''
// Export everything from a file
export 'src/utils.dart';

// Export specific declarations
export 'src/models.dart' show User, Product;

// Export everything except specific declarations
export 'src/services.dart' hide InternalService;

// Re-export with prefix
export 'src/api.dart' as api;
''';
  print(basicExports);

  print('\n2. Conditional exports:');
  String conditionalExports = '''
// Export different implementations based on platform
export 'src/io_implementation.dart' if (dart.library.io) 'src/io_implementation.dart';
export 'src/web_implementation.dart' if (dart.library.js) 'src/web_implementation.dart';
export 'src/default_implementation.dart';
''';
  print(conditionalExports);

  print('\n3. Import patterns:');
  String importPatterns = '''
// Basic import
import 'package:my_package/my_package.dart';

// Import with prefix
import 'package:my_package/my_package.dart' as pkg;

// Import specific declarations
import 'package:my_package/my_package.dart' show StringUtils, Result;

// Import everything except specific declarations
import 'package:my_package/my_package.dart' hide InternalClass;

// Deferred import (for code splitting)
import 'package:my_package/my_package.dart' deferred as pkg;
''';
  print(importPatterns);

  print('\n4. Library organization example:');
  String libraryOrg = '''
// lib/my_package.dart - Main library
library my_package;

export 'src/core/core.dart';
export 'src/utils/utils.dart';
export 'src/extensions/extensions.dart';

// lib/src/core/core.dart - Core functionality
export 'models.dart';
export 'services.dart';
export 'repositories.dart';

// lib/src/utils/utils.dart - Utilities
export 'string_utils.dart';
export 'math_utils.dart';
export 'date_utils.dart';

// lib/src/extensions/extensions.dart - Extensions
export 'string_extensions.dart';
export 'list_extensions.dart';
''';
  print(libraryOrg);
}

// 6. Package dependencies
void demonstratePackageDependencies() {
  print('Managing package dependencies:');

  print('\n1. Dependency types:');
  print('- dependencies: Required at runtime');
  print('- dev_dependencies: Only needed for development');
  print('- dependency_overrides: Force specific versions');

  print('\n2. Version constraints:');
  String versionConstraints = '''
dependencies:
  # Caret constraint: allows compatible updates
  http: ^1.1.0              # >=1.1.0 <2.0.0
  
  # Range constraint: explicit boundaries
  meta: '>=1.7.0 <2.0.0'
  
  # Exact version: no updates allowed
  crypto: 3.0.3
  
  # Git dependency: from repository
  my_utils:
    git:
      url: https://github.com/user/my_utils.git
      ref: main               # branch, tag, or commit
      path: packages/utils    # subdirectory (optional)
  
  # Path dependency: local development
  local_package:
    path: ../local_package
  
  # Hosted dependency: from custom pub server
  company_package:
    hosted:
      name: company_package
      url: https://pub.company.com
    version: ^1.0.0
''';
  print(versionConstraints);

  print('\n3. Development dependencies:');
  String devDeps = '''
dev_dependencies:
  # Testing
  test: ^1.24.0
  mockito: ^5.4.0
  
  # Code generation
  build_runner: ^2.4.0
  json_serializable: ^6.6.0
  
  # Linting and formatting
  lints: ^2.1.0
  dart_code_metrics: ^5.7.0
  
  # Documentation
  dartdoc: ^6.2.0
  
  # Performance testing
  benchmark_harness: ^2.2.0
''';
  print(devDeps);

  print('\n4. Dependency management commands:');
  print('- dart pub get: Install/update dependencies');
  print('- dart pub upgrade: Upgrade to latest compatible versions');
  print('- dart pub upgrade --major-versions: Allow major version updates');
  print('- dart pub add package_name: Add new dependency');
  print('- dart pub add --dev test: Add development dependency');
  print('- dart pub remove package_name: Remove dependency');
  print('- dart pub deps: Show dependency tree');
  print('- dart pub outdated: Check for newer versions');
}

// 7. Versioning strategies
void demonstrateVersioningStrategies() {
  print('Semantic versioning (SemVer):');

  print('\nVersion format: MAJOR.MINOR.PATCH+BUILD');
  print('- MAJOR: Breaking changes');
  print('- MINOR: New features (backward compatible)');
  print('- PATCH: Bug fixes (backward compatible)');
  print('- BUILD: Build metadata (optional)');

  print('\nVersioning examples:');
  String versioningExamples = '''
1.0.0      # Initial stable release
1.0.1      # Bug fix
1.1.0      # New feature
1.1.1      # Another bug fix
2.0.0      # Breaking change
2.0.0+1    # Same version, different build
3.0.0-dev  # Pre-release version
3.0.0-beta.1
3.0.0-rc.1
3.0.0      # Final release
''';
  print(versioningExamples);

  print('\nBreaking change guidelines:');
  print('- Removing public APIs');
  print('- Changing method signatures');
  print('- Modifying return types');
  print('- Changing behavior significantly');
  print('- Updating minimum SDK requirements');

  print('\nVersion constraint strategies:');
  String constraintStrategies = '''
# Conservative: Only patch updates
exact_package: 1.2.3

# Flexible: Compatible updates
flexible_package: ^1.2.3    # >=1.2.3 <2.0.0

# Range: Explicit boundaries
range_package: '>=1.2.3 <1.5.0'

# Latest: Any version (risky)
risky_package: any
''';
  print(constraintStrategies);

  print('\nPre-release versioning:');
  print('- 1.0.0-dev: Development version');
  print('- 1.0.0-alpha: Alpha release');
  print('- 1.0.0-beta: Beta release');
  print('- 1.0.0-rc.1: Release candidate');

  print('\nChangelog maintenance:');
  String changelogExample = '''
## 1.2.0
- Added new StringUtils.slugify() method
- Improved error messages in validators
- Fixed memory leak in caching layer

## 1.1.1
- Fixed bug in email validation regex
- Updated documentation examples

## 1.1.0
- Added Result.fold() method
- Added NumberExtensions
- Deprecated old utility functions

## 1.0.0
- Initial stable release
''';
  print(changelogExample);
}

// 8. Documentation and examples
void demonstrateDocumentationAndExamples() {
  print('Package documentation best practices:');

  print('\n1. README.md structure:');
  String readmeStructure = '''
# Package Name

Brief description of what the package does.

## Features

- Feature 1
- Feature 2
- Feature 3

## Getting started

Add this to your package's pubspec.yaml file:

```yaml
dependencies:
  my_package: ^1.0.0
```

## Usage

```dart
import 'package:my_package/my_package.dart';

void main() {
  // Basic usage example
  final result = StringUtils.titleCase('hello world');
  print(result); // Hello World
}
```

## API Reference

### StringUtils

#### titleCase(String input)
Converts a string to title case.

## Additional information

- Repository: [GitHub](https://github.com/user/package)
- Issues: [Bug reports](https://github.com/user/package/issues)
- Contributing: See CONTRIBUTING.md
''';
  print(readmeStructure);

  print('\n2. API documentation with dartdoc:');
  String dartdocExample = '''
/// Utility functions for string manipulation.
/// 
/// This class provides static methods for common string operations
/// like capitalization, validation, and formatting.
/// 
/// Example:
/// ```dart
/// final title = StringUtils.titleCase('hello world');
/// print(title); // Hello World
/// ```
class StringUtils {
  /// Converts [input] to title case.
  /// 
  /// Each word's first letter is capitalized, and the rest are lowercase.
  /// Words are separated by spaces.
  /// 
  /// Example:
  /// ```dart
  /// StringUtils.titleCase('hello WORLD'); // Hello World
  /// StringUtils.titleCase('');            // ''
  /// ```
  /// 
  /// Throws [ArgumentError] if [input] is null.
  static String titleCase(String input) {
    // Implementation...
  }
  
  /// Validates if [email] is a valid email address.
  /// 
  /// Returns `true` if the email format is valid, `false` otherwise.
  /// This uses a simplified regex pattern for validation.
  /// 
  /// Example:
  /// ```dart
  /// StringUtils.isValidEmail('test@example.com'); // true
  /// StringUtils.isValidEmail('invalid.email');    // false
  /// ```
  static bool isValidEmail(String email) {
    // Implementation...
  }
}
''';
  print(dartdocExample);

  print('\n3. Example directory structure:');
  String exampleStructure = '''
example/
├── README.md              # Example documentation
├── basic_usage.dart       # Simple usage examples
├── advanced_usage.dart    # Complex scenarios
├── web_example/           # Web demo
│   ├── index.html
│   ├── main.dart
│   └── styles.css
└── flutter_example/       # Flutter integration
    ├── lib/
    ├── pubspec.yaml
    └── README.md
''';
  print(exampleStructure);

  print('\n4. Example code template:');
  String exampleCode = '''
/// Example demonstrating basic package usage.
import 'package:my_package/my_package.dart';

void main() {
  print('=== String Utils Examples ===');
  
  // Title case conversion
  final title = StringUtils.titleCase('hello world');
  print('Title case: \$title');
  
  // Email validation
  final emails = ['valid@example.com', 'invalid.email'];
  for (final email in emails) {
    final isValid = StringUtils.isValidEmail(email);
    print('\$email is valid: \$isValid');
  }
  
  // String truncation
  final longText = 'This is a very long text that needs truncation';
  final truncated = StringUtils.truncate(longText, 20);
  print('Truncated: \$truncated');
  
  print('\\n=== Result Pattern Examples ===');
  
  // Success case
  final success = Result.success('Hello, World!');
  final mapped = success.map((value) => value.toUpperCase());
  print('Mapped result: \$mapped');
  
  // Failure case
  final failure = Result<String>.failure('Something went wrong');
  print('Failed result: \$failure');
}
''';
  print(exampleCode);
}

// 9. Publishing and maintenance
void demonstratePublishingAndMaintenance() {
  print('Publishing packages to pub.dev:');

  print('\n1. Pre-publication checklist:');
  print('- ✓ Package follows Dart style guidelines');
  print('- ✓ All tests pass');
  print('- ✓ Documentation is complete');
  print('- ✓ pubspec.yaml is properly configured');
  print('- ✓ LICENSE file is included');
  print('- ✓ CHANGELOG.md is up to date');
  print('- ✓ No TODO comments in public APIs');
  print('- ✓ Package analysis passes (dart analyze)');

  print('\n2. Publishing commands:');
  String publishingCommands = '''
# Dry run to check for issues
dart pub publish --dry-run

# Publish to pub.dev
dart pub publish

# Check package score
dart pub deps --style=compact

# Analyze package
dart analyze

# Format code
dart format .

# Run tests
dart test
''';
  print(publishingCommands);

  print('\n3. Package maintenance tasks:');
  print('- Respond to issues and pull requests');
  print('- Update dependencies regularly');
  print('- Fix security vulnerabilities');
  print('- Add new features based on feedback');
  print('- Maintain backward compatibility');
  print('- Update documentation');
  print('- Monitor package health metrics');

  print('\n4. pub.dev package score factors:');
  print('- Follows Dart file conventions');
  print('- Provides documentation');
  print('- Supports multiple platforms');
  print('- Passes static analysis');
  print('- Supports null safety');
  print('- Has up-to-date dependencies');

  print('\n5. Continuous integration example:');
  String ciExample = '''
# .github/workflows/dart.yml
name: Dart CI

on:
  push:
    branches: [ main ]
  pull_request:
    branches: [ main ]

jobs:
  test:
    runs-on: ubuntu-latest
    
    strategy:
      matrix:
        dart-version: ['3.0', '3.1', 'stable']
    
    steps:
    - uses: actions/checkout@v3
    
    - name: Setup Dart SDK
      uses: dart-lang/setup-dart@v1
      with:
        dart-version: \${{ matrix.dart-version }}
    
    - name: Install dependencies
      run: dart pub get
    
    - name: Analyze code
      run: dart analyze --fatal-infos
    
    - name: Format check
      run: dart format --output=none --set-exit-if-changed .
    
    - name: Run tests
      run: dart test --coverage=coverage
    
    - name: Generate coverage report
      run: dart run coverage:format_coverage --lcov --in=coverage --out=coverage/lcov.info --report-on=lib
''';
  print(ciExample);
}

// 10. Best practices
void demonstrateBestPractices() {
  print('Package development best practices:');

  print('\n1. API design principles:');
  print('- Keep APIs simple and intuitive');
  print('- Follow Dart naming conventions');
  print('- Provide clear error messages');
  print('- Use meaningful parameter names');
  print('- Avoid breaking changes when possible');
  print('- Design for extensibility');

  print('\n2. Code organization:');
  print('- Separate public and private APIs');
  print('- Group related functionality');
  print('- Use meaningful file and directory names');
  print('- Keep files focused and cohesive');
  print('- Avoid circular dependencies');

  print('\n3. Testing strategy:');
  print('- Test all public APIs');
  print('- Include edge cases and error conditions');
  print('- Use descriptive test names');
  print('- Maintain high test coverage');
  print('- Test on multiple Dart versions');

  print('\n4. Documentation guidelines:');
  print('- Document all public APIs');
  print('- Provide usage examples');
  print('- Keep documentation up to date');
  print('- Use clear and concise language');
  print('- Include performance considerations');

  print('\n5. Version management:');
  print('- Follow semantic versioning');
  print('- Maintain detailed changelogs');
  print('- Communicate breaking changes clearly');
  print('- Provide migration guides');
  print('- Use pre-release versions for testing');

  print('\n6. Security considerations:');
  print('- Validate all inputs');
  print('- Avoid exposing sensitive information');
  print('- Keep dependencies updated');
  print('- Follow security best practices');
  print('- Report security issues responsibly');

  print('\n7. Performance tips:');
  print('- Profile critical code paths');
  print('- Minimize memory allocations');
  print('- Use efficient algorithms');
  print('- Consider lazy initialization');
  print('- Document performance characteristics');

  print('\n8. Community engagement:');
  print('- Respond to issues promptly');
  print('- Welcome community contributions');
  print('- Provide clear contribution guidelines');
  print('- Maintain a positive community');
  print('- Share knowledge and best practices');

  // Example of a well-structured package API
  print('\n9. Example of good API design:');
  _demonstrateGoodAPIDesign();
}

void _demonstrateGoodAPIDesign() {
  print('Good API design example:');

  String goodApiExample = '''
/// A configurable HTTP client with built-in retry logic.
class HttpClient {
  final Duration timeout;
  final int maxRetries;
  final Duration retryDelay;
  
  /// Creates an HTTP client with the specified configuration.
  /// 
  /// [timeout] defaults to 30 seconds.
  /// [maxRetries] defaults to 3.
  /// [retryDelay] defaults to 1 second.
  const HttpClient({
    this.timeout = const Duration(seconds: 30),
    this.maxRetries = 3,
    this.retryDelay = const Duration(seconds: 1),
  });
  
  /// Sends a GET request to [url].
  /// 
  /// Returns the response body as a string.
  /// Throws [HttpException] if the request fails after all retries.
  Future<String> get(String url) async {
    // Implementation with proper error handling
  }
  
  /// Sends a POST request to [url] with [body].
  /// 
  /// [headers] can be provided for additional request headers.
  /// Returns the response body as a string.
  Future<String> post(
    String url, 
    String body, {
    Map<String, String>? headers,
  }) async {
    // Implementation
  }
}

/// Configuration for HTTP requests.
class RequestConfig {
  final Map<String, String> headers;
  final Duration timeout;
  final bool followRedirects;
  
  const RequestConfig({
    this.headers = const {},
    this.timeout = const Duration(seconds: 30),
    this.followRedirects = true,
  });
  
  /// Creates a copy with modified values.
  RequestConfig copyWith({
    Map<String, String>? headers,
    Duration? timeout,
    bool? followRedirects,
  }) {
    return RequestConfig(
      headers: headers ?? this.headers,
      timeout: timeout ?? this.timeout,
      followRedirects: followRedirects ?? this.followRedirects,
    );
  }
}

/// Exception thrown when HTTP requests fail.
class HttpException implements Exception {
  final String message;
  final int? statusCode;
  final String? url;
  
  const HttpException(this.message, {this.statusCode, this.url});
  
  @override
  String toString() {
    var msg = 'HttpException: \$message';
    if (statusCode != null) msg += ' (status: \$statusCode)';
    if (url != null) msg += ' (url: \$url)';
    return msg;
  }
}
''';
  print(goodApiExample);

  print('\nWhat makes this API good:');
  print('- Clear, descriptive names');
  print('- Comprehensive documentation');
  print('- Sensible defaults');
  print('- Proper error handling');
  print('- Immutable configuration objects');
  print('- Builder pattern support (copyWith)');
  print('- Follows Dart conventions');
}
