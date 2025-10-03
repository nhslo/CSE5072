// === SRP (Single Responsibility Principle) ===
class Item {
  String name;
  double price;
  Item(this.name, this.price);
}

class Invoice {
  int id;
  List<Item> items;
  double taxRate;
  Invoice(this.id, this.items, this.taxRate);
}

class InvoiceCalculator {
  double calculateTotal(Invoice invoice) {
    double subTotal = invoice.items.fold(0, (sum, item) => sum + item.price);
    return subTotal + (subTotal * invoice.taxRate);
  }
}

class InvoiceRepository {
  void saveToDatabase(Invoice invoice) {
    print("Invoice ${invoice.id} saved to database.");
  }
}

// === OCP (Open-Closed Principle) ===
abstract class Discount {
  double applyDiscount(double amount);
}

class RegularDiscount implements Discount {
  @override
  double applyDiscount(double amount) => amount;
}

class SilverDiscount implements Discount {
  @override
  double applyDiscount(double amount) => amount * 0.9;
}

class GoldDiscount implements Discount {
  @override
  double applyDiscount(double amount) => amount * 0.8;
}

class DiscountCalculator {
  double calculate(Discount discount, double amount) {
    return discount.applyDiscount(amount);
  }
}

// === ISP (Interface Segregation Principle) ===
abstract class Workable {
  void work();
}

abstract class Eatable {
  void eat();
}

abstract class Sleepable {
  void sleep();
}

class HumanWorker implements Workable, Eatable, Sleepable {
  @override
  void work() => print("Human is working");

  @override
  void eat() => print("Human is eating");

  @override
  void sleep() => print("Human is sleeping");
}

class RobotWorker implements Workable {
  @override
  void work() => print("Robot is working");
}

// === DIP (Dependency Inversion Principle) ===
abstract class MessageService {
  void sendMessage(String message);
}

class EmailService implements MessageService {
  @override
  void sendMessage(String message) {
    print("Sending Email: $message");
  }
}

class SmsService implements MessageService {
  @override
  void sendMessage(String message) {
    print("Sending SMS: $message");
  }
}

class Notification {
  final MessageService service;
  Notification(this.service);

  void send(String message) {
    service.sendMessage(message);
  }
}

// === MAIN DEMO ===
void main() {
  print("=== SRP ===");
  var invoice = Invoice(1, [Item("Book", 50), Item("Pen", 5)], 0.1);
  var calculator = InvoiceCalculator();
  print("Total invoice: ${calculator.calculateTotal(invoice)}");
  InvoiceRepository().saveToDatabase(invoice);

  print("\n=== OCP ===");
  var discountCalc = DiscountCalculator();
  print("Regular: ${discountCalc.calculate(RegularDiscount(), 100)}");
  print("Silver: ${discountCalc.calculate(SilverDiscount(), 100)}");
  print("Gold: ${discountCalc.calculate(GoldDiscount(), 100)}");

  print("\n=== ISP ===");
  var human = HumanWorker();
  human.work();
  human.eat();
  human.sleep();

  var robot = RobotWorker();
  robot.work();

  print("\n=== DIP ===");
  var emailNotification = Notification(EmailService());
  emailNotification.send("Hello via Email!");

  var smsNotification = Notification(SmsService());
  smsNotification.send("Hello via SMS!");
}
