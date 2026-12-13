import 'dart:io';

abstract class IObserver {
  void update(double temperature);
}

abstract class ISubject {
  void registerObserver(IObserver observer);
  void removeObserver(IObserver observer);
  void notifyObservers();
}

class WeatherStation implements ISubject {
  final List<IObserver> _observers = [];
  double _temperature = 0.0;

  @override
  void registerObserver(IObserver observer) {
    if (!_observers.contains(observer)) _observers.add(observer);
  }

  @override
  void removeObserver(IObserver observer) {
    if (!_observers.remove(observer)) {
      stdout.writeln('Попытка удалить несуществующего наблюдателя.');
    }
  }

  @override
  void notifyObservers() {
    for (var o in List<IObserver>.from(_observers)) {
      try {
        o.update(_temperature);
      } catch (_) {}
    }
  }

  void setTemperature(double newTemperature) {
    if (newTemperature.isNaN) {
      stdout.writeln('Некорректное значение температуры.');
      return;
    }
    _temperature = newTemperature;
    stdout.writeln(
      'Изменение температуры: ${_temperature.toStringAsFixed(1)}°C',
    );
    notifyObservers();
  }
}

class WeatherDisplay implements IObserver {
  final String name;
  WeatherDisplay(this.name);
  @override
  void update(double temperature) {
    stdout.writeln(
      '$name показывает новую температуру: ${temperature.toStringAsFixed(1)}°C',
    );
  }
}

class AlertDisplay implements IObserver {
  final String name;
  final double threshold;
  AlertDisplay(this.name, this.threshold);
  @override
  void update(double temperature) {
    if (temperature >= threshold) {
      stdout.writeln(
        '$name: ВНИМАНИЕ! Температура $temperature°C >= порог $threshold°C',
      );
    }
  }
}

class EmailNotifier implements IObserver {
  final String email;
  EmailNotifier(this.email);
  @override
  void update(double temperature) {
    stdout.writeln(
      'Отправка email на $email: температура ${temperature.toStringAsFixed(1)}°C',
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
      stdout.writeln('Некорректный ввод, попробуйте снова.');
      continue;
    }
    return v;
  }
}

void main() {
  final station = WeatherStation();

  final mobile = WeatherDisplay('Мобильное приложение');
  final billboard = WeatherDisplay('Электронное табло');
  final alert = AlertDisplay('Система оповещений', 30.0);
  final email = EmailNotifier('admin@example.com');

  station.registerObserver(mobile);
  station.registerObserver(billboard);
  station.registerObserver(alert);
  station.registerObserver(email);

  station.setTemperature(25.0);
  station.setTemperature(30.5);

  station.removeObserver(billboard);

  station.setTemperature(28.0);

  final input = _readLine('Хотите ввести свою температуру? (y/n): ');
  if (input != null && input.toLowerCase().startsWith('y')) {
    final t = _readDouble('Введите новую температуру (°C): ');
    station.setTemperature(t);
  }
}
