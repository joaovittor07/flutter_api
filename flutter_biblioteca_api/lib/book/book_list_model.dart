import 'book_model.dart';

class BookListModel {
  List<BookModel>? bookList;

  BookListModel({this.bookList});

  BookListModel.fromJson(Map<String, dynamic> parsedJson) {
    bookList = [];
    try {
      print("BookListModel parsing - items: ${parsedJson['items']?.length ?? 'null'}");
      if (parsedJson['items'] != null) {
        for (var v in parsedJson['items']) {
          try {
            bookList!.add(BookModel.fromJson(v));
          } catch (e) {
            print("Error parsing book item: $e");
          }
        }
      }
      print("BookListModel parsed - total books: ${bookList!.length}");
    } catch (e) {
      print("Error parsing BookListModel: $e");
      bookList = [];
    }
  }
}
