abstract class IMediator {
  void sendMessage(String message, Colleague sender);
  void sendPrivateMessage(
    String message,
    Colleague sender,
    Colleague recipient,
  );
  void register(Colleague colleague);
  void unregister(Colleague colleague);
}

abstract class Colleague {
  final IMediator mediator;
  final String name;
  Colleague(this.mediator, this.name);
  void receiveMessage(String message);
  void send(String message) {
    print('$name отправляет сообщение: $message');
    mediator.sendMessage(message, this);
  }

  void sendPrivate(String message, Colleague recipient) {
    print('$name отправляет приватно ${recipient.name}: $message');
    mediator.sendPrivateMessage(message, this, recipient);
  }
}

class User extends Colleague {
  User(IMediator mediator, String name) : super(mediator, name);

  @override
  void receiveMessage(String message) {
    print('$name получил: $message');
  }
}

class ChatMediator implements IMediator {
  final List<Colleague> _colleagues = [];
  final List<String> _log = [];

  @override
  void register(Colleague colleague) {
    _colleagues.add(colleague);
  }

  @override
  void unregister(Colleague colleague) {
    _colleagues.remove(colleague);
  }

  @override
  void sendMessage(String message, Colleague sender) {
    _log.add('[broadcast] ${sender.name}: $message');
    for (var c in _colleagues) {
      if (c != sender) c.receiveMessage('${sender.name}: $message');
    }
  }

  @override
  void sendPrivateMessage(
    String message,
    Colleague sender,
    Colleague recipient,
  ) {
    if (!_colleagues.contains(recipient)) {
      print('Ошибка: получатель не зарегистрирован.');
      return;
    }
    _log.add('[private] ${sender.name} -> ${recipient.name}: $message');
    recipient.receiveMessage('(приватно) ${sender.name}: $message');
  }

  void printLog() {
    print('\n--- Лог сообщений ---');
    for (var entry in _log) print(entry);
  }
}

void main() {
  var mediator = ChatMediator();

  var alice = User(mediator, 'Алиса');
  var bob = User(mediator, 'Боб');
  var charlie = User(mediator, 'Чарли');

  mediator.register(alice);
  mediator.register(bob);
  mediator.register(charlie);

  alice.send('Привет всем!');
  bob.send('Привет, Алиса!');
  charlie.sendPrivate('Привет, Боб — это приватно', bob);

  var stranger = User(mediator, 'Незнакомец');
  charlie.sendPrivate('Кто-то?', stranger);

  mediator.printLog();

  mediator.unregister(bob);
  alice.send('Боб больше в чате?');
}
