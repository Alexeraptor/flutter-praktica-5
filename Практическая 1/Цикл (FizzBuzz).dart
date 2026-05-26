void main() {
  String text = 'Flutter';
  int count = 0;
  String vowels = 'aeiouyAEIOUY';
  
  for (int i = 0; i < text.length; i++) {
    if (vowels.contains(text[i])) count++;
  }
  
  print('Слово: $text');
  print('Гласных букв: $count');
}