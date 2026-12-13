import 'dart:convert';

abstract class Cloneable<T> {
  T clone();
}

class Skill implements Cloneable<Skill> {
  String name;
  int power;
  Skill(this.name, this.power);
  Skill clone() => Skill(name, power);
  @override
  String toString() => '$name (мощность: $power)';
}

class Weapon implements Cloneable<Weapon> {
  String name;
  int damage;
  Weapon(this.name, this.damage);
  Weapon clone() => Weapon(name, damage);
  @override
  String toString() => '$name (урон: $damage)';
}

class Armor implements Cloneable<Armor> {
  String name;
  int defense;
  Armor(this.name, this.defense);
  Armor clone() => Armor(name, defense);
  @override
  String toString() => '$name (защита: $defense)';
}

class Character implements Cloneable<Character> {
  String name;
  int health;
  int strength;
  int agility;
  int intellect;
  Weapon weapon;
  Armor armor;
  List<Skill> skills;

  Character(
    this.name,
    this.health,
    this.strength,
    this.agility,
    this.intellect,
    this.weapon,
    this.armor,
    this.skills,
  );

  Character clone() {
    return Character(
      name,
      health,
      strength,
      agility,
      intellect,
      weapon.clone(),
      armor.clone(),
      skills.map((s) => s.clone()).toList(),
    );
  }

  @override
  String toString() {
    final skillList = skills.map((s) => s.toString()).join(', ');
    return jsonEncode({
      'Имя': name,
      'Здоровье': health,
      'Сила': strength,
      'Ловкость': agility,
      'Интеллект': intellect,
      'Оружие': weapon.toString(),
      'Броня': armor.toString(),
      'Навыки': skillList,
    });
  }
}

void main() {
  final baseHero = Character(
    'Воин',
    100,
    20,
    10,
    5,
    Weapon('Меч', 25),
    Armor('Кольчуга', 15),
    [Skill('Удар мечом', 10), Skill('Щитовая блокировка', 5)],
  );

  final clone1 = baseHero.clone();
  clone1.name = 'Воин-ученик';
  clone1.weapon.name = 'Малый меч';
  clone1.health = 80;

  final clone2 = baseHero.clone();
  clone2.name = 'Воин-ветеран';
  clone2.weapon.damage = 40;
  clone2.skills.add(Skill('Мощный удар', 20));

  print('Оригинал: $baseHero');
  print('Клон 1: $clone1');
  print('Клон 2: $clone2');
}
