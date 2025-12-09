void main() {
  String text = "sdfgfghghgsd";

  for (int i = 0; i < text.length; i++) {
    int count = 0;

    for (int j = 0; j < text.length; j++) {
      if (text[i] == text[j]) {
        count++;
      }
    }
    if (count == 1) {
      print("First nonrepeated character ${text[i]}");
      return;
    }
  }
  print("No non repeated charectr");
}
