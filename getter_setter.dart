class Tembareture {
  double _celsius = 0;

  double get value => _celsius;

  set value(double temp) {
    if (temp >= -273) {
      _celsius = temp;
    } else {
      print("temparatur cannot be less than -273°C");
    }
  }
}

void main() {
  Tembareture t = Tembareture();
  t.value = 30;
  print(t.value);
  t.value = -300;
}
