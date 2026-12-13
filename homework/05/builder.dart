class Report {
  String header = '';
  String content = '';
  String footer = '';

  String display() => "$header\n\n$content\n\n$footer";
}

abstract class IReportBuilder {
  void setHeader(String text);
  void setContent(String text);
  void setFooter(String text);
  Report getReport();
}

class TextReportBuilder implements IReportBuilder {
  final Report _report = Report();
  @override
  void setHeader(String text) => _report.header = text;
  @override
  void setContent(String text) => _report.content = text;
  @override
  void setFooter(String text) => _report.footer = text;
  @override
  Report getReport() => _report;
}

class HtmlReportBuilder implements IReportBuilder {
  final Report _report = Report();
  @override
  void setHeader(String text) => _report.header = "<h1>$text</h1>";
  @override
  void setContent(String text) => _report.content = "<p>$text</p>";
  @override
  void setFooter(String text) => _report.footer = "<footer>$text</footer>";
  @override
  Report getReport() => _report;
}

class ReportDirector {
  Report build(
    IReportBuilder builder,
    String header,
    String content,
    String footer,
  ) {
    builder.setHeader(header);
    builder.setContent(content);
    builder.setFooter(footer);
    return builder.getReport();
  }
}

void main() {
  final director = ReportDirector();

  final textBuilder = TextReportBuilder();
  final textReport = director.build(
    textBuilder,
    "Отчёт",
    "Содержимое",
    "Подвал",
  );
  print("--- Текстовый отчёт ---");
  print(textReport.display());

  final htmlBuilder = HtmlReportBuilder();
  final htmlReport = director.build(
    htmlBuilder,
    "HTML Отчёт",
    "Параграф",
    "Контакты",
  );
  print("\n--- HTML отчёт ---");
  print(htmlReport.display());
}
