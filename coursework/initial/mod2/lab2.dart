class OrderService {
  void _printOrder(String action, String productName, int quantity, double price) {
    double totalPrice = quantity * price;
    print("Order for $productName $action. Total: $totalPrice");
  }

  void createOrder(String productName, int quantity, double price) {
    _printOrder("created", productName, quantity, price);
  }

  void updateOrder(String productName, int quantity, double price) {
    _printOrder("updated", productName, quantity, price);
  }
}

class Vehicle {
  void start() => print("${runtimeType} is starting");
  void stop() => print("${runtimeType} is stopping");
}

class Car extends Vehicle {}
class Truck extends Vehicle {}

void runDry() {
  var orderService = OrderService();
  orderService.createOrder("Laptop", 2, 1500);
  orderService.updateOrder("Phone", 3, 800);

  var car = Car();
  car.start();
  car.stop();

  var truck = Truck();
  truck.start();
  truck.stop();
}

class Calculator {
  int add(int a, int b) => a + b;
}

class SimpleService {
  void doSomething() {
    print("Doing something...");
  }
}

void runKiss() {
  var calc = Calculator();
  print("5 + 7 = ${calc.add(5, 7)}");

  var service = SimpleService();
  service.doSomething();
}

class Circle {
  double radius;
  Circle(this.radius);

  double calculateArea() => 3.14159 * radius * radius;
}

class MathOperations {
  int add(int a, int b) {
    return a + b;
  }
}

void runYagni() {
  var circle = Circle(5);
  print("Circle area: ${circle.calculateArea()}");

  var math = MathOperations();
  print("10 + 20 = ${math.add(10, 20)}");
}

void main() {
  print("\n=== DRY ===");
  runDry();

  print("\n=== KISS ===");
  runKiss();

  print("\n=== YAGNI ===");
  runYagni();
}
