import 'book.dart';

abstract class BookApi {
  Future<List<BookItem>> fetchAll();
  Future<BookItem> fetchOne(int id);
}

class BookApiImpl implements BookApi {
  @override
  Future<List<BookItem>> fetchAll() async {
    return Future.delayed(
        const Duration(seconds: 1), () => BookRepository.getBooks());
  }

  @override
  Future<BookItem> fetchOne(int id) async {
    return Future.delayed(const Duration(seconds: 1), () {
      final result = BookRepository.getBooks(id);
      if (result.isEmpty) throw Exception('Book not found');
      return result.first;
    });
  }
}
