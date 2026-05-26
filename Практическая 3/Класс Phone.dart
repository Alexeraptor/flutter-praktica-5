void main() {
  var p1 = Phone('+79001112233', 'iPhone 15', 0.17);
  var p2 = Phone.two('+79004445566', 'Samsung S24');
  var p3 = Phone.empty();

  print('1: ${p1.number} | ${p1.model} | ${p1.weight}');
  print('2: ${p2.number} | ${p2.model} | ${p2.weight}');
  print('3: ${p3.number} | ${p3.model} | ${p3.weight}\n');

  p1.receiveCall('Ivan'); print('Num: ${p1.getNumber()}');
  p2.receiveCall('Maria'); print('Num: ${p2.getNumber()}');
  p3.receiveCall('Oleg');  print('Num: ${p3.getNumber()}\n');

  p1.sendMessage(['111', '222', '333']);
}

class Phone {
  // 🔹 Инициализация полей по умолчанию (решает проблему null-safety)
  String number = '';
  String model = '';
  double weight = 0.0;

  // Конструктор с 3 параметрами
  Phone(String n, String m, double w) {
    number = n;
    model = m;
    weight = w;
  }

  // Конструктор с 2 параметрами (именованный)
  Phone.two(String n, String m) {
    number = n;
    model = m;
    weight = 0.0;
  }

  // Конструктор без параметров (именованный)
  Phone.empty() {
    number = 'Unknown';
    model = 'Unknown';
    weight = 0.0;
  }

  void receiveCall(String name) => print('Calling $name');
  String getNumber() => number;
  void sendMessage(List<String> phones) => print('SMS to: ${phones.join(", ")}');
}