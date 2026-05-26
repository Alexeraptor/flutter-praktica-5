import 'dart:math';

void main() {
  var p1 = Warrior('Артур');
  var p2 = Mage('Мерлин');
  _battle(p1, p2);
}

void _battle(Character a, Character b) {
  print('⚔️ ${a.name} vs ${b.name}\n');
  while (a.isAlive() && b.isAlive()) {
    _turn(a, b);
    if (a.isAlive() && b.isAlive()) _turn(b, a);
  }
  print('\n🏆 Победил: ${a.isAlive() ? a.name : b.name}');
}

void _turn(Character atk, Character def) {
  int dmg = atk.attack();
  print('${atk.name} бьёт на $dmg урона!');
  def.defend(dmg);
  print('У ${def.name}: ${def.health} HP\n');
}

abstract class Character {
  final String name;
  int health = 100;
  final int level = 1;
  Character(this.name);
  int attack();
  void defend(int damage);
  bool isAlive() => health > 0;
}

class Warrior extends Character {
  Warrior(String n) : super(n);
  @override int attack() => 15 + level * 2;
  @override void defend(int d) => health = (health - (d * 0.8).ceil()).clamp(0, 999);
}

class Mage extends Character {
  Mage(String n) : super(n);
  @override int attack() {
    int dmg = 10 + level * 3;
    health = (health + 5).clamp(0, 999);
    return dmg;
  }
  @override void defend(int d) => health = (health - d).clamp(0, 999);
}

class Rogue extends Character {
  Rogue(String n) : super(n);
  @override int attack() => Random().nextDouble() < 0.2 ? 60 : 20;
  @override void defend(int d) {
    if (Random().nextDouble() < 0.5) health = (health - d).clamp(0, 999);
    else print('  -> $name уклонился!');
  }
}