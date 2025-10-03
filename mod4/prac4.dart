abstract class Document {
  final String title;
  final String author;

  Document(this.title, this.author);

  void open();
}

class Report extends Document {
  final DateTime createdAt;
  Report(String title, String author, this.createdAt) : super(title, author);

  @override
  void open() {
    print("Открыт отчет: $title, автор $author, создан $createdAt");
  }
}

class Resume extends Document {
  final int yearsOfExperience;
  Resume(String title, String author, this.yearsOfExperience) : super(title, author);

  @override
  void open() {
    print("Открыто резюме: $title, автор $author, опыт $yearsOfExperience лет");
  }
}

class Letter extends Document {
  final String recipient;
  Letter(String title, String author, this.recipient) : super(title, author);

  @override
  void open() {
    print("Открыто письмо: $title, автор $author, адресат $recipient");
  }
}

class Invoice extends Document {
  final double amount;
  final String currency;
  Invoice(String title, String author, this.amount, this.currency) : super(title, author);

  @override
  void open() {
    print("Открыт счет: $title, автор $author, сумма $amount $currency");
  }
}

abstract class DocumentCreator {
  Document createDocument();
}

class ReportCreator extends DocumentCreator {
  final String title;
  final String author;
  final DateTime createdAt;

  ReportCreator(this.title, this.author, this.createdAt);

  @override
  Document createDocument() => Report(title, author, createdAt);
}

class ResumeCreator extends DocumentCreator {
  final String title;
  final String author;
  final int yearsOfExperience;

  ResumeCreator(this.title, this.author, this.yearsOfExperience);

  @override
  Document createDocument() => Resume(title, author, yearsOfExperience);
}

class LetterCreator extends DocumentCreator {
  final String title;
  final String author;
  final String recipient;

  LetterCreator(this.title, this.author, this.recipient);

  @override
  Document createDocument() => Letter(title, author, recipient);
}

class InvoiceCreator extends DocumentCreator {
  final String title;
  final String author;
  final double amount;
  final String currency;

  InvoiceCreator(this.title, this.author, this.amount, this.currency);

  @override
  Document createDocument() => Invoice(title, author, amount, currency);
}

void main() {
  DocumentCreator reportCreator = ReportCreator("Годовой отчет", "Иванов", DateTime.now());
  Document report = reportCreator.createDocument();
  report.open();

  DocumentCreator resumeCreator = ResumeCreator("Резюме", "Петров", 5);
  Document resume = resumeCreator.createDocument();
  resume.open();

  DocumentCreator letterCreator = LetterCreator("Письмо", "Сидоров", "Мария");
  Document letter = letterCreator.createDocument();
  letter.open();

  DocumentCreator invoiceCreator = InvoiceCreator("Счет", "Компания А", 1500.50, "USD");
  Document invoice = invoiceCreator.createDocument();
  invoice.open();
}
