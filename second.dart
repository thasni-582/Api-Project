void main() {
  List<int> numbers = [23, 65, 12, 78, 25, 36];
  int largest = numbers[0];
  int secondLargest = numbers[0];
  int thirdLargest = numbers[0];
  for (int num in numbers) {
    if (num > largest) {
      thirdLargest = secondLargest;
      secondLargest = largest;
      largest = num;
    } else if (num > secondLargest && num != largest) {
      thirdLargest = secondLargest;
      secondLargest = num;
    } else if (num > thirdLargest && num != largest) {
      thirdLargest = num;
    }
  }
  print(thirdLargest);
}
