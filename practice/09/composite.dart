abstract class OrganizationComponent {
  final String name;
  OrganizationComponent(this.name);
  void display(int depth);
  double getBudget();
  int getEmployeeCount();
  void add(OrganizationComponent c) {}
  void remove(OrganizationComponent c) {}
  OrganizationComponent? findByName(String n) => null;
  void changeSalary(double v) {}
  List<Employee> getAllEmployees() => [];
}

class Employee extends OrganizationComponent {
  String position;
  double salary;

  Employee(String name, this.position, this.salary) : super(name);

  @override
  void display(int depth) {
    print("${'-' * depth} $name ($position) Salary: $salary");
  }

  @override
  double getBudget() => salary;

  @override
  int getEmployeeCount() => 1;

  @override
  OrganizationComponent? findByName(String n) => name == n ? this : null;

  @override
  void changeSalary(double v) => salary = v;

  @override
  List<Employee> getAllEmployees() => [this];
}

class Contractor extends OrganizationComponent {
  double payment;
  Contractor(String name, this.payment) : super(name);

  @override
  void display(int depth) {
    print("${'-' * depth} $name (Contractor) Payment: $payment");
  }

  @override
  double getBudget() => 0;

  @override
  int getEmployeeCount() => 0;

  @override
  OrganizationComponent? findByName(String n) => name == n ? this : null;

  @override
  List<Employee> getAllEmployees() => [];
}

class Department extends OrganizationComponent {
  final List<OrganizationComponent> children = [];

  Department(String name) : super(name);

  @override
  void add(OrganizationComponent c) => children.add(c);

  @override
  void remove(OrganizationComponent c) => children.remove(c);

  @override
  void display(int depth) {
    print("${'-' * depth} Department: $name");
    for (var c in children) {
      c.display(depth + 2);
    }
  }

  @override
  double getBudget() {
    double sum = 0;
    for (var c in children) sum += c.getBudget();
    return sum;
  }

  @override
  int getEmployeeCount() {
    int count = 0;
    for (var c in children) count += c.getEmployeeCount();
    return count;
  }

  @override
  OrganizationComponent? findByName(String n) {
    if (name == n) return this;
    for (var c in children) {
      var r = c.findByName(n);
      if (r != null) return r;
    }
    return null;
  }

  @override
  List<Employee> getAllEmployees() {
    List<Employee> result = [];
    for (var c in children) {
      result.addAll(c.getAllEmployees());
    }
    return result;
  }
}

void main() {
  var ceo = Department("Head Office");

  var it = Department("IT");
  it.add(Employee("Serii", "Developer", 3000));
  it.add(Employee("Bibka", "Admin", 2500));
  it.add(Contractor("TempWorker", 400));

  var hr = Department("HR");
  hr.add(Employee("Clarka", "HR Manager", 2800));

  ceo.add(it);
  ceo.add(hr);

  ceo.display(1);
  print("");

  print("Total budget: ${ceo.getBudget()}");
  print("Total employees: ${ceo.getEmployeeCount()}");
  print("");

  var found = ceo.findByName("Alice");
  if (found != null) found.display(1);

  print("");
  print("All employees:");
  for (var e in ceo.getAllEmployees()) {
    print("${e.name} – ${e.position}");
  }
}
