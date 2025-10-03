// === SRP (Single Responsibility Principle) ===
class Order {
  String productName;
  int quantity;
  double price;

  Order(this.productName, this.quantity, this.price);
}

class PriceCalculator {
  double calculateTotalPrice(Order order) {
    return order.quantity * order.price * 0.9;
  }
}

class PaymentProcessor {
  void processPayment(String paymentDetails) {
    print("Payment processed using: $paymentDetails");
  }
}

class NotificationServiceSRP {
  void sendConfirmationEmail(String email) {
    print("Confirmation email sent to: $email");
  }
}

// === OCP (Open-Closed Principle) ===
class Employee {
  String name;
  double baseSalary;
  Employee(this.name, this.baseSalary);
}

abstract class SalaryCalculator {
  double calculate(Employee employee);
}

class PermanentSalaryCalculator implements SalaryCalculator {
  @override
  double calculate(Employee employee) => employee.baseSalary * 1.2;
}

class ContractSalaryCalculator implements SalaryCalculator {
  @override
  double calculate(Employee employee) => employee.baseSalary * 1.1;
}

class InternSalaryCalculator implements SalaryCalculator {
  @override
  double calculate(Employee employee) => employee.baseSalary * 0.8;
}

// === ISP (Interface Segregation Principle) ===
abstract class IPrinter {
  void printContent(String content);
}

abstract class IScanner {
  void scanContent(String content);
}

abstract class IFax {
  void faxContent(String content);
}

class AllInOnePrinter implements IPrinter, IScanner, IFax {
  @override
  void printContent(String content) => print("Printing: $content");

  @override
  void scanContent(String content) => print("Scanning: $content");

  @override
  void faxContent(String content) => print("Faxing: $content");
}

class BasicPrinter implements IPrinter {
  @override
  void printContent(String content) => print("Printing: $content");
}

// === DIP (Dependency Inversion Principle) ===
abstract class IMessageSender {
  void send(String message);
}

class EmailSender implements IMessageSender {
  @override
  void send(String message) => print("Email sent: $message");
}

class SmsSender implements IMessageSender {
  @override
  void send(String message) => print("SMS sent: $message");
}

class NotificationServiceDIP {
  final IMessageSender sender;
  NotificationServiceDIP(this.sender);

  void sendNotification(String message) {
    sender.send(message);
  }
}

// === MAIN ===
void main() {
  print("=== SRP ===");
  var order = Order("Ноутбук", 1, 300000);
  var calculator = PriceCalculator();
  var payment = PaymentProcessor();
  var notifierSRP = NotificationServiceSRP();

  print("Total: ${calculator.calculateTotalPrice(order)}");
  payment.processPayment("Credit Card");
  notifierSRP.sendConfirmationEmail("test@mail.com");

  print("\n=== OCP ===");
  var emp = Employee("Иван", 100000);
  SalaryCalculator calc1 = PermanentSalaryCalculator();
  SalaryCalculator calc2 = ContractSalaryCalculator();
  SalaryCalculator calc3 = InternSalaryCalculator();
  print("Permanent: ${calc1.calculate(emp)}");
  print("Contract: ${calc2.calculate(emp)}");
  print("Intern: ${calc3.calculate(emp)}");

  print("\n=== ISP ===");
  var allInOne = AllInOnePrinter();
  allInOne.printContent("Report");
  allInOne.scanContent("Document");
  allInOne.faxContent("FaxDoc");

  var basicPrinter = BasicPrinter();
  basicPrinter.printContent("Simple Text");

  print("\n=== DIP ===");
  var emailService = NotificationServiceDIP(EmailSender());
  emailService.sendNotification("Hello via Email!");

  var smsService = NotificationServiceDIP(SmsSender());
  smsService.sendNotification("Hello via SMS!");
}
