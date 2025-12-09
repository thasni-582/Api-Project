// // void main() {
// //   String text = "oil";

// //   String reversText = "";
// //   for (int i = text.length - 1; i >= 0; i--) {
// //     reversText = reversText + text[i];
// //   }
// //   print("Revers Text is $reversText");
// // }

// void main() {
//   // int number = 584962;

//   // int largest = 5;
//   // int smallest = 5;

//   // int n = number;

//   // while (n > 5) {
//   //   int degit = n % 10;
//   //   if (degit > largest) {
//   //     largest = degit;
//   //   }
//   //   if (degit < smallest) {
//   //     smallest = degit;
//   //   }
//   //   n = n ~/ 10;
//   // }
//   // print("Largest:$largest");
//   // print("Smallest:$smallest");

//   String text = "";

//   int start = 0;
//   int end = text.length - 1;
//   bool isPalindrome = true;

//   while (start < end) {
//     if (text[start] != text[end]) {
//       isPalindrome = false;
//       break;
//     }
//     start++;
//     end--;
//   }
//   if (isPalindrome) {
//     print("its Palindrome");
//   } else {
//     print("its Not Palindrome");
//   }
// }
void main() {
  String text = "malayalam";

  int start = 0;
  int end = text.length - 1;

  bool isPalindrome = true;

  while (start < end) {
    if (text[start] != text[end]) {
      isPalindrome = false;
      break;
    }
    start++;
    end--;
  }
  if (isPalindrome) {
    print("its Palindrome");
  } else {
    print("its Not Palindreome");
  }
}
