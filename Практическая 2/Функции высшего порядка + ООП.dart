import 'dart:math';

void main() {
  var proc = MathProcessor([1.0, 2.0, 3.0, 4.0]);
  print('Исходный: ${proc.numbers}');
  print('Квадраты: ${proc.process((x) => x * x)}');
  print('Случайные: ${MathProcessor.getRandomNumbers(5)}');
}

class MathProcessor {
  final List<double> numbers;
  MathProcessor(this.numbers);

  List<double> process(double Function(double) handler) => numbers.map(handler).toList();

  static List<double> getRandomNumbers(int count) =>
      List.generate(count, (_) => Random().nextDouble() * 100);
}