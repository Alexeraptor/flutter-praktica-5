void main() {
  try {
    var a = Matrix([[1, 2], [3, 4]]);
    var b = Matrix([[5, 6], [7, 8]]);

    print('A:\n$a\n');
    print('A + B:\n${a + b}\n');
    print('A * B:\n${a * b}\n');
    print('A * 2:\n${a * 2}\n');
    print('Транспонирование A:\n${a.transpose()}\n');
    print('det(A): ${a.det()}');
  } catch (e) {
    print('❌ Ошибка: $e');
  }
}

class Matrix {
  final List<List<double>> m;
  Matrix(this.m) {
    if (m.isEmpty || m.any((r) => r.length != m[0].length))
      throw FormatException('Все строки должны быть одинаковой длины');
  }
  int get rows => m.length;
  int get cols => m[0].length;

  Matrix operator +(Matrix o) {
    if (rows != o.rows || cols != o.cols) throw FormatException('Размеры не совпадают для +');
    return _map((r, c) => m[r][c] + o.m[r][c]);
  }

  Matrix operator -(Matrix o) {
    if (rows != o.rows || cols != o.cols) throw FormatException('Размеры не совпадают для -');
    return _map((r, c) => m[r][c] - o.m[r][c]);
  }

  Matrix operator *(dynamic x) {
    if (x is num) return _map((r, c) => m[r][c] * x);
    if (x is Matrix) {
      if (cols != x.rows) throw FormatException('Столбцы первой != строки второй');
      return Matrix(List.generate(rows, (i) => List.generate(x.cols, (j) {
        double s = 0;
        for (int k = 0; k < cols; k++) s += m[i][k] * x.m[k][j];
        return s;
      })));
    }
    throw FormatException('Тип не поддерживается');
  }

  Matrix transpose() => Matrix(List.generate(cols, (i) => List.generate(rows, (j) => m[j][i])));

  double det() {
    if (rows != cols) throw FormatException('Только для квадратных матриц');
    if (rows == 1) return m[0][0];
    if (rows == 2) return m[0][0] * m[1][1] - m[0][1] * m[1][0];
    double res = 0;
    for (int i = 0; i < cols; i++) {
      List<List<double>> sub = [];
      for (int j = 1; j < rows; j++) {
        List<double> row = [];
        for (int k = 0; k < cols; k++) if (k != i) row.add(m[j][k]);
        sub.add(row);
      }
      res += (i.isEven ? 1 : -1) * m[0][i] * Matrix(sub).det();
    }
    return res;
  }

  Matrix _map(double Function(int r, int c) f) =>
      Matrix(List.generate(rows, (i) => List.generate(cols, (j) => f(i, j))));

  @override
  String toString() => m.map((r) => r.map((v) => v.toStringAsFixed(1)).join(' ')).join('\n');
}