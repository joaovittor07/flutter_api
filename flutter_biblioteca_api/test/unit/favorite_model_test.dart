import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_biblioteca_api/book/favorite.dart';

void main() {
  group('Favorite Model Unit Tests', () {
    test('should create Favorite from Map correctly', () {
      // Arrange
      final map = {
        'id': 1,
        'id_livro': 'book123',
        'titulo': 'Test Book Title',
        'data_hora': '2023-12-06 10:30:00',
        'small_thumbnail': 'https://example.com/thumb.jpg',
      };

      // Act
      final favorite = Favorite.fromMap(map);

      // Assert
      expect(favorite.id, 1);
      expect(favorite.idLivro, 'book123');
      expect(favorite.titulo, 'Test Book Title');
      expect(favorite.dataHora, '2023-12-06 10:30:00');
      expect(favorite.smallThumbnail, 'https://example.com/thumb.jpg');
    });

    test('should convert Favorite to Map correctly', () {
      // Arrange
      const favorite = Favorite(
        id: 2,
        idLivro: 'book456',
        titulo: 'Another Book',
        dataHora: '2023-12-07 15:45:00',
        smallThumbnail: 'https://example.com/another.jpg',
      );

      // Act
      final map = favorite.toMap();

      // Assert
      expect(map['id'], 2);
      expect(map['id_livro'], 'book456');
      expect(map['titulo'], 'Another Book');
      expect(map['data_hora'], '2023-12-07 15:45:00');
      expect(map['small_thumbnail'], 'https://example.com/another.jpg');
    });

    test('should handle null values in optional fields', () {
      // Arrange
      final map = {
        'id': null,
        'id_livro': 'book789',
        'titulo': null,
        'data_hora': null,
        'small_thumbnail': null,
      };

      // Act
      final favorite = Favorite.fromMap(map);

      // Assert
      expect(favorite.id, isNull);
      expect(favorite.idLivro, 'book789');
      expect(favorite.titulo, isNull);
      expect(favorite.dataHora, isNull);
      expect(favorite.smallThumbnail, isNull);
    });

    test('should create Favorite with only required field', () {
      // Arrange & Act
      const favorite = Favorite(idLivro: 'minimal123');

      // Assert
      expect(favorite.idLivro, 'minimal123');
      expect(favorite.id, isNull);
      expect(favorite.titulo, isNull);
      expect(favorite.dataHora, isNull);
      expect(favorite.smallThumbnail, isNull);
    });

    test('should serialize and deserialize correctly', () {
      // Arrange
      const original = Favorite(
        id: 5,
        idLivro: 'roundtrip123',
        titulo: 'Roundtrip Book',
        dataHora: '2023-12-06 12:00:00',
        smallThumbnail: 'https://roundtrip.com/image.jpg',
      );

      // Act
      final map = original.toMap();
      final deserialized = Favorite.fromMap(map);

      // Assert
      expect(deserialized.id, original.id);
      expect(deserialized.idLivro, original.idLivro);
      expect(deserialized.titulo, original.titulo);
      expect(deserialized.dataHora, original.dataHora);
      expect(deserialized.smallThumbnail, original.smallThumbnail);
    });

    test('toString should return expected format', () {
      // Arrange
      const favorite = Favorite(
        id: 10,
        idLivro: 'toString123',
      );

      // Act
      final result = favorite.toString();

      // Assert
      expect(result, contains('id: 10'));
      expect(result, contains('idLivro: toString123'));
    });

    test('should handle all fields in toMap', () {
      // Arrange
      const favorite = Favorite(
        id: 99,
        idLivro: 'complete999',
        titulo: 'Complete Test',
        dataHora: '2023-12-31 23:59:59',
        smallThumbnail: 'https://complete.com/img.png',
      );

      // Act
      final map = favorite.toMap();

      // Assert
      expect(map.keys.length, 5);
      expect(map.containsKey('id'), true);
      expect(map.containsKey('id_livro'), true);
      expect(map.containsKey('titulo'), true);
      expect(map.containsKey('data_hora'), true);
      expect(map.containsKey('small_thumbnail'), true);
    });
  });
}
