abstract class Command {
  void exec();
  void undo();
}

class Light {
  final String name;
  bool state = false;
  Light(this.name);
  void on() {
    state = true;
    print('$name свет вкл');
  }

  void off() {
    state = false;
    print('$name свет выкл');
  }
}

class LightOn implements Command {
  final Light l;
  LightOn(this.l);
  @override
  void exec() => l.on();
  @override
  void undo() => l.off();
}

class LightOff implements Command {
  final Light l;
  LightOff(this.l);
  @override
  void exec() => l.off();
  @override
  void undo() => l.on();
}

class Macro implements Command {
  final List<Command> list;
  Macro(this.list);
  @override
  void exec() {
    for (var c in list) c.exec();
  }

  @override
  void undo() {
    for (var c in list.reversed) c.undo();
  }
}

class Remote {
  final List<Command?> on;
  final List<Command?> off;
  final _undo = <Command>[];

  Remote(int n) : on = List.filled(n, null), off = List.filled(n, null);

  void setSlot(int i, Command? o, Command? f) {
    if (i < 0 || i >= on.length) return;
    on[i] = o;
    off[i] = f;
  }

  void pressOn(int i) {
    var c = on[i];
    if (c == null) return;
    c.exec();
    _undo.add(c);
  }

  void pressOff(int i) {
    var c = off[i];
    if (c == null) return;
    c.exec();
    _undo.add(c);
  }

  void undo() {
    if (_undo.isEmpty) return;
    _undo.removeLast().undo();
  }
}

void main() {
  var hall = Light('холл');
  var kitchen = Light('кухня');

  var r = Remote(2);
  r.setSlot(0, LightOn(hall), LightOff(hall));
  r.setSlot(1, LightOn(kitchen), LightOff(kitchen));

  r.pressOn(0);
  r.pressOn(1);
  r.undo();
}
