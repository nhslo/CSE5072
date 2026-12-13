enum LogLevel { error, warning, info }

class Logger {
  void log(String message, LogLevel level) {
    print("${level.toString().split('.').last.toUpperCase()}: $message");
  }
}

class Config {
  static const String connectionString =
      "Server=myServer;Database=myDb;User=myUser;Password=myPass;";
}

class DatabaseService {
  void connect() {
    print("Connecting with: ${Config.connectionString}");
  }
}

class LoggingService {
  void log(String message) {
    print("Logging to DB with: ${Config.connectionString}");
  }
}

void runDry() {
  var logger = Logger();
  logger.log("Ошибка соединения", LogLevel.error);
  logger.log("Предупреждение", LogLevel.warning);
  logger.log("Информация", LogLevel.info);

  var db = DatabaseService();
  db.connect();

  var logService = LoggingService();
  logService.log("Лог для базы");
}

void processNumbers(List<int>? numbers) {
  if (numbers == null || numbers.isEmpty) return;
  for (var number in numbers) {
    if (number > 0) print(number);
  }
}

void printPositiveNumbers(List<int> numbers) {
  for (var n in numbers..sort()) {
    if (n > 0) print(n);
  }
}

int divide(int a, int b) {
  if (b == 0) return 0;
  return a ~/ b;
}

void runKiss() {
  processNumbers([1, -2, 3, 0, -5, 6]);
  printPositiveNumbers([3, -1, 5, 0, 2]);
  print("10 ~/ 2 = ${divide(10, 2)}");
  print("10 ~/ 0 = ${divide(10, 0)}");
}

class User {
  String name;
  String email;

  User(this.name, this.email);
}

class FileReader {
  String readFile(String filePath) {
    return "file content of $filePath";
  }
}

class ReportGenerator {
  void generatePdfReport() {
    print("PDF report generated");
  }
}

void runYagni() {
  var user = User("Alice", "alice@example.com");
  print("User: ${user.name}, ${user.email}");

  var fileReader = FileReader();
  print(fileReader.readFile("data.txt"));

  var report = ReportGenerator();
  report.generatePdfReport();
}

void main() {
  print("\n=== DRY ===");
  runDry();

  print("\n=== KISS ===");
  runKiss();

  print("\n=== YAGNI ===");
  runYagni();
}
