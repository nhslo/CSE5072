class Product {
  String name;
  double price;
  int quantity;
  Product(this.name, this.price, this.quantity);

  Product clone() => Product(name, price, quantity);
}

class Discount {
  String name;
  double amount;
  Discount(this.name, this.amount);

  Discount clone() => Discount(name, amount);
}

class Order {
  List<Product> products;
  List<Discount> discounts;
  double shipping;
  String payment;

  Order(this.products, this.discounts, this.shipping, this.payment);

  Order clone() {
    return Order(
      products.map((p) => p.clone()).toList(),
      discounts.map((d) => d.clone()).toList(),
      shipping,
      payment,
    );
  }

  double total() {
    final sumProducts = products.fold(0.0, (s, p) => s + p.price * p.quantity);
    final sumDiscounts = discounts.fold(0.0, (s, d) => s + d.amount);
    return sumProducts + shipping - sumDiscounts;
  }
}

void main() {
  final order1 = Order(
    [Product("Phone", 500, 1), Product("Case", 30, 2)],
    [Discount("Promo", 20)],
    15,
    "Card",
  );

  final order2 = order1.clone();
  order2.products[0].quantity = 2;
  order2.discounts[0].amount = 0;

  print("Order1 total: ${order1.total()}");
  print("Order2 total: ${order2.total()}");
}
