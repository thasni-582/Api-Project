import 'dart:io';

void main() {
  // Getting user input
  stdout.write("Enter a string: ");
  String? input = stdin.readLineSync();

  if (input == null || input.isEmpty) {
    print("Invalid input. Please enter a non-empty string.");
    return;
  }

  // Convert input to lowercase for case-insensitive comparison
  String original = input.toLowerCase();
  String reversed = original.split('').reversed.join('');

  // Checking if the string is a palindrome
  if (original == reversed) {
    print("Entered string is a palindrome");
  } else {
    print("Entered string is not a palindrome");
  }
}
