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
