void main() {
  var m1 = Matrix([[1, 2], [3, 4]]);
  var m2 = Matrix([[5, 6], [7, 8]]);

  print('Матрица A:\n$m1\n');
  print('Матрица B:\n$m2\n');
  print('A + B:\n${m1.add(m2)}\n');
  print('A * 3:\n${m1.mulScalar(3)}\n');
  print('A × B:\n${m1.mulMatrix(m2)}');
}

class Matrix {
  final List<List<double>> data;
  final int rows, cols;

  Matrix(this.data)
      : rows = data.length,
        cols = data[0].length;

  Matrix add(Matrix o) => _map((r, c) => data[r][c] + o.data[r][c]);
  Matrix mulScalar(double s) => _map((r, c) => data[r][c] * s);

  Matrix mulMatrix(Matrix o) {
    if (cols != o.rows) throw FormatException('Несовместимые размеры');
    return Matrix(List.generate(rows, (i) => List.generate(o.cols, (j) {
      double sum = 0;
      for (int k = 0; k < cols; k++) sum += data[i][k] * o.data[k][j];
      return sum;
    })));
  }

  Matrix _map(double Function(int r, int c) f) =>
      Matrix(List.generate(rows, (i) => List.generate(cols, (j) => f(i, j))));

  @override
  String toString() => data.map((r) => r.map((v) => v.toStringAsFixed(1).padLeft(5)).join('')).join('\n');
}