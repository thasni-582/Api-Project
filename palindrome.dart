void main() {
  String text = "Thasni";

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
    print("Not Palindrome");
  }
}
