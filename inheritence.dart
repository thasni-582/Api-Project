class School {
  String schoolName = "Peace Public School";
  String place = "Malappuram";

  void students() {
    print("Name :$schoolName");
    print("Place : $place");
  }
}

class College extends School {
  String course = "Maths";
  int mark = 80;

  void showDetails() {
    print("Course :$course");
    print("Mark : $mark");
  }
}

void main() {
  College c1 = College();

  c1.students();
  c1.showDetails();
}
    