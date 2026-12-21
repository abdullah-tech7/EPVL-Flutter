class BookModel {
  final int? id;
  final String title;
  final String author;

  const BookModel({this.id, required this.title, required this.author});

  factory BookModel.fromMap(Map<String, Object?> map) {
    return BookModel(
      id: map['id'] as int?,
      title: map['title'] as String,
      author: map['author'] as String,
    );
  }

  Map<String, Object?> toMap() => {
    if (id != null) 'id': id,
    'title': title,
    'author': author,
  };
}
