import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:flutter_biblioteca_api/main.dart' as app;

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  group('App Integration Tests', () {
    testWidgets('should launch app and display book list screen',
        (WidgetTester tester) async {
      // Arrange & Act
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Assert
      expect(find.text('Lista de Livros'), findsOneWidget);
      expect(find.byType(AppBar), findsOneWidget);
    });

    testWidgets('should navigate to add book screen',
        (WidgetTester tester) async {
      // Arrange
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Act - Tap the FloatingActionButton
      final fabFinder = find.byType(FloatingActionButton);
      expect(fabFinder, findsOneWidget);
      await tester.tap(fabFinder);
      await tester.pumpAndSettle();

      // Assert - Should navigate to Add screen
      expect(find.text('Procurar Livros'), findsOneWidget);
    });

    testWidgets('should open drawer and navigate through menu items',
        (WidgetTester tester) async {
      // Arrange
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Act - Open drawer
      final ScaffoldState state = tester.firstState(find.byType(Scaffold));
      state.openDrawer();
      await tester.pumpAndSettle();

      // Assert - Drawer is open
      expect(find.text('Biblioteca API'), findsOneWidget);
      expect(find.text('Livros'), findsOneWidget);
      expect(find.text('Log'), findsOneWidget);
      expect(find.text('Sobre'), findsOneWidget);

      // Act - Tap on Log menu item
      await tester.tap(find.text('Log'));
      await tester.pumpAndSettle();

      // Assert - Navigate to Log screen
      expect(find.text('Log de Ações'), findsOneWidget);
    });

    testWidgets('should navigate from log back to book list',
        (WidgetTester tester) async {
      // Arrange
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Navigate to Log
      final ScaffoldState state = tester.firstState(find.byType(Scaffold));
      state.openDrawer();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Log'));
      await tester.pumpAndSettle();

      // Act - Navigate back
      await tester.pageBack();
      await tester.pumpAndSettle();

      // Assert - Should be back at book list
      expect(find.text('Lista de Livros'), findsOneWidget);
    });

    testWidgets('should navigate to about screen',
        (WidgetTester tester) async {
      // Arrange
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Act - Open drawer and tap About
      final ScaffoldState state = tester.firstState(find.byType(Scaffold));
      state.openDrawer();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sobre'));
      await tester.pumpAndSettle();

      // Assert - Navigate to About screen
      expect(find.text('Sobre'), findsAtLeastNWidgets(1));
    });

    testWidgets('complete navigation flow through all screens',
        (WidgetTester tester) async {
      // Arrange
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Assert - Start at book list
      expect(find.text('Lista de Livros'), findsOneWidget);

      // Act - Navigate to Add screen
      await tester.tap(find.byType(FloatingActionButton));
      await tester.pumpAndSettle();
      expect(find.text('Procurar Livros'), findsOneWidget);

      // Act - Go back to list
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Lista de Livros'), findsOneWidget);

      // Act - Navigate to Log
      var state = tester.firstState(find.byType(Scaffold)) as ScaffoldState;
      state.openDrawer();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Log'));
      await tester.pumpAndSettle();
      expect(find.text('Log de Ações'), findsOneWidget);

      // Act - Go back to list
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Lista de Livros'), findsOneWidget);

      // Act - Navigate to About
      state = tester.firstState(find.byType(Scaffold)) as ScaffoldState;
      state.openDrawer();
      await tester.pumpAndSettle();
      await tester.tap(find.text('Sobre'));
      await tester.pumpAndSettle();
      expect(find.text('Sobre'), findsAtLeastNWidgets(1));

      // Act - Return to list
      await tester.pageBack();
      await tester.pumpAndSettle();
      expect(find.text('Lista de Livros'), findsOneWidget);
    });

    testWidgets('should display initial CircularProgressIndicator',
        (WidgetTester tester) async {
      // Arrange & Act
      app.main();
      await tester.pump();

      // Assert - Should show loading indicator before data loads
      expect(find.byType(CircularProgressIndicator), findsAtLeastNWidgets(1));
    });

    testWidgets('app should have correct theme configuration',
        (WidgetTester tester) async {
      // Arrange & Act
      app.main();
      await tester.pumpAndSettle(const Duration(seconds: 3));

      // Assert - Find MaterialApp and check theme
      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(materialApp.theme?.primaryColor, Colors.deepPurple);
      expect(materialApp.theme?.brightness, Brightness.light);
      expect(materialApp.darkTheme?.brightness, Brightness.dark);
    });
  });
}
