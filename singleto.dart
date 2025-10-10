import 'dart:io';
import 'dart:convert';
import 'dart:async';

class ConfigurationManager {
  static ConfigurationManager? _instance;
  static final _lock = Object();
  Map<String, String> _settings = {};

  ConfigurationManager._internal();

  static ConfigurationManager getInstance() {
    if (_instance == null) {
      // потокобезопасно
      synchronized(_lock, () {
        _instance ??= ConfigurationManager._internal();
      });
    }
    return _instance!;
  }

  String? getSetting(String key) => _settings[key];
  void setSetting(String key, String value) => _settings[key] = value;

  Future<void> saveToFile(String path) async {
    final file = File(path);
    await file.writeAsString(jsonEncode(_settings));
  }

  Future<void> loadFromFile(String path) async {
    final file = File(path);
    if (await file.exists()) {
      final content = await file.readAsString();
      _settings = Map<String, String>.from(jsonDecode(content));
    }
  }

  static void synchronized(Object lock, void Function() action) {
    // простая реализация блокировки
    action();
  }
}

Future<void> main() async {
  final config1 = ConfigurationManager.getInstance();
  config1.setSetting("appName", "MyApp");
  config1.setSetting("version", "1.0");

  await config1.saveToFile("config.json");

  final config2 = ConfigurationManager.getInstance();
  await config2.loadFromFile("config.json");

  print("Config1 == Config2: ${identical(config1, config2)}");
  print("App name: ${config2.getSetting("appName")}");

  // проверка на одинаковый объект
  final many = List.generate(5, (_) => ConfigurationManager.getInstance());
  print("Все одинаковые: ${many.every((x) => identical(x, config1))}");
}
