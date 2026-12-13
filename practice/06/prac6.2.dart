import 'dart:async';
import 'dart:io';
import 'dart:math';

abstract class IObserver {
  void update(String symbol, double price);
}

abstract class ISubject {
  void subscribe(String symbol, IObserver observer);
  void unsubscribe(String symbol, IObserver observer);
  void notify(String symbol, double price);
}

class StockExchange implements ISubject {
  final Map<String, double> _prices = {};
  final Map<String, List<IObserver>> _subscribers = {};
  final List<String> _log = [];

  void addStock(String symbol, double initialPrice) {
    _prices[symbol] = initialPrice;
    _subscribers.putIfAbsent(symbol, () => []);
    _log.add('Добавлена акция $symbol: $initialPrice');
  }

  @override
  void subscribe(String symbol, IObserver observer) {
    if (!_subscribers.containsKey(symbol)) _subscribers[symbol] = [];
    _subscribers[symbol]!.add(observer);
    _log.add('Подписан наблюдатель на $symbol');
  }

  @override
  void unsubscribe(String symbol, IObserver observer) {
    _subscribers[symbol]?.remove(observer);
    _log.add('Отписан наблюдатель от $symbol');
  }

  @override
  void notify(String symbol, double price) {
    _log.add('Уведомление для $symbol: $price');
    final subs = List<IObserver>.from(_subscribers[symbol] ?? []);
    for (var s in subs) {
      Future.microtask(() => s.update(symbol, price));
    }
  }

  void setPrice(String symbol, double price) {
    if (!_prices.containsKey(symbol)) return;
    _prices[symbol] = price;
    stdout.writeln('Цена $symbol изменилась на $price');
    notify(symbol, price);
  }

  double? getPrice(String symbol) => _prices[symbol];

  void logAll() {
    stdout.writeln('--- Лог биржи ---');
    for (var l in _log) stdout.writeln(l);
    stdout.writeln('--- Конец лога ---');
  }
}

class Trader implements IObserver {
  final String name;
  Trader(this.name);
  @override
  void update(String symbol, double price) {
    stdout.writeln(
      '[Trader $name] Наблюдение: $symbol = ${price.toStringAsFixed(2)}',
    );
  }
}

class TradingBot implements IObserver {
  final String name;
  final double buyBelow;
  final double sellAbove;
  final StockExchange exchange;
  final Map<String, int> positions = {};
  TradingBot(this.name, this.buyBelow, this.sellAbove, this.exchange);
  @override
  void update(String symbol, double price) {
    final pos = positions[symbol] ?? 0;
    if (price <= buyBelow) {
      positions[symbol] = pos + 1;
      stdout.writeln(
        '[Bot $name] Покупаю 1 акцию $symbol по $price (позиций теперь ${positions[symbol]})',
      );
    } else if (price >= sellAbove && pos > 0) {
      positions[symbol] = pos - 1;
      stdout.writeln(
        '[Bot $name] Продаю 1 акцию $symbol по $price (позиций теперь ${positions[symbol]})',
      );
    }
  }
}

class EmailNotifier implements IObserver {
  final String email;
  EmailNotifier(this.email);
  @override
  void update(String symbol, double price) {
    stdout.writeln(
      '[Email -> $email] Уведомление: $symbol = ${price.toStringAsFixed(2)}',
    );
  }
}

Future<void> simulateMarket(
  StockExchange exchange,
  List<String> symbols,
  int steps,
  int intervalMs,
) async {
  final rnd = Random();
  for (int i = 0; i < steps; i++) {
    for (var s in symbols) {
      final current = exchange.getPrice(s) ?? 100.0;
      final change = (rnd.nextDouble() - 0.5) * 4.0;
      final next = (current + change).clamp(0.01, double.infinity);
      exchange.setPrice(s, double.parse(next.toStringAsFixed(2)));
    }
    await Future.delayed(Duration(milliseconds: intervalMs));
  }
}

void main() async {
  final exchange = StockExchange();
  exchange.addStock('AAPL', 150.0);
  exchange.addStock('GOOG', 2800.0);
  exchange.addStock('TSLA', 700.0);

  final traderAlice = Trader('Alice');
  final traderBob = Trader('Bob');
  final bot1 = TradingBot('Alpha', 145.0, 155.0, exchange);
  final bot2 = TradingBot('Beta', 690.0, 720.0, exchange);
  final email = EmailNotifier('alerts@example.com');

  exchange.subscribe('AAPL', traderAlice);
  exchange.subscribe('AAPL', bot1);
  exchange.subscribe('AAPL', email);

  exchange.subscribe('TSLA', traderBob);
  exchange.subscribe('TSLA', bot2);
  exchange.subscribe('GOOG', email);

  await simulateMarket(exchange, ['AAPL', 'GOOG', 'TSLA'], 10, 500);

  exchange.unsubscribe('AAPL', traderAlice);

  await simulateMarket(exchange, ['AAPL', 'TSLA'], 5, 500);

  exchange.logAll();
}
