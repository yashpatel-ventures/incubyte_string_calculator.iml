int add(String numbers) {
  if (numbers.isEmpty) {
    return 0;
  }

  //Split number by the comma into list
  final parts = numbers.split(',');

  //Convert to int and doing sum
  final values = parts.map(int.parse).toList();
  return values.reduce((a, b) => a + b);
}
