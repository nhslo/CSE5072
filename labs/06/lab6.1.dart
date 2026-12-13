import 'dart:io';

abstract class IShippingStrategy {
  double calculateShippingCost(double weight, double distance);
}

class StandardShippingStrategy implements IShippingStrategy {
  @override
  double calculateShippingCost(double weight, double distance) {
    return weight * 0.5 + distance * 0.1;
  }
}

class ExpressShippingStrategy implements IShippingStrategy {
  @override
  double calculateShippingCost(double weight, double distance) {
    return (weight * 0.75 + distance * 0.2) + 10.0;
  }
}

class InternationalShippingStrategy implements IShippingStrategy {
  @override
  double calculateShippingCost(double weight, double distance) {
    return weight * 1.0 + distance * 0.5 + 15.0;
  }
}

class NightShippingStrategy implements IShippingStrategy {
  final double extra;
  NightShippingStrategy({this.extra = 7.0});
  @override
  double calculateShippingCost(double weight, double distance) {
    return weight * 0.6 + distance * 0.15 + extra;
  }
}

class DeliveryStrategy {
  IShippingStrategy? _strategy;
  void setShippingStrategy(IShippingStrategy strategy) {
    _strategy = strategy;
  }

  double calculateCost(double weight, double distance) {
    if (_strategy == null) {
      throw Exception('Нет стратегии доставки');
    }
    if (weight <= 0 || distance <= 0) {
      throw Exception('неправильные данные');
    }
    return _strategy!.calculateShippingCost(weight, distance);
  }
}

String? _readLine(String prompt) {
  stdout.write(prompt);
  return stdin.readLineSync();
}

double _readDouble(String prompt) {
  while (true) {
    final input = _readLine(prompt);
    if (input == null) {
      stdout.writeln('Ввод прерван.');
      exit(0);
    }
    final value = double.tryParse(input.replaceAll(',', '.'));
    if (value == null) {
      stdout.writeln('Некорректное число, повторите ввод.');
      continue;
    }
    if (value < 0) {
      stdout.writeln('Значение не может быть отрицательным.');
      continue;
    }
    return value;
  }
}

void main() {
  final context = DeliveryStrategy();

  stdout.writeln('Доставка');
  stdout.writeln('1 - стандарт');
  stdout.writeln('2 - экспресс');
  stdout.writeln('3 - международный');
  stdout.writeln('4 - ночная');

  final choice = _readLine('Выберите тип доставки: ');
  if (choice == null) return;

  switch (choice) {
    case '1':
      context.setShippingStrategy(StandardShippingStrategy());
      break;
    case '2':
      context.setShippingStrategy(ExpressShippingStrategy());
      break;
    case '3':
      context.setShippingStrategy(InternationalShippingStrategy());
      break;
    case '4':
      context.setShippingStrategy(NightShippingStrategy());
      break;
    default:
      stdout.writeln('Неверный выбор');
      return;
  }

  final weight = _readDouble('Введите вес (кг): ');

  final distance = _readDouble('Введите расстояние (км): ');

  try {
    final cost = context.calculateCost(weight, distance);
    stdout.writeln('Стоимость доставки: $cost');
  } catch (e) {
    stdout.writeln('Ошибка: $e');
  }
}
