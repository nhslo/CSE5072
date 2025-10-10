import 'dart:io';
import 'dart:convert';
import 'dart:async';

enum LogLevel { info, warning, error }

class Logger {
  static Logger? _instance;
  static final Object _instanceLock = Object();

  String _filePath = 'app.log';
  LogLevel _level = LogLevel.info;

  Future<void> _lastWrite = Future.value();

  Logger._internal();

  // Ленивая потокобезопасная инициализация одиночки
  static Logger getInstance() {
    if (_instance == null) {
      synchronized(_instanceLock, () {
        _instance ??= Logger._internal();
      });
    }
    return _instance!;
  }

  static void synchronized(Object lock, void Function() action) {
    action();
  }

  // Установить уровень логирования
  void setLogLevel(LogLevel level) {
    _level = level;
  }

  // Установить путь к файлу логов
  void setLogFilePath(String path) {
    _filePath = path;
  }

  Future<void> loadConfig(String configPath) async {
    final file = File(configPath);
    if (!await file.exists()) return;
    try {
      final content = await file.readAsString();
      final map = jsonDecode(content) as Map<String, dynamic>;
      if (map.containsKey('logLevel')) {
        final lvl = (map['logLevel'] as String).toLowerCase();
        if (lvl == 'info') _level = LogLevel.info;
        if (lvl == 'warning') _level = LogLevel.warning;
        if (lvl == 'error') _level = LogLevel.error;
      }
      if (map.containsKey('filePath')) {
        _filePath = map['filePath'] as String;
      }
    } catch (e) {}
  }

  Future<void> log(String message, LogLevel level) {
    if (level.index < _level.index) return Future.value();

    final now = DateTime.now().toIso8601String();
    final line = '[$now] ${level.name.toUpperCase()}: $message\n';

    _lastWrite = _lastWrite.then((_) => _appendLine(line));
    return _lastWrite;
  }

  Future<void> _appendLine(String line) async {
    final file = File(_filePath);
    await file.create(recursive: true);
    final raf = file.openWrite(mode: FileMode.append);
    raf.write(line);
    await raf.flush();
    await raf.close();
  }

  // Чтение логов и фильтрация по уровню с возвратом строк
  Future<List<String>> readLogs({LogLevel? minLevel}) async {
    final file = File(_filePath);
    if (!await file.exists()) return [];

    final lines = await file.readAsLines();
    if (minLevel == null) return lines;

    return lines.where((l) {
      if (l.contains('INFO')) return LogLevel.info.index >= minLevel.index;
      if (l.contains('WARNING'))
        return LogLevel.warning.index >= minLevel.index;
      if (l.contains('ERROR')) return LogLevel.error.index >= minLevel.index;
      return false;
    }).toList();
  }
}

Future<void> main() async {
  final config = {'logLevel': 'info', 'filePath': 'logs/logger_app.log'};
  await File('logger_config.json').writeAsString(jsonEncode(config));

  final logger = Logger.getInstance();
  await logger.loadConfig('logger_config.json');

  logger.setLogLevel(LogLevel.info);

  // Симуляция параллельных "потоков" с помощью Future
  final tasks = List.generate(8, (i) {
    return Future(() async {
      final lg = Logger.getInstance(); // всегда тот же объект
      await lg.log('Поток $i: старт', LogLevel.info);
      await lg.log('Поток $i: предупреждение пример', LogLevel.warning);
      await lg.log('Поток $i: ошибка пример', LogLevel.error);
    });
  });

  await Future.wait(tasks);

  print('Все записи завершены. Прочитаем только ошибки:');
  final errors = await logger.readLogs(minLevel: LogLevel.error);
  for (var line in errors) {
    print(line);
  }

  // Покажем, что экземпляр один
  final a = Logger.getInstance();
  final b = Logger.getInstance();
  print('Singleton test identical: ${identical(a, b)}');
}
