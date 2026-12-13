import 'dart:io';

class ReportStyle {
  String backgroundColor;
  String fontColor;
  int fontSize;

  ReportStyle({
    this.backgroundColor = 'white',
    this.fontColor = 'black',
    this.fontSize = 12,
  });
}

class Report {
  String header = '';
  String content = '';
  String footer = '';
  final Map<String, String> sections = {};
  ReportStyle style = ReportStyle();

  void export(String format) {
    if (format == 'text') {
      File('report.txt').writeAsStringSync(toString());
      print('Отчёт экспортирован в report.txt');
    } else if (format == 'html') {
      final html =
          '''
<html>
<head><title>$header</title></head>
<body style="background-color:${style.backgroundColor}; color:${style.fontColor}; font-size:${style.fontSize}px;">
<h1>$header</h1>
<p>$content</p>
${sections.entries.map((e) => '<h2>${e.key}</h2><p>${e.value}</p>').join('\n')}
<footer>$footer</footer>
</body></html>
''';
      File('report.html').writeAsStringSync(html);
      print('Отчёт экспортирован в report.html');
    } else if (format == 'pdf') {
      File('report.pdf').writeAsStringSync('PDF export imitation for: $header');
      print('Отчёт экспортирован в report.pdf (имитация)');
    }
  }

  @override
  String toString() {
    final sb = StringBuffer();
    sb.writeln('=== $header ===');
    sb.writeln(content);
    sections.forEach((k, v) {
      sb.writeln('-- $k --');
      sb.writeln(v);
    });
    sb.writeln('=== $footer ===');
    return sb.toString();
  }
}

abstract class IReportBuilder {
  void setHeader(String header);
  void setContent(String content);
  void setFooter(String footer);
  void addSection(String sectionName, String sectionContent);
  void setStyle(ReportStyle style);
  Report getReport();
}

class TextReportBuilder implements IReportBuilder {
  final Report _report = Report();
  void setHeader(String header) => _report.header = header;
  void setContent(String content) => _report.content = content;
  void setFooter(String footer) => _report.footer = footer;
  void addSection(String sectionName, String sectionContent) =>
      _report.sections[sectionName] = sectionContent;
  void setStyle(ReportStyle style) => _report.style = style;
  Report getReport() => _report;
}

class HtmlReportBuilder implements IReportBuilder {
  final Report _report = Report();
  void setHeader(String header) => _report.header = header;
  void setContent(String content) => _report.content = content;
  void setFooter(String footer) => _report.footer = footer;
  void addSection(String sectionName, String sectionContent) =>
      _report.sections[sectionName] = sectionContent;
  void setStyle(ReportStyle style) => _report.style = style;
  Report getReport() => _report;
}

class PdfReportBuilder implements IReportBuilder {
  final Report _report = Report();
  void setHeader(String header) => _report.header = header;
  void setContent(String content) => _report.content = content;
  void setFooter(String footer) => _report.footer = footer;
  void addSection(String sectionName, String sectionContent) =>
      _report.sections[sectionName] = sectionContent;
  void setStyle(ReportStyle style) => _report.style = style;
  Report getReport() => _report;
}

class ReportDirector {
  void constructReport(IReportBuilder builder, ReportStyle style) {
    builder.setStyle(style);
    builder.setHeader('Отчёт о продажах');
    builder.setContent('Содержимое основного отчёта...');
    builder.addSection('Продажи по регионам', 'Данные по регионам...');
    builder.addSection('Продажи по продуктам', 'Данные по продуктам...');
    builder.setFooter('Конец отчёта');
  }
}

void main() {
  final style = ReportStyle(
    backgroundColor: 'lightgray',
    fontColor: 'blue',
    fontSize: 14,
  );
  final director = ReportDirector();

  final textBuilder = TextReportBuilder();
  director.constructReport(textBuilder, style);
  final textReport = textBuilder.getReport();
  textReport.export('text');

  final htmlBuilder = HtmlReportBuilder();
  director.constructReport(htmlBuilder, style);
  final htmlReport = htmlBuilder.getReport();
  htmlReport.export('html');

  final pdfBuilder = PdfReportBuilder();
  director.constructReport(pdfBuilder, style);
  final pdfReport = pdfBuilder.getReport();
  pdfReport.export('pdf');
}
