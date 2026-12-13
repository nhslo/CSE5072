abstract class Vehicle {
  String brand;
  String model;
  int year;

  Vehicle(this.brand, this.model, this.year);

  void startEngine() {
    print("$brand $model: двигатель запущен");
  }

  void stopEngine() {
    print("$brand $model: двигатель остановлен");
  }

  @override
  String toString() {
    return "$brand $model ($year)";
  }
}

class Car extends Vehicle {
  int doors;
  String transmission;

  Car(String brand, String model, int year, this.doors, this.transmission)
    : super(brand, model, year);

  @override
  String toString() {
    return "Автомобиль: ${super.toString()}, дверей: $doors, трансмиссия: $transmission";
  }
}

class Motorcycle extends Vehicle {
  String bodyType;
  bool hasBox;

  Motorcycle(String brand, String model, int year, this.bodyType, this.hasBox)
    : super(brand, model, year);

  @override
  String toString() {
    return "Мотоцикл: ${super.toString()}, кузов: $bodyType, бокс: ${hasBox ? "есть" : "нет"}";
  }
}

class Garage {
  String name;
  List<Vehicle> vehicles = [];

  Garage(this.name);

  void addVehicle(Vehicle vehicle) {
    vehicles.add(vehicle);
    print("В гараж '$name' добавлено: $vehicle");
  }

  void removeVehicle(Vehicle vehicle) {
    vehicles.remove(vehicle);
    print("Из гаража '$name' удалено: $vehicle");
  }

  void showVehicles() {
    print("\n--- Гараж '$name' ---");
    for (var v in vehicles) {
      print(v);
    }
  }
}

class Fleet {
  List<Garage> garages = [];

  void addGarage(Garage garage) {
    garages.add(garage);
    print("Добавлен гараж: ${garage.name}");
  }

  void removeGarage(Garage garage) {
    garages.remove(garage);
    print("Удален гараж: ${garage.name}");
  }

  void findVehicle(String brand) {
    print("\nПоиск транспорта с маркой '$brand':");
    for (var g in garages) {
      for (var v in g.vehicles) {
        if (v.brand == brand) {
          print("Найдено в гараже '${g.name}': $v");
        }
      }
    }
  }

  void showFleet() {
    print("\n=== Автопарк ===");
    for (var g in garages) {
      g.showVehicles();
    }
  }
}

void main() {
  var garage1 = Garage("Центральный");
  var garage2 = Garage("Северный");

  var car1 = Car("Toyota", "Camry", 2020, 4, "Автомат");
  var car2 = Car("BMW", "X5", 2022, 5, "Механика");
  var moto1 = Motorcycle("Yamaha", "R1", 2019, "Спорт", false);
  var moto2 = Motorcycle("Honda", "Gold Wing", 2021, "Туринг", true);

  garage1.addVehicle(car1);
  garage1.addVehicle(moto1);
  garage2.addVehicle(car2);
  garage2.addVehicle(moto2);

  var fleet = Fleet();
  fleet.addGarage(garage1);
  fleet.addGarage(garage2);

  fleet.showFleet();
  fleet.findVehicle("BMW");

  garage2.removeVehicle(moto2);
  fleet.removeGarage(garage1);

  fleet.showFleet();
}
