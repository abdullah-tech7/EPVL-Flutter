import 'package:sqflite/sqflite.dart';

import '../models/book_model.dart';

/// Example SQLite queries for the `books` table.
///
/// Pass the initialized database when creating this query object.
class BookQuery {
  final Database _database;

  const BookQuery(this._database);

  Future<List<BookModel>> getAll() async {
    final rows = await _database.query(
      'books',
      orderBy: 'title COLLATE NOCASE',
    );
    return rows.map(BookModel.fromMap).toList(growable: false);
  }

  Future<BookModel?> getById(int id) async {
    final rows = await _database.query(
      'books',
      where: 'id = ?',
      whereArgs: [id],
      limit: 1,
    );
    return rows.isEmpty ? null : BookModel.fromMap(rows.first);
  }

  Future<int> insert(BookModel book) {
    return _database.insert('books', book.toMap());
  }

  Future<int> update(BookModel book) {
    final id = book.id;
    if (id == null) {
      throw ArgumentError.value(
        book,
        'book',
        'Book must have an id to update.',
      );
    }

    return _database.update(
      'books',
      book.toMap(),
      where: 'id = ?',
      whereArgs: [id],
    );
  }

  Future<int> delete(int id) {
    return _database.delete('books', where: 'id = ?', whereArgs: [id]);
  }
}
