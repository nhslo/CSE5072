abstract class IVehicle {
  void drive();
  void refuel();
}

class Car implements IVehicle {
  final String brand;
  final String model;
  final String fuelType;

  Car(this.brand, this.model, this.fuelType);

  @override
  void drive() {
    print("Машина $brand $model едет. Топливо: $fuelType");
  }

  @override
  void refuel() {
    print("Заправляем машину $brand $model топливом: $fuelType");
  }
}

class Motorcycle implements IVehicle {
  final String type;
  final int engineVolume;

  Motorcycle(this.type, this.engineVolume);

  @override
  void drive() {
    print("Мотоцикл $type едет. Объем двигателя: $engineVolume куб.см");
  }

  @override
  void refuel() {
    print("Заправляем мотоцикл $type. Объем двигателя: $engineVolume куб.см");
  }
}

class Truck implements IVehicle {
  final double capacity;
  final int axles;

  Truck(this.capacity, this.axles);

  @override
  void drive() {
    print("Грузовик едет. Грузоподъемность: $capacity т, осей: $axles");
  }

  @override
  void refuel() {
    print("Заправляем грузовик. Вместимость: $capacity т");
  }
}

class Bus implements IVehicle {
  final int seats;
  final String route;

  Bus(this.seats, this.route);

  @override
  void drive() {
    print("Автобус едет по маршруту $route. Мест: $seats");
  }

  @override
  void refuel() {
    print("Заправляем автобус, маршрут $route");
  }
}

abstract class VehicleFactory {
  IVehicle createVehicle();
}

class CarFactory extends VehicleFactory {
  final String brand;
  final String model;
  final String fuelType;

  CarFactory(this.brand, this.model, this.fuelType);

  @override
  IVehicle createVehicle() => Car(brand, model, fuelType);
}

class MotorcycleFactory extends VehicleFactory {
  final String type;
  final int engineVolume;

  MotorcycleFactory(this.type, this.engineVolume);

  @override
  IVehicle createVehicle() => Motorcycle(type, engineVolume);
}

class TruckFactory extends VehicleFactory {
  final double capacity;
  final int axles;

  TruckFactory(this.capacity, this.axles);

  @override
  IVehicle createVehicle() => Truck(capacity, axles);
}

class BusFactory extends VehicleFactory {
  final int seats;
  final String route;

  BusFactory(this.seats, this.route);

  @override
  IVehicle createVehicle() => Bus(seats, route);
}

void main() {
  VehicleFactory carFactory = CarFactory("Toyota", "Camry", "Бензин");
  IVehicle car = carFactory.createVehicle();
  car.drive();
  car.refuel();

  VehicleFactory motoFactory = MotorcycleFactory("Спортивный", 600);
  IVehicle moto = motoFactory.createVehicle();
  moto.drive();
  moto.refuel();

  VehicleFactory truckFactory = TruckFactory(20.5, 4);
  IVehicle truck = truckFactory.createVehicle();
  truck.drive();
  truck.refuel();

  VehicleFactory busFactory = BusFactory(50, "№12");
  IVehicle bus = busFactory.createVehicle();
  bus.drive();
  bus.refuel();
}
