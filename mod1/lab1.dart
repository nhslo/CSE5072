abstract class Employee {
  String name;
  int id;
  String position;

  Employee(this.name, this.id, this.position);

  double calculateSalary();

  @override
  String toString() {
    return "$position: $name (ID: $id)";
  }
}

class Worker extends Employee {
  double hourlyRate;
  int hoursWorked;

  Worker(String name, int id, this.hourlyRate, this.hoursWorked)
    : super(name, id, "Рабочий");

  @override
  double calculateSalary() {
    return hourlyRate * hoursWorked;
  }
}

class Manager extends Employee {
  double baseSalary;
  double bonus;

  Manager(String name, int id, this.baseSalary, this.bonus)
    : super(name, id, "Менеджер");

  @override
  double calculateSalary() {
    return baseSalary + bonus;
  }
}

class EmployeeSystem {
  List<Employee> employees = [];

  void addEmployee(Employee employee) {
    employees.add(employee);
    print("Добавлен сотрудник: $employee");
  }

  void showSalaries() {
    print("\n--- Расчет зарплаты сотрудников ---");
    for (var emp in employees) {
      print("${emp.toString()} → Зарплата: ${emp.calculateSalary()}");
    }
  }
}

void main() {
  var system = EmployeeSystem();

  system.addEmployee(Worker("Иван", 1, 500, 160));
  system.addEmployee(Worker("Сергей", 2, 450, 150));

  system.addEmployee(Manager("Мария", 3, 80000, 15000));
  system.addEmployee(Manager("Алексей", 4, 90000, 20000));

  system.showSalaries();
}
