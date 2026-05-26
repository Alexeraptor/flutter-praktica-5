import 'dart:io';

void main() {
  print('Введите: число оператор число (пример: 10 / 2)');
  String? line = stdin.readLineSync();
  if (line == null) return;

  List<String> p = line.trim().split(' ');
  if (p.length != 3) { print('❌ Формат: число оператор число'); return; }

  double? a = double.tryParse(p[0]);
  double? b = double.tryParse(p[2]);
  String op = p[1];

  // Null-безопасность + логическая проверка оператора
  if (a == null || b == null || !['+', '-', '*', '/', '%'].contains(op)) {
    print('❌ Некорректные данные'); return;
  }

  // Тернарный оператор + арифметика + проверка деления на 0
  double res = (op == '/' || op == '%') && b == 0
      ? double.nan
      : op == '+' ? a + b
      : op == '-' ? a - b
      : op == '*' ? a * b
      : op == '/' ? a / b
      : a % b;

  print(res.isNaN ? '❌ Деление на ноль невозможно!' : '✅ Результат: $res');
}