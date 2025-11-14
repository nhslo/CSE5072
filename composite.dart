abstract class FileSystemComponent {
  final String name;
  FileSystemComponent(this.name);
  void display(int depth);
  void add(FileSystemComponent c) {}
  void remove(FileSystemComponent c) {}
  FileSystemComponent getChild(int i) => throw UnimplementedError();
}

class File extends FileSystemComponent {
  File(String name) : super(name);
  @override
  void display(int depth) {
    print("${'-' * depth} File: $name");
  }
}

class Directory extends FileSystemComponent {
  final List<FileSystemComponent> children = [];
  Directory(String name) : super(name);

  @override
  void add(FileSystemComponent c) => children.add(c);

  @override
  void remove(FileSystemComponent c) => children.remove(c);

  @override
  FileSystemComponent getChild(int i) => children[i];

  @override
  void display(int depth) {
    print("${'-' * depth} Directory: $name");
    for (var child in children) {
      child.display(depth + 2);
    }
  }
}

void main() {
  var root = Directory("Root");
  var file1 = File("File1.txt");
  var file2 = File("File2.txt");
  var subDir = Directory("SubDirectory");
  var subFile = File("SubFile1.txt");

  root.add(file1);
  root.add(file2);
  subDir.add(subFile);
  root.add(subDir);

  root.display(1);
}
