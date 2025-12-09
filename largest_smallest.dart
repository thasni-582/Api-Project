void main() {
  int number = 154783;

  int largest = 1;
  int smallest = 1;

  int n = number;

  while (n > 1) {
    int degit = n % 10;
    if (degit > largest) {
      largest = degit;
    }
    if (degit < smallest) {
      smallest = degit;
    }
    n = n ~/ 10;
  }
  print("Largest:$largest");
  print("Smallest:$smallest");
}
