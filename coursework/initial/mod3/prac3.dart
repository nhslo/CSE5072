// ======================
// 1. Order (SRP)
// ======================
class Order {
  final List<OrderItem> items = [];
  IPayment? paymentMethod;
  IDelivery? deliveryMethod;
  INotification? notificationService;

  void addItem(String name, double price, int quantity) {
    items.add(OrderItem(name, price, quantity));
  }

  double calculateTotal(DiscountCalculator discountCalculator) {
    double total = 0;
    for (var item in items) {
      total += item.price * item.quantity;
    }
    return discountCalculator.applyDiscount(total);
  }

  void processOrder(DiscountCalculator discountCalculator) {
    final total = calculateTotal(discountCalculator);

    paymentMethod?.processPayment(total);
    deliveryMethod?.deliverOrder(this);
    notificationService?.sendNotification(
        "Ваш заказ на сумму $total успешно оформлен!");
  }
}

class OrderItem {
  final String name;
  final double price;
  final int quantity;

  OrderItem(this.name, this.price, this.quantity);
}

// ======================
// 2. Payment (OCP, DIP)
// ======================
abstract class IPayment {
  void processPayment(double amount);
}

class CreditCardPayment implements IPayment {
  @override
  void processPayment(double amount) {
    print("Оплата $amount через кредитную карту.");
  }
}

class PayPalPayment implements IPayment {
  @override
  void processPayment(double amount) {
    print("Оплата $amount через PayPal.");
  }
}

class BankTransferPayment implements IPayment {
  @override
  void processPayment(double amount) {
    print("Оплата $amount через банковский перевод.");
  }
}

// ======================
// 3. Delivery (OCP, DIP)
// ======================
abstract class IDelivery {
  void deliverOrder(Order order);
}

class CourierDelivery implements IDelivery {
  @override
  void deliverOrder(Order order) {
    print("Доставка заказа курьером.");
  }
}

class PostDelivery implements IDelivery {
  @override
  void deliverOrder(Order order) {
    print("Доставка заказа почтой.");
  }
}

class PickUpPointDelivery implements IDelivery {
  @override
  void deliverOrder(Order order) {
    print("Заказ доступен для самовывоза.");
  }
}

// ======================
// 4. Notification (ISP, DIP)
// ======================
abstract class INotification {
  void sendNotification(String message);
}

class EmailNotification implements INotification {
  @override
  void sendNotification(String message) {
    print("Email: $message");
  }
}

class SmsNotification implements INotification {
  @override
  void sendNotification(String message) {
    print("SMS: $message");
  }
}

// ======================
// 5. Discount (OCP)
// ======================
abstract class DiscountCalculator {
  double applyDiscount(double total);
}

class NoDiscount extends DiscountCalculator {
  @override
  double applyDiscount(double total) => total;
}

class PercentageDiscount extends DiscountCalculator {
  final double percent;

  PercentageDiscount(this.percent);

  @override
  double applyDiscount(double total) => total * (1 - percent / 100);
}

void main() {
  final order = Order();

  order.addItem("Ноутбук", 300000, 1);
  order.addItem("Мышка", 10000, 2);

  order.paymentMethod = CreditCardPayment();
  order.deliveryMethod = CourierDelivery();
  order.notificationService = EmailNotification();

  final discount = PercentageDiscount(10);

  order.processOrder(discount);
}
