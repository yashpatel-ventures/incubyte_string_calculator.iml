int add(String input) {
  if (input.isEmpty) return 0;

  //Parse delimiter and numbers
  final delimiter = _extractDelimiter(input);
  final numbersSection = _extractNumbersSection(input);

  //Split the numbers string into integers
  final numbers = _parseNumbers(numbersSection, delimiter);

  //Checking negative numbers
  _validateNoNegatives(numbers);

  //Sum the numbers
  return numbers.fold(0, (sum, n) => sum + n);
}

//Extracts the delimiter from input or comma and newline
String _extractDelimiter(String input) {
  if (input.startsWith('//')) {
    final newlineIndex = input.indexOf('\n');
    return RegExp.escape(input.substring(2, newlineIndex));
  }
  return r'[,\n]';
}

//Extracts the numbers from input string
String _extractNumbersSection(String input) {
  if (input.startsWith('//')) {
    final newlineIndex = input.indexOf('\n');
    return input.substring(newlineIndex + 1);
  }
  return input;
}

//Converts the string numbers to a list of integers
List<int> _parseNumbers(String numbersSection, String delimiter) {
  return numbersSection
      .split(RegExp(delimiter))
      .map((n) => int.parse(n))
      .toList();
}

//Throws an exception if negative numbers
void _validateNoNegatives(List<int> numbers) {
  final negatives = numbers.where((n) => n < 0).toList();
  if (negatives.isNotEmpty) {
    throw Exception('Negative numbers not allowed: ${negatives.join(', ')}');
  }
}
