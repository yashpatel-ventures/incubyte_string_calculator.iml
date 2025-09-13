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

}
