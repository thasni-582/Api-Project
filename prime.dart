void main() {
  // int number = 5;
  // bool isPrime = true;

  // if (number <= 1) {
  //   isPrime = false;
  // } else {
  //   for (int i = 2; i < number; i++) {
  //     if (number % i == 0) {
  //       isPrime = false;
  //       break;
  //     }
  //   }
  // }
  // if (isPrime) {
  //   print("$number is Prime");
  // } else {
  //   print("$number is Not prime");
  // }
  int n = 20;
  List<int> prime = [];
  for (int i = 2; i <= n; i++) {
    bool isPrime = true;
    for (int j = 2; j < i; j++) {
      if (i % j == 0) {
        isPrime = false;
        break;
      }
    }
    if (isPrime) {
      prime.add(i);
    }
  }
  print("Prime numbers up to $n $prime");
}
