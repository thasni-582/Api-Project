class Student {
  static String schoolName = "Peace Public School";

  String name;
  int age;
  Student({required this.name, required this.age});

  void showDetails() {
    print("Name $name");
    print("Age $age");
    print("School:$schoolName");
  }
}

void main() {
  Student s1 = Student(name: "Anu", age: 35);
  Student s2 = Student(name: "Thasni", age: 35);
  Student s3 = Student(name: "Riya", age: 34);

  s1.showDetails();
  s2.showDetails();
  s3.showDetails();
}
