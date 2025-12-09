class Student {
  String name;
  String place;
  int phone;

  //Normal Constructor
  Student({required this.name, required this.place, required this.phone});

  //Named Constructor
  Student.myDetails(String name, String place, int phone)
    : name = name,
      place = place,
      phone = 123645789;
}

void main() {
  Student s1 = Student(name: "Thasni", place: "Malappuram", phone: 9539232632);
  Student s2 = Student.myDetails("Anu", "Kannur", 0);
  print(s1.name);
  print(s1.place);
  print(s1.phone);
  print(s2.name);
  print(s2.place);
  print(s2.phone);
}
