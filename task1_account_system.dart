class Account {
  String ownerName;
  double balance;

  Account(this.ownerName, this.balance);

  void deposit(double amount) {
    if (amount <= 0) {
      print("Invalid amount");
      return;
    }
    balance += amount;
    print("$ownerName deposited $amount, balance = $balance");
  }

  void withdraw(double amount) {
    if (amount <= 0) {
      print("Invalid amount");
    } else if (amount > balance) {
      print("$ownerName: not enough money");
    } else {
      balance -= amount;
      print("$ownerName withdrew $amount, balance = $balance");
    }
  }

  void showInfo() {
    print("Owner: $ownerName, Balance: $balance");
  }
}

class SavingsAccount extends Account {
  double interestRate;

  SavingsAccount(String name, double balance, this.interestRate)
      : super(name, balance);

  void addInterest() {
    double interest = balance * interestRate;
    balance += interest;
    print("Interest added: $interest, balance = $balance");
  }

  @override
  void showInfo() {
    print("Savings -> Owner: $ownerName, Balance: $balance, Rate: $interestRate");
  }
}

class CheckingAccount extends Account {
  double withdrawlFee;

  CheckingAccount(String name, double balance, this.withdrawlFee)
      : super(name, balance);

  @override
  void withdraw(double amount) {
    if (amount <= 0) {
      print("Invalid amount");
    } else if (amount + withdrawlFee > balance) {
      print("$ownerName: not enough money (fee is $withdrawlFee)");
    } else {
      balance -= amount + withdrawlFee;
      print("$ownerName withdrew $amount + fee $withdrawlFee, balance = $balance");
    }
  }

  @override
  void showInfo() {
    print("Checking -> Owner: $ownerName, Balance: $balance, Fee: $withdrawlFee");
  }
}

void main() {
  SavingsAccount savings = SavingsAccount("Ahmed", 1000, 0.05);
  CheckingAccount checking = CheckingAccount("Sara", 500, 10);

  print("--- Savings Account ---");
  savings.deposit(200);
  savings.withdraw(100);
  savings.addInterest();

  print("\n--- Checking Account ---");
  checking.deposit(100);
  checking.withdraw(200);
  checking.withdraw(1000);

  print("\n--- Polymorphism ---");
  List<Account> accounts = [savings, checking];

  for (Account acc in accounts) {
    acc.withdraw(50);
    acc.showInfo();
  }
}
