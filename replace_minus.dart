void main() {
  String text = "Hello Dart Programm";
  String result = "";

  for (int i = 0; i < text.length; i++) {
    if (text[i] == ' ') {
      result += '-';
    } else {
      result += text[i];
    }
  }
  print(result);
}
