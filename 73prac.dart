abstract class Mediator {
  void join(User u, String c);
  void msg(String from, String c, String m);
}

class ChannelMediator implements Mediator {
  final map = <String, List<User>>{};

  @override
  void join(User u, String c) {
    map.putIfAbsent(c, () => []);
    map[c]!.add(u);
    print('${u.name} join $c');
  }

  @override
  void msg(String from, String c, String m) {
    if (!map.containsKey(c)) return;
    for (var u in map[c]!) {
      if (u.name != from) u.recv(from, m);
    }
  }
}

class User {
  final String name;
  final Mediator med;
  User(this.name, this.med);

  void enter(String c) => med.join(this, c);
  void send(String c, String m) => med.msg(name, c, m);
  void recv(String f, String m) => print('$f->$name: $m');
}

void main() {
  var m = ChannelMediator();
  var a = User('a', m);
  var b = User('b', m);

  a.enter('room1');
  b.enter('room1');

  a.send('room1', 'привет');
}
