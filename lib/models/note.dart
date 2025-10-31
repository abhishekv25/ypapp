class NoteModel {
  String id;
  String title;
  String content;
  DateTime createdAt;


  NoteModel({required this.id, required this.title, required this.content, required this.createdAt});


  factory NoteModel.fromMap(String id, Map<String, dynamic> map) => NoteModel(
    id: id,
    title: map['title'] ?? '',
    content: map['content'] ?? '',
    createdAt: (map['createdAt'] as DateTime?) ?? DateTime.now(),
  );
}