void main() {
  List<int> numbers = [3, 6, 5, 8, 4, 1];
  List<int> descnding = [];
  for (int i = 0; i < numbers.length; i++) {
    int MaxIndex = i;
    for (int j = i; j < numbers.length; j++) {
      if (numbers[j] > numbers[MaxIndex]) {
        MaxIndex = j;
      }
    }
    int temp = numbers[i];
    numbers[i] = numbers[MaxIndex];
    numbers[MaxIndex] = temp;
    descnding.add(numbers[i]);
  }
  print(descnding);
}
