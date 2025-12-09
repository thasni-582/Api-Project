void main() {
  //   showAppName();
  //   print('welcom to $appName');
  // }

  // String appName = 'Plants Collections App';
  // void showAppName() {
  //   print('App Name is $appName');
}

class bankAccount {
  double _balance = 25000;
  void deposit(double amount) {
    if (amount > 0) ;
    _balance += amount;
  }

  double getBalance() {
    return _balance;
  }
}
