void main() {
  print('От 3 до 10:');
  printRange(3, 10);
  print('\nОт 10 до 3:');
  printRange(10, 3);
}

void printRange(int a, int b) {
  print(a);
  if (a == b) return;
  printRange(a < b ? a + 1 : a - 1, b);
}