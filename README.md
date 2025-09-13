# incubyte_string_calculator

This project is an implementation of the **String Calculator Kata** using **Test Driven Development (TDD)** in **Dart/Flutter**.

The goal is to demonstrate clean code practices, modular design, and an iterative TDD workflow.

---

## Problem Statement

Implement a method with the following signature:

```dart
int add(String numbers);
```

### Rules:
1. An empty string should return `0`.
2. A single number should return the number itself.
3. Two numbers, comma-separated, should return their sum.
4. The method can handle **any amount of numbers**.
5. The method can handle **new lines** (`\n`) between numbers as well as commas.  
   Example: `"1\n2,3"` → `6`
6. Support **custom delimiters**:  
   Syntax → `"//[delimiter]\n[numbers…]"`  
   Example: `"//;\n1;2"` → `3`
7. Calling `add` with **negative numbers** should throw an exception:
   ```
   Negative numbers not allowed: -2, -5
   ```

---

## Project Structure

```
incubyte_string_calculator/
├── lib/
│   └── calculator.dart         # String calculator implementation
├── test/
│   └── calculator_test.dart    # Unit tests written using TDD
├── pubspec.yaml
├── README.md
```

---

## Implementation

### `calculator.dart`

```dart
int add(String input) {
  if (input.isEmpty) return 0;

  // Parse delimiter and numbers
  final delimiter = _extractDelimiter(input);
  final numbersSection = _extractNumbersSection(input);

  // Split into integers
  final numbers = _parseNumbers(numbersSection, delimiter);

  // Check negatives
  _validateNoNegatives(numbers);

  // Return sum
  return numbers.fold(0, (sum, n) => sum + n);
}

// Extract delimiter (default: comma + newline)
String _extractDelimiter(String input) {
  if (input.startsWith('//')) {
    final newlineIndex = input.indexOf('\n');
    return RegExp.escape(input.substring(2, newlineIndex));
  }
  return r'[,]';
}

// Extract numbers section
String _extractNumbersSection(String input) {
  if (input.startsWith('//')) {
    final newlineIndex = input.indexOf('\n');
    return input.substring(newlineIndex + 1);
  }
  return input;
}

// Convert to integers
List<int> _parseNumbers(String numbersSection, String delimiter) {
  return numbersSection
      .split(RegExp(delimiter))
      .map((n) => int.parse(n))
      .toList();
}

// Validate negatives
void _validateNoNegatives(List<int> numbers) {
  final negatives = numbers.where((n) => n < 0).toList();
  if (negatives.isNotEmpty) {
    throw Exception('Negative numbers not allowed: ${negatives.join(', ')}');
  }
}
```

---

## Unit Tests

### `calculator_test.dart`

```dart
import 'package:flutter_test/flutter_test.dart';
import 'package:incubyte_string_calculator/calculator.dart';

void main() {
  test('empty string returns 0', () {
    expect(add(''), 0);
  });

  test('single number returns itself', () {
    expect(add('1'), 1);
  });

  test('two numbers comma separated', () {
    expect(add('1,2'), 3);
  });

  test('multiple comma separated numbers', () {
    expect(add('1,2,3,4,5'), 15);
  });

  test('supports newline as separator', () {
    expect(add('1\n2,3'), 6);
  });

  test('supports custom delimiter syntax //;\\n', () {
    expect(add('//;\n1;2'), 3);
  });
}
```

---

## Running the Project

### 1. Clone the Repository
```bash
git clone https://github.com/yashpatel-ventures/incubyte_string_calculator.iml.git
cd incubyte_string_calculator
```

### 2. Install Dependencies
```bash
flutter pub get
```

### 3. Run Tests
```bash
flutter test
```

---

## 💡 Example Usage

```dart
void main() {
  print(add(""));           // 0
  print(add("1"));          // 1
  print(add("1,2,3"));      // 6
  print(add("1\n2,3"));    // 6
  print(add("//;\n1;2"));  // 3
}
```

---

## 🔄 TDD Workflow Followed

- Wrote a failing test first
- Implemented minimal code to pass the test
- Refactored for readability and modularity
- Repeated for each new case (`empty`, `single`, `two`, `multiple`, `newline`, `custom delimiter`, `negatives`)
- Committed frequently to show evolution of solution
