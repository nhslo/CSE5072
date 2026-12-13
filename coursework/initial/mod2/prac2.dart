class User {
  String name;
  String email;
  String role;

  User(this.name, this.email, this.role);

  @override
  String toString() => "User(name: $name, email: $email, role: $role)";
}

class UserManager {
  final List<User> _users = [];

  void addUser(User user) {
    _users.add(user);
    print("User added: ${user.name}");
  }

  void removeUser(String email) {
    _users.removeWhere((u) => u.email == email);
    print("User with email $email removed");
  }

  void updateUser(String email, {String? name, String? role}) {
    for (var user in _users) {
      if (user.email == email) {
        if (name != null) user.name = name;
        if (role != null) user.role = role;
        print("User with email $email updated");
        return;
      }
    }
    print("User with email $email not found");
  }

  void printUsers() {
    print("--- Users list ---");
    for (var user in _users) {
      print(user);
    }
  }
}

void main() {
  var manager = UserManager();

  manager.addUser(User("Alex", "alex@example.com", "Admin"));
  manager.addUser(User("Maria", "maria@example.com", "User"));

  manager.printUsers();

  manager.updateUser("maria@example.com", name: "Maria Petrova", role: "Admin");

  manager.removeUser("alex@example.com");

  manager.printUsers();
}
