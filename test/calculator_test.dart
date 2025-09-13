import 'package:flutter_test/flutter_test.dart';
import 'package:incubyte_string_calculator/calculator.dart';

void main() {
  test('empty string returns 0', () {
    expect(add(''), 0);
  });
}
