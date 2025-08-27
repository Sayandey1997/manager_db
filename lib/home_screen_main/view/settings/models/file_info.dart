class FileInfo {
  late final String name;
  late final String? type;
  late final String? size;

  FileInfo({required this.name, required this.type, required this.size});
  Map<String, dynamic> toJson() => {'name': name, 'type': type, 'size': size};
}
