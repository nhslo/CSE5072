abstract class IMediator {
  void send(String msg, User from);
  void join(User u);
}

class ChatRoom implements IMediator {
  List<User> users = [];

  void join(User u) {
    users.add(u);
    print('${u.name} вошел');
  }

  void send(String msg, User from) {
    if (!users.contains(from)) {
      print('не в чате');
      return;
    }
    for (var u in users) {
      if (u != from) u.receive(msg, from);
    }
  }
}

class User {
  String name;
  IMediator chat;
  User(this.name, this.chat) {
    chat.join(this);
  }
  void send(String m) => chat.send(m, this);
  void receive(String m, User from) {
    print('${from.name}: $m');
  }
}

void main() {
  var chat = ChatRoom();
  var u1 = User('a', chat);
  var u2 = User('b', chat);
  var u3 = User('c', chat);
  u1.send('привет');
  u3.send('как дела');
}
