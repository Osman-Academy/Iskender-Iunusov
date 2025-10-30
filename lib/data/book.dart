const sampleBooks = [
  {"id": 1, "title": "Book1", "description": "", "price": 14.5},
  {"id": 2, "title": "Book2", "description": "Some descr", "price": 12.5},
  {
    "id": 3,
    "title": "Physics",
    "description": "The elementary physics",
    "price": 22.8
  },
];

class BookItem {
  final int id;
  final String title;
  final String? description;
  final double price;

  BookItem({
    required this.id,
    required this.title,
    required this.price,
    this.description,
  });

  factory BookItem.fromMap(Map<String, dynamic> map) {
    return BookItem(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      price: map['price'],
    );
  }
}

class BookRepository {
  static List<BookItem> getBooks([int? id]) {
    if (id != null) {
      final filtered = sampleBooks.where((b) => b['id'] == id);
      if (filtered.isEmpty) return [];
      return [BookItem.fromMap(filtered.first)];
    }
    return sampleBooks.map((b) => BookItem.fromMap(b)).toList();
  }
}
