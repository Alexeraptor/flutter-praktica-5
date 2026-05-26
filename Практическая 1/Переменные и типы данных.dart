void main() {
  String name = 'Алексей';
  int age = 22;
  double avgGrade = 4.75;
  bool isStudent = true;

  print('Имя: $name ${name.runtimeType}');
  print('Возраст: $age ${age.runtimeType}');
  print('Средний балл: $avgGrade ${avgGrade.runtimeType}');
  print('Студент: ${isStudent ? 'да' : 'нет'} ${isStudent.runtimeType}');
}