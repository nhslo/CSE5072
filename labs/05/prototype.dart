abstract class IPrototype<T> {
  T clone();
}

class Section implements IPrototype<Section> {
  String title;
  String text;
  Section(this.title, this.text);
  @override
  Section clone() => Section(title, text);
}

class ImageItem implements IPrototype<ImageItem> {
  String url;
  ImageItem(this.url);
  @override
  ImageItem clone() => ImageItem(url);
}

class Document implements IPrototype<Document> {
  String title;
  String content;
  List<Section> sections = [];
  List<ImageItem> images = [];

  Document(this.title, this.content);

  void addSection(Section section) => sections.add(section);
  void addImage(ImageItem image) => images.add(image);

  @override
  Document clone() {
    final newDoc = Document(title, content);
    newDoc.sections = sections.map((s) => s.clone()).toList();
    newDoc.images = images.map((i) => i.clone()).toList();
    return newDoc;
  }

  @override
  String toString() {
    final sec = sections
        .map((s) => "Раздел: ${s.title} — ${s.text}")
        .join("\n");
    final img = images.map((i) => "Изображение: ${i.url}").join("\n");
    return "Документ: $title\nСодержимое: $content\n$sec\n$img";
  }
}

class DocumentManager {
  Document createDocument(IPrototype<Document> prototype) {
    return prototype.clone();
  }
}

void main() {
  final doc1 = Document("Отчёт", "Основное содержимое");
  doc1.addSection(Section("Введение", "О проекте"));
  doc1.addSection(Section("Заключение", "Итоги"));
  doc1.addImage(ImageItem("image1.png"));

  final manager = DocumentManager();
  final doc2 = manager.createDocument(doc1);
  doc2.title = "Отчёт (копия)";
  doc2.addImage(ImageItem("image2.png"));

  print("Оригинал:\n$doc1\n");
  print("Клон:\n$doc2");
}
