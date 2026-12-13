class Computer {
  String cpu = '';
  String ram = '';
  String storage = '';
  String gpu = '';
  String os = '';

  @override
  String toString() {
    return "Компьютер: CPU - $cpu, RAM - $ram, Накопитель - $storage, GPU - $gpu, ОС - $os";
  }
}

abstract class IComputerBuilder {
  void setCPU();
  void setRAM();
  void setStorage();
  void setGPU();
  void setOS();
  Computer getComputer();
}

class OfficeComputerBuilder implements IComputerBuilder {
  final Computer _computer = Computer();
  @override
  void setCPU() => _computer.cpu = "Intel i3";
  @override
  void setRAM() => _computer.ram = "8GB";
  @override
  void setStorage() => _computer.storage = "1TB HDD";
  @override
  void setGPU() => _computer.gpu = "Integrated";
  @override
  void setOS() => _computer.os = "Windows 10";
  @override
  Computer getComputer() => _computer;
}

class GamingComputerBuilder implements IComputerBuilder {
  final Computer _computer = Computer();
  @override
  void setCPU() => _computer.cpu = "Intel i9";
  @override
  void setRAM() => _computer.ram = "32GB";
  @override
  void setStorage() => _computer.storage = "1TB SSD";
  @override
  void setGPU() => _computer.gpu = "NVIDIA RTX 3080";
  @override
  void setOS() => _computer.os = "Windows 11";
  @override
  Computer getComputer() => _computer;
}

class ComputerDirector {
  final IComputerBuilder builder;
  ComputerDirector(this.builder);

  void constructComputer() {
    builder.setCPU();
    builder.setRAM();
    builder.setStorage();
    builder.setGPU();
    builder.setOS();
  }

  Computer getComputer() {
    return builder.getComputer();
  }
}

void main() {
  final officeBuilder = OfficeComputerBuilder();
  final director = ComputerDirector(officeBuilder);
  director.constructComputer();
  final officePC = director.getComputer();
  print(officePC);

  final gamingBuilder = GamingComputerBuilder();
  final director2 = ComputerDirector(gamingBuilder);
  director2.constructComputer();
  final gamingPC = director2.getComputer();
  print(gamingPC);
}
