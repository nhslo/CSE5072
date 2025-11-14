abstract class FileSystemComponent {
  final String name;
  FileSystemComponent(this.name);

  void display(int depth);
  int getSize();
}


class FileItem extends FileSystemComponent {
  final int size;

  FileItem(String name, this.size) : super(name);

  @override
  void display(int depth) {
    print("${' ' * depth}- File: $name ($size bytes)");
  }

  @override
  int getSize() => size;
}

class DirectoryItem extends FileSystemComponent {
  final List<FileSystemComponent> children = [];

  DirectoryItem(String name) : super(name);

  @override
  void display(int depth) {
    print("${' ' * depth}+ Directory: $name");
    for (var c in children) {
      c.display(depth + 2);
    }
  }

  @override
  int getSize() {
    int total = 0;
    for (var c in children) {
      total += c.getSize();
    }
    return total;
  }

  void add(FileSystemComponent component) {
    if (children.contains(component)) {
      print("Component '${component.name}' already exists in '$name'");
      return;
    }
    children.add(component);
  }

  void remove(FileSystemComponent component) {
    if (!children.contains(component)) {
      print("Component '${component.name}' not found in '$name'");
      return;
    }
    children.remove(component);
  }
}

void main() {
  var root = DirectoryItem("Root");
  var docs = DirectoryItem("Documents");
  var pics = DirectoryItem("Pictures");

  var file1 = FileItem("resume.pdf", 1200);
  var file2 = FileItem("notes.txt", 800);
  var img1 = FileItem("photo1.jpg", 5400);
  var img2 = FileItem("photo2.png", 6200);

  docs.add(file1);
  docs.add(file2);

  pics.add(img1);
  pics.add(img2);

  root.add(docs);
  root.add(pics);

  root.display(0);

  print("\nTotal size: ${root.getSize()} bytes");
}
