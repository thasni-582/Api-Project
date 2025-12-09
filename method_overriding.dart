class Student {
  void name() {
    print("My Name is Anu");
  }
}

class StudentDetails extends Student {
  @override
  void name() {
    print("My name is Thasni");
  }
}

void main() {
  StudentDetails sd1 = StudentDetails();
  Student().name();
  sd1.name();
}
