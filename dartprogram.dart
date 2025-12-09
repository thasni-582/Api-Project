void main() {
  Student s1 = Student(name: "Thasni", place: "Malappuram", phone: 9539232632);
  print(s1.name);
  print(s1.place);
  print(s1.phone);
}

class Student {
  String name;
  String place;
  int phone;

  Student({required this.name, required this.place, required this.phone});
}
