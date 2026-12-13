abstract class ICommand {
  void execute();
  void undo();
}

class Light {
  final String name;
  bool isOn = false;
  Light(this.name);

  void on() {
    isOn = true;
    print('$name: включен');
  }

  void off() {
    isOn = false;
    print('$name: выключен');
  }
}

class Television {
  final String name;
  bool isOn = false;
  Television(this.name);

  void on() {
    isOn = true;
    print('$name: включен');
  }

  void off() {
    isOn = false;
    print('$name: выключен');
  }
}

class LightOn implements ICommand {
  final Light light;
  LightOn(this.light);
  @override
  void execute() => light.on();
  @override
  void undo() => light.off();
}

class LightOff implements ICommand {
  final Light light;
  LightOff(this.light);
  @override
  void execute() => light.off();
  @override
  void undo() => light.on();
}

class TvOn implements ICommand {
  final Television tv;
  TvOn(this.tv);
  @override
  void execute() => tv.on();
  @override
  void undo() => tv.off();
}

class TvOff implements ICommand {
  final Television tv;
  TvOff(this.tv);
  @override
  void execute() => tv.off();
  @override
  void undo() => tv.on();
}

class Macro implements ICommand {
  final List<ICommand> cmds;
  Macro(this.cmds);

  @override
  void execute() {
    for (var c in cmds) {
      c.execute();
    }
  }

  @override
  void undo() {
    for (var c in cmds.reversed) {
      c.undo();
    }
  }
}

class Remote {
  ICommand? onCmd;
  ICommand? offCmd;

  void set(ICommand on, ICommand off) {
    onCmd = on;
    offCmd = off;
  }

  void on() => onCmd?.execute();
  void off() => offCmd?.execute();
}

void main() {
  var hallLight = Light('холл');
  var tv = Television('тв');

  var remote = Remote();

  // управление светом
  remote.set(LightOn(hallLight), LightOff(hallLight));
  remote.on();
  remote.off();

  // управление тв
  remote.set(TvOn(tv), TvOff(tv));
  remote.on();
  remote.off();

  // макрокоманда
  var macro = Macro([LightOn(hallLight), TvOn(tv)]);
  print('макро on');
  macro.execute();
  print('макро off');
  macro.undo();
}
