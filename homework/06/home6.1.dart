import 'dart:io';

abstract class IPaymentStrategy {
  void pay(double amount);
}

class CreditCardPayment implements IPaymentStrategy {
  @override
  void pay(double amount) {
    stdout.writeln('Оплата $amount₸ с помощью банковской карты выполнена.');
  }
}

class PayPalPayment implements IPaymentStrategy {
  @override
  void pay(double amount) {
    stdout.writeln('Оплата $amount₸ через PayPal выполнена.');
  }
}

class CryptoPayment implements IPaymentStrategy {
  @override
  void pay(double amount) {
    stdout.writeln('Оплата $amount₸ криптовалютой выполнена.');
  }
}

class PaymentContext {
  IPaymentStrategy? _strategy;

  void setPaymentStrategy(IPaymentStrategy strategy) {
    _strategy = strategy;
  }

  void processPayment(double amount) {
    if (_strategy == null) {
      stdout.writeln('Ошибка: стратегия оплаты не выбрана.');
      return;
    }
    if (amount <= 0) {
      stdout.writeln('Ошибка: сумма должна быть больше 0.');
      return;
    }
    _strategy!.pay(amount);
  }
}

String? _readLine(String prompt) {
  stdout.write(prompt);
  return stdin.readLineSync();
}

double _readAmount(String prompt) {
  while (true) {
    final s = _readLine(prompt);
    if (s == null) exit(0);
    final v = double.tryParse(s.replaceAll(',', '.'));
    if (v != null && v > 0) return v;
    stdout.writeln('Введите корректную сумму.');
  }
}

void main() {
  final context = PaymentContext();

  stdout.writeln('Выберите тип оплаты:');
  stdout.writeln('1 - Банковская карта');
  stdout.writeln('2 - PayPal');
  stdout.writeln('3 - Криптовалюта');

  final choice = _readLine('Ваш выбор: ');
  if (choice == null) return;

  switch (choice.trim()) {
    case '1':
      context.setPaymentStrategy(CreditCardPayment());
      break;
    case '2':
      context.setPaymentStrategy(PayPalPayment());
      break;
    case '3':
      context.setPaymentStrategy(CryptoPayment());
      break;
    default:
      stdout.writeln('Неверный выбор.');
      return;
  }

  final amount = _readAmount('Введите сумму для оплаты: ');
  context.processPayment(amount);
}
