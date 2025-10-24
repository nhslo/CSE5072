abstract class Command {
  void execute();
  void undo();
}

class Light {
  void on() => print('свет включен');
  void off() => print('свет выключен');
}

class Door {
  void open() => print('дверь открыта');
  void close() => print('дверь закрыта');
}

class Thermostat {
  int temp = 20;
  void up() {
    temp++;
    print('температура $temp');
  }

  void down() {
    temp--;
    print('температура $temp');
  }
}

class LightOn implements Command {
  Light l;
  LightOn(this.l);
  void execute() => l.on();
  void undo() => l.off();
}

class LightOff implements Command {
  Light l;
  LightOff(this.l);
  void execute() => l.off();
  void undo() => l.on();
}

class DoorOpen implements Command {
  Door d;
  DoorOpen(this.d);
  void execute() => d.open();
  void undo() => d.close();
}

class DoorClose implements Command {
  Door d;
  DoorClose(this.d);
  void execute() => d.close();
  void undo() => d.open();
}

class TempUp implements Command {
  Thermostat t;
  TempUp(this.t);
  void execute() => t.up();
  void undo() => t.down();
}

class TempDown implements Command {
  Thermostat t;
  TempDown(this.t);
  void execute() => t.down();
  void undo() => t.up();
}

class Remote {
  List<Command> history = [];
  void run(Command c) {
    c.execute();
    history.add(c);
  }

  void undo() {
    if (history.isEmpty) {
      print('нет команд для отмены');
      return;
    }
    history.removeLast().undo();
  }
}

void main() {
  var light = Light();
  var door = Door();
  var temp = Thermostat();
  var r = Remote();

  r.run(LightOn(light));
  r.run(DoorOpen(door));
  r.run(TempUp(temp));
  r.undo();
  r.undo();
  r.undo();
  r.undo();
}
