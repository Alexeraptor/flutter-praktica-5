import 'dart:math';

void main() {
  var c = Shape.fromJson({'type': 'circle', 'radius': 5.0});
  var r = Shape.fromJson({'type': 'rectangle', 'width': 4.0, 'height': 6.0});
  print('Площадь круга: ${c.area()}');
  print('Площадь прямоугольника: ${r.area()}');
}

abstract class Shape {
  double area();
  static Shape fromJson(Map<String, dynamic> json) {
    if (json['type'] == 'circle') return Circle(json['radius']);
    if (json['type'] == 'rectangle') return Rectangle(json['width'], json['height']);
    throw ArgumentError('Неизвестный тип');
  }
}

class Circle extends Shape {
  final double radius;
  Circle(this.radius);
  @override double area() => pi * radius * radius;
}

class Rectangle extends Shape {
  final double width, height;
  Rectangle(this.width, this.height);
  @override double area() => width * height;
}