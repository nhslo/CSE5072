import 'dart:io';

abstract class Transport {
  final String model;
  final double speed;

  Transport(this.model, this.speed);

  void Move();
  void FuelUp();

  @override
  String toString() =>
      '${runtimeType.toString()}(model: $model, speed: ${speed}km/h)';
}

class Car extends Transport {
  Car(String model, double speed) : super(model, speed);

  @override
  void Move() {
    print('авто "$model" едет со скоростью ${speed} км/ч.');
  }

  @override
  void FuelUp() {
    print('Заправляем автомобиль "$model" бензином.');
  }
}

class Motorcycle extends Transport {
  Motorcycle(String model, double speed) : super(model, speed);

  @override
  void Move() {
    print('Мотоцикл "$model" мчится со скоростью ${speed} км/ч.');
  }

  @override
  void FuelUp() {
    print('заправляем мотоцикл "$model" бензином (или смесью для двухтактных).');
  }
}

class Plane extends Transport {
  Plane(String model, double speed) : super(model, speed);

  @override
  void Move() {
    print('самолёт "$model" летит со скоростью ${speed} км/ч.');
  }

  @override
  void FuelUp() {
    print('заправляем самолёт "$model" авиационным керосином (Jet A).');
  }
}

class Bicycle extends Transport {
  Bicycle(String model, double speed) : super(model, speed);

  @override
  void Move() {
    print('велик "$model" едет (педалирует) со скоростью ${speed} км/ч.');
  }

  @override
  void FuelUp() {
    print('велику "$model" не нужна заправка — нужно подкачивание шин и смазка цепи.');
  }
}

abstract class TransportFactory {
  Transport createTransport(String model, double speed);
}

class CarFactory implements TransportFactory {
  @override
  Transport createTransport(String model, double speed) {
    return Car(model, speed);
  }
}

class MotorcycleFactory implements TransportFactory {
  @override
  Transport createTransport(String model, double speed) {
    return Motorcycle(model, speed);
  }
}

class PlaneFactory implements TransportFactory {
  @override
  Transport createTransport(String model, double speed) {
    return Plane(model, speed);
  }
}

class BicycleFactory implements TransportFactory {
  @override
  Transport createTransport(String model, double speed) {
    return Bicycle(model, speed);
  }
}

void main() {
  print("Выберите транспорт (car / motorcycle / plane / bicycle):");
  String? type = stdin.readLineSync();

  print("Введите модель транспорта:");
  String? model = stdin.readLineSync();

  print("Введите скорость транспорта (в км/ч):");
  double speed = double.tryParse(stdin.readLineSync() ?? "") ?? 0;

  TransportFactory? factory;

  switch (type?.toLowerCase()) {
    case "car":
      factory = CarFactory();
      break;
    case "motorcycle":
      factory = MotorcycleFactory();
      break;
    case "plane":
      factory = PlaneFactory();
      break;
    case "bicycle":
      factory = BicycleFactory();
      break;
    default:
      print("Неизвестный тип транспорта.");
      return;
  }

  Transport transport = factory.createTransport(model ?? "Безымянный", speed);

  print("\nСоздан транспорт: $transport\n");
  transport.Move();
  transport.FuelUp();
}
