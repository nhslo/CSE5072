import 'dart:io';
import 'dart:async';

enum LogLevel { info, warning, error }

class Logger {
  static Logger? _instance;
  static final _lock = Object();
  static LogLevel _currentLevel = LogLevel.info;
  static String _filePath = "app.log";
  final _logLock = Object();

  Logger._internal();

  static Logger getInstance() {
    if (_instance == null) {
      synchronized(_lock, () {
        _instance ??= Logger._internal();
      });
    }
    return _instance!;
  }

  static void synchronized(Object lock, void Function() action) {
    action();
  }

  void setLogLevel(LogLevel level) {
    _currentLevel = level;
  }

  void setLogFilePath(String path) {
    _filePath = path;
  }

  Future<void> log(String message, LogLevel level) async {
    if (level.index >= _currentLevel.index) {
      final now = DateTime.now();
      final logLine =
          "[${now.toIso8601String()}] ${level.name.toUpperCase()}: $message\n";
      synchronized(_logLock, () async {
        final file = File(_filePath);
        await file.writeAsString(logLine, mode: FileMode.append);
      });
    }
  }
}

Future<void> main() async {
  final logger = Logger.getInstance();
  logger.setLogLevel(LogLevel.info);
  logger.setLogFilePath("logs.txt");

  final tasks = List.generate(5, (i) async {
    final log = Logger.getInstance();
    await log.log("Поток $i: инфо", LogLevel.info);
    await log.log("Поток $i: предупреждение", LogLevel.warning);
    await log.log("Поток $i: ошибка", LogLevel.error);
  });

  await Future.wait(tasks);
  print("Все потоки завершили запись логов.");
}
