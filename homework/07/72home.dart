abstract class Beverage {
  void make() {
    boil();
    brew();
    pour();
    if (wantCondiments()) add();
  }

  void boil() => print('вода');
  void pour() => print('чашка');

  void brew();
  void add();
  bool wantCondiments() => true;
}

class Tea extends Beverage {
  void brew() => print('чай');
  void add() => print('лимон');
}

class Coffee extends Beverage {
  bool sugar;
  Coffee(this.sugar);
  void brew() => print('кофе');
  void add() => print(sugar ? 'сахар' : 'молоко');
  bool wantCondiments() => sugar;
}

void main() {
  var tea = Tea();
  tea.make();
  var c1 = Coffee(true);
  c1.make();
  var c2 = Coffee(false);
  c2.make();
}
