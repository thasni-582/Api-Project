void main() {
  student(name: "Thasni", age: 35);
}

void student({required String name, required int age}) {
  print("Hai $name, you are $age years old");
}
