abstract class Report {
  void generate(String data) {
    collect(data);
    format();
    save();
  }

  void collect(String d) => print('data: $d');
  void format();
  void save();
}

class Pdf extends Report {
  @override
  void format() => print('format pdf');
  @override
  void save() => print('save pdf');
}

class Html extends Report {
  @override
  void format() => print('format html');
  @override
  void save() => print('save html');
}

void main() {
  Report r1 = Pdf();
  r1.generate('stats');

  Report r2 = Html();
  r2.generate('chart');
}
