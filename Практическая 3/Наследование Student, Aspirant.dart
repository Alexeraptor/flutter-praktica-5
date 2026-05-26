void main() {
  List<Student> people = [
    Student('Иван', 'Иванов', 'ИТ-101', 4.8),
    Student('Мария', 'Петрова', 'ЭК-202', 5.0),
    Aspirant('Алексей', 'Сидоров', 'Физ-303', 4.9, 'Квантовые вычисления'),
    Aspirant('Елена', 'Козлова', 'Хим-404', 5.0, 'Наноматериалы')
  ];

  for (var p in people) {
    print('${p.firstName} ${p.lastName}: ${p.getScholarship()} руб.');
  }
}

class Student {
  String firstName, lastName, group;
  double averageMark;

  Student(this.firstName, this.lastName, this.group, this.averageMark);

  int getScholarship() => averageMark == 5 ? 2000 : 1900;
}

class Aspirant extends Student {
  String scientificWork;
  Aspirant(String fn, String ln, String gr, double am, this.scientificWork)
      : super(fn, ln, gr, am);

  @override
  int getScholarship() => averageMark == 5 ? 2500 : 2200;
}