class BankAcc {
  double _balance =0;

  double get balance => _balance;

  set balance(double amount){
    if (amount < 0){
      print("eror amount ");
    }else{
      _balance = amount;
    }
  }
  void deposit(double amount){
    if (amount > 0) {
      _balance+=amount;
    }
  }
}
void main(){
  var account = BankAcc();
  account.deposit(1900);
  account.balance = -500;
  print("ยอดเงินคงเหลือ: ${account.balance}");
}