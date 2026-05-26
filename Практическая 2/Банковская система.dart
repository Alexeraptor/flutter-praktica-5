import 'dart:math';

void main() {
  var bank = Bank();
  var a1 = bank.addAccount('Анна');
  var a2 = bank.addAccount('Борис');

  a1.deposit(1500);
  a1.displayBalance();

  try {
    bank.transfer(a1.accountNumber, a2.accountNumber, 600);
    a1.displayBalance();
    a2.displayBalance();
  } catch (e) {
    print('❌ Ошибка: $e');
  }
}

class BankAccount {
  final String accountNumber;
  double balance = 0;
  final String ownerName;

  BankAccount(this.ownerName)
      // Безопасная генерация 10-значного номера
      : accountNumber = List.generate(10, (_) => Random().nextInt(10)).join();

  void deposit(double amount) {
    if (amount <= 0) throw ArgumentError('Сумма должна быть > 0');
    balance += amount;
  }

  void withdraw(double amount) {
    if (amount <= 0 || amount > balance) throw StateError('Недостаточно средств');
    balance -= amount;
  }

  void displayBalance() => print('💳 $ownerName ($accountNumber): $balance');
}

class Bank {
  final List<BankAccount> accounts = [];

  BankAccount addAccount(String ownerName) {
    var acc = BankAccount(ownerName);
    accounts.add(acc);
    return acc;
  }

  BankAccount? findAccount(String number) {
    for (var a in accounts) {
      if (a.accountNumber == number) return a;
    }
    return null;
  }

  void transfer(String from, String to, double amount) {
    var s = findAccount(from);
    var r = findAccount(to);
    if (s == null || r == null) throw ArgumentError('Один из счетов не найден');
    
    s.withdraw(amount);
    r.deposit(amount);
    print('✅ Перевод $amount выполнен');
  }
}