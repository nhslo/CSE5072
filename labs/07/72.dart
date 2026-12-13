abstract class Beverage {
  void prepare() {
    boil();
    brew();
    cup();
    add();
  }

  void boil() => print('вода');
  void cup() => print('чашка');
  void brew();
  void add();
  bool want() => true;
}

class Tea extends Beverage {
  @override
  void brew() => print('чай');

  @override
  void add() {
    if (want()) print('лимон');
  }
}

class Coffee extends Beverage {
  final bool sugar;
  Coffee({this.sugar = true});

  @override
  void brew() => print('кофе');

  @override
  void add() {
    if (want()) print(sugar ? 'сахар' : 'молоко');
  }

  @override
  bool want() => sugar;
}

void main() {
  print('чай');
  Beverage tea = Tea();
  tea.prepare();

  print('кофе +');
  Beverage c1 = Coffee(sugar: true);
  c1.prepare();

  print('кофе -');
  Beverage c2 = Coffee(sugar: false);
  c2.prepare();
}
