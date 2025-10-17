import 'dart:io';

abstract class IObserver {
  void update(String currency, double rate);
}

abstract class ISubject {
  void registerObserver(IObserver observer);
  void removeObserver(IObserver observer);
  void notifyObservers(String currency, double rate);
}

class CurrencyExchange implements ISubject {
  final List<IObserver> _observers = [];
  final Map<String, double> _rates = {};

  @override
  void registerObserver(IObserver observer) {
    if (!_observers.contains(observer)) _observers.add(observer);
  }

  @override
  void removeObserver(IObserver observer) {
    _observers.remove(observer);
  }

  @override
  void notifyObservers(String currency, double rate) {
    for (var o in _observers) {
      o.update(currency, rate);
    }
  }

  void setRate(String currency, double rate) {
    _rates[currency] = rate;
    stdout.writeln('Изменение курса $currency: $rate₸');
    notifyObservers(currency, rate);
  }
}

class MobileAppObserver implements IObserver {
  @override
  void update(String currency, double rate) {
    stdout.writeln('📱 Мобильное приложение: $currency = $rate₸');
  }
}

class WebsiteObserver implements IObserver {
  @override
  void update(String currency, double rate) {
    stdout.writeln('🌐 Веб-сайт обновил курс $currency: $rate₸');
  }
}

class EmailAlertObserver implements IObserver {
  @override
  void update(String currency, double rate) {
    stdout.writeln('📧 Email-уведомление: курс $currency теперь $rate₸');
  }
}

void main() {
  final exchange = CurrencyExchange();

  final mobile = MobileAppObserver();
  final website = WebsiteObserver();
  final email = EmailAlertObserver();

  exchange.registerObserver(mobile);
  exchange.registerObserver(website);
  exchange.registerObserver(email);

  exchange.setRate('USD', 475.5);
  exchange.setRate('EUR', 503.2);

  exchange.removeObserver(website);

  exchange.setRate('CNY', 65.8);
}
