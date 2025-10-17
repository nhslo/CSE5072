import 'dart:io';

abstract class ICostCalculationStrategy {
  double calculate({
    required double distanceKm,
    required String travelClass,
    required int passengers,
    required double baseFare,
    required Map<String, bool> extras,
    required double discountPercent,
  });
}

class AirplaneStrategy implements ICostCalculationStrategy {
  @override
  double calculate({
    required double distanceKm,
    required String travelClass,
    required int passengers,
    required double baseFare,
    required Map<String, bool> extras,
    required double discountPercent,
  }) {
    double classMultiplier = travelClass == 'business' ? 2.0 : 1.0;
    double distanceCost = distanceKm * 0.12;
    double extrasCost = 0;
    if (extras['baggage'] == true) extrasCost += 30;
    if (extras['meal'] == true) extrasCost += 15;
    if (extras['priority'] == true) extrasCost += 20;
    double subtotal =
        (baseFare + distanceCost + extrasCost) * classMultiplier * passengers;
    double discount = subtotal * (discountPercent / 100.0);
    return subtotal - discount;
  }
}

class TrainStrategy implements ICostCalculationStrategy {
  @override
  double calculate({
    required double distanceKm,
    required String travelClass,
    required int passengers,
    required double baseFare,
    required Map<String, bool> extras,
    required double discountPercent,
  }) {
    double classMultiplier = travelClass == 'business' ? 1.4 : 1.0;
    double distanceCost = distanceKm * 0.05;
    double extrasCost = 0;
    if (extras['baggage'] == true) extrasCost += 10;
    if (extras['meal'] == true) extrasCost += 8;
    double subtotal =
        (baseFare + distanceCost + extrasCost) * classMultiplier * passengers;
    double discount = subtotal * (discountPercent / 100.0);
    return subtotal - discount;
  }
}

class BusStrategy implements ICostCalculationStrategy {
  @override
  double calculate({
    required double distanceKm,
    required String travelClass,
    required int passengers,
    required double baseFare,
    required Map<String, bool> extras,
    required double discountPercent,
  }) {
    double classMultiplier = travelClass == 'business' ? 1.2 : 1.0;
    double distanceCost = distanceKm * 0.03;
    double extrasCost = 0;
    if (extras['baggage'] == true) extrasCost += 5;
    double subtotal =
        (baseFare + distanceCost + extrasCost) * classMultiplier * passengers;
    double discount = subtotal * (discountPercent / 100.0);
    return subtotal - discount;
  }
}

class TravelBookingContext {
  ICostCalculationStrategy? _strategy;
  void setStrategy(ICostCalculationStrategy strategy) => _strategy = strategy;
  double calculateCost({
    required double distanceKm,
    required String travelClass,
    required int passengers,
    required double baseFare,
    required Map<String, bool> extras,
    required double discountPercent,
  }) {
    if (_strategy == null) throw StateError('Стратегия расчёта не установлена');
    if (distanceKm < 0 ||
        passengers <= 0 ||
        baseFare < 0 ||
        discountPercent < 0) {
      throw ArgumentError('Некорректные входные данные');
    }
    return _strategy!.calculate(
      distanceKm: distanceKm,
      travelClass: travelClass,
      passengers: passengers,
      baseFare: baseFare,
      extras: extras,
      discountPercent: discountPercent,
    );
  }
}

String? _readLine(String prompt) {
  stdout.write(prompt);
  return stdin.readLineSync();
}

double _readDouble(String prompt) {
  while (true) {
    final s = _readLine(prompt);
    if (s == null) exit(0);
    final v = double.tryParse(s.replaceAll(',', '.'));
    if (v == null) {
      stdout.writeln('Некорректный ввод, повторите.');
      continue;
    }
    return v;
  }
}

int _readInt(String prompt) {
  while (true) {
    final s = _readLine(prompt);
    if (s == null) exit(0);
    final v = int.tryParse(s);
    if (v == null) {
      stdout.writeln('Некорректный ввод, повторите.');
      continue;
    }
    return v;
  }
}

bool _readBoolChoice(String prompt) {
  while (true) {
    final s = _readLine(prompt);
    if (s == null) exit(0);
    final v = s.trim().toLowerCase();
    if (v == 'y' || v == 'yes') return true;
    if (v == 'n' || v == 'no') return false;
    stdout.writeln('Введите y/n.');
  }
}

void main() {
  final context = TravelBookingContext();

  stdout.writeln('Тип транспорта: 1 - Самолёт, 2 - Поезд, 3 - Автобус');
  final transport = _readLine('Выбор: ');
  if (transport == null) return;

  switch (transport.trim()) {
    case '1':
      context.setStrategy(AirplaneStrategy());
      break;
    case '2':
      context.setStrategy(TrainStrategy());
      break;
    case '3':
      context.setStrategy(BusStrategy());
      break;
    default:
      stdout.writeln('Неверный выбор транспорта.');
      return;
  }

  final distance = _readDouble('Введите расстояние (км): ');
  final travelClass = (() {
    stdout.writeln('Класс обслуживания: 1 - Эконом, 2 - Бизнес');
    final c = _readLine('Выбор: ');
    if (c == null) exit(0);
    return c.trim() == '2' ? 'business' : 'economy';
  })();
  final passengers = _readInt('Количество пассажиров: ');
  final baseFare = _readDouble(
    'Базовая цена за билет (для выбранного транспорта): ',
  );
  final extraBaggage = _readBoolChoice('Добавить багаж (y/n)? ');
  final extraMeal = _readBoolChoice('Добавить питание (y/n)? ');
  final priority = _readBoolChoice('Приоритетная посадка/приоритет (y/n)? ');
  final discountType = (() {
    stdout.writeln(
      'Скидка: 0 - нет, 1 - дети 50%, 2 - пенсионеры 30%, 3 - процентная',
    );
    final s = _readLine('Выбор: ');
    if (s == null) exit(0);
    return s.trim();
  })();

  double discountPercent = 0;
  if (discountType == '1') discountPercent = 50;
  if (discountType == '2') discountPercent = 30;
  if (discountType == '3') {
    discountPercent = _readDouble('Введите процент скидки (0-100): ');
    if (discountPercent < 0) discountPercent = 0;
    if (discountPercent > 100) discountPercent = 100;
  }

  final extras = {
    'baggage': extraBaggage,
    'meal': extraMeal,
    'priority': priority,
  };

  try {
    final cost = context.calculateCost(
      distanceKm: distance,
      travelClass: travelClass,
      passengers: passengers,
      baseFare: baseFare,
      extras: extras,
      discountPercent: discountPercent,
    );
    stdout.writeln('Итоговая стоимость: ${cost.toStringAsFixed(2)}₸');
  } catch (e) {
    stdout.writeln('Ошибка расчёта: $e');
  }
}
