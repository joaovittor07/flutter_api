import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_biblioteca_api/book/book_model.dart';

void main() {
  group('BookModel Unit Tests', () {
    test('should create BookModel from JSON correctly', () {
      // Arrange
      final json = {
        'kind': 'books#volume',
        'id': 'test123',
        'etag': 'etag123',
        'selfLink': 'https://test.com',
        'volumeInfo': {
          'title': 'Test Book',
          'authors': ['Author One', 'Author Two'],
          'publisher': 'Test Publisher',
          'publishedDate': '2023-01-01',
          'description': 'A test book description',
          'pageCount': 300,
          'printType': 'BOOK',
          'language': 'en',
          'imageLinks': {
            'smallThumbnail': 'https://test.com/small.jpg',
            'thumbnail': 'https://test.com/thumb.jpg',
          }
        },
        'saleInfo': {
          'country': 'US',
          'saleability': 'FOR_SALE',
          'isEbook': true,
        }
      };

      // Act
      final book = BookModel.fromJson(json);

      // Assert
      expect(book.kind, 'books#volume');
      expect(book.id, 'test123');
      expect(book.etag, 'etag123');
      expect(book.selfLink, 'https://test.com');
      expect(book.volumeInfo?.title, 'Test Book');
      expect(book.volumeInfo?.authors, ['Author One', 'Author Two']);
      expect(book.volumeInfo?.publisher, 'Test Publisher');
      expect(book.volumeInfo?.pageCount, 300);
      expect(book.saleInfo?.country, 'US');
      expect(book.saleInfo?.isEbook, true);
    });

    test('should convert BookModel to JSON correctly', () {
      // Arrange
      final book = BookModel(
        kind: 'books#volume',
        id: 'test456',
        etag: 'etag456',
        selfLink: 'https://example.com',
      );

      // Act
      final json = book.toJson();

      // Assert
      expect(json['kind'], 'books#volume');
      expect(json['id'], 'test456');
      expect(json['etag'], 'etag456');
      expect(json['selfLink'], 'https://example.com');
    });

    test('should handle null values in JSON parsing', () {
      // Arrange
      final json = {
        'kind': 'books#volume',
        'id': 'test789',
      };

      // Act
      final book = BookModel.fromJson(json);

      // Assert
      expect(book.kind, 'books#volume');
      expect(book.id, 'test789');
      expect(book.volumeInfo, isNull);
      expect(book.saleInfo, isNull);
      expect(book.accessInfo, isNull);
    });

    test('should handle VolumeInfo with all fields', () {
      // Arrange
      final json = {
        'title': 'Complete Book',
        'authors': ['Author A', 'Author B', 'Author C'],
        'publisher': 'Great Publisher',
        'publishedDate': '2023-12-06',
        'description': 'A comprehensive book',
        'pageCount': 500,
        'printedPageCount': 498,
        'printType': 'BOOK',
        'averageRating': 4.5,
        'ratingsCount': 100,
        'maturityRating': 'NOT_MATURE',
        'allowAnonLogging': true,
        'contentVersion': '1.2.3',
        'language': 'en',
        'previewLink': 'https://preview.com',
        'infoLink': 'https://info.com',
        'canonicalVolumeLink': 'https://canonical.com',
      };

      // Act
      final volumeInfo = VolumeInfo.fromJson(json);

      // Assert
      expect(volumeInfo.title, 'Complete Book');
      expect(volumeInfo.authors?.length, 3);
      expect(volumeInfo.publisher, 'Great Publisher');
      expect(volumeInfo.pageCount, 500);
      expect(volumeInfo.averageRating, 4.5);
      expect(volumeInfo.ratingsCount, 100);
      expect(volumeInfo.language, 'en');
    });

    test('should serialize and deserialize VolumeInfo correctly', () {
      // Arrange
      final original = VolumeInfo(
        title: 'Serialization Test',
        authors: ['Test Author'],
        publisher: 'Test Pub',
        pageCount: 250,
        language: 'pt',
      );

      // Act
      final json = original.toJson();
      final deserialized = VolumeInfo.fromJson(json);

      // Assert
      expect(deserialized.title, original.title);
      expect(deserialized.authors, original.authors);
      expect(deserialized.publisher, original.publisher);
      expect(deserialized.pageCount, original.pageCount);
      expect(deserialized.language, original.language);
    });
  });

  group('ImageLinks Unit Tests', () {
    test('should create ImageLinks from JSON', () {
      // Arrange
      final json = {
        'smallThumbnail': 'https://small.jpg',
        'thumbnail': 'https://thumb.jpg',
      };

      // Act
      final imageLinks = ImageLinks.fromJson(json);

      // Assert
      expect(imageLinks.smallThumbnail, 'https://small.jpg');
      expect(imageLinks.thumbnail, 'https://thumb.jpg');
    });

    test('should convert ImageLinks to JSON', () {
      // Arrange
      final imageLinks = ImageLinks(
        smallThumbnail: 'https://test-small.jpg',
        thumbnail: 'https://test-thumb.jpg',
      );

      // Act
      final json = imageLinks.toJson();

      // Assert
      expect(json['smallThumbnail'], 'https://test-small.jpg');
      expect(json['thumbnail'], 'https://test-thumb.jpg');
    });
  });

  group('SaleInfo Unit Tests', () {
    test('should parse SaleInfo correctly', () {
      // Arrange
      final json = {
        'country': 'BR',
        'saleability': 'FOR_SALE',
        'isEbook': false,
      };

      // Act
      final saleInfo = SaleInfo.fromJson(json);

      // Assert
      expect(saleInfo.country, 'BR');
      expect(saleInfo.saleability, 'FOR_SALE');
      expect(saleInfo.isEbook, false);
    });
  });
}
