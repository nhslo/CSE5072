class Book {
  String title;
  String author;
  String isbn;
  int copies;

  Book(this.title, this.author, this.isbn, this.copies);

  @override
  String toString() {
    return "$title, $author (ISBN: $isbn, Экземпляров: $copies)";
  }
}

class Reader {
  String name;
  int id;

  Reader(this.name, this.id);

  @override
  String toString() {
    return "Читатель: $name (ID: $id)";
  }
}

class Library {
  List<Book> books = [];
  List<Reader> readers = [];

  void addBook(Book book) {
    books.add(book);
    print("Книга добавлена: ${book.title}");
  }

  void removeBook(String isbn) {
    books.removeWhere((book) => book.isbn == isbn);
    print("Книга с ISBN $isbn удалена");
  }

  void registerReader(Reader reader) {
    readers.add(reader);
    print("Зарегистрирован ${reader.name}");
  }

  void removeReader(int id) {
    readers.removeWhere((reader) => reader.id == id);
    print("Читатель с ID $id удалён");
  }

  void lendBook(String isbn, int readerId) {
    Book? book = books.firstWhere(
      (b) => b.isbn == isbn && b.copies > 0,
      orElse: () => Book("", "", "", 0),
    );

    if (book.title.isNotEmpty) {
      book.copies--;
      print("Книга '${book.title}' выдана читателю с ID $readerId");
    } else {
      print("Книга с ISBN $isbn недоступна");
    }
  }

  void returnBook(String isbn) {
    Book? book = books.firstWhere(
      (b) => b.isbn == isbn,
      orElse: () => Book("", "", "", 0),
    );

    if (book.title.isNotEmpty) {
      book.copies++;
      print("Книга '${book.title}' возвращена в библиотеку");
    } else {
      print("Книга с ISBN $isbn не найдена");
    }
  }

  void showBooks() {
    print("\n--- Список книг ---");
    for (var book in books) {
      print(book);
    }
  }

  void showReaders() {
    print("\n--- Список читателей ---");
    for (var reader in readers) {
      print(reader);
    }
  }
}

void main() {
  var library = Library();

  library.addBook(Book("Война и мир", "Лев Толстой", "12345", 3));
  library.addBook(
    Book("Преступление и наказание", "Ф. Достоевский", "67890", 2),
  );

  library.registerReader(Reader("Алексей", 1));
  library.registerReader(Reader("Мария", 2));

  library.showBooks();
  library.showReaders();

  library.lendBook("12345", 1);
  library.lendBook("67890", 2);

  library.lendBook("67890", 1);
  library.lendBook("67890", 2);

  library.returnBook("67890");

  library.removeBook("12345");
  library.removeReader(1);

  library.showBooks();
  library.showReaders();
}
