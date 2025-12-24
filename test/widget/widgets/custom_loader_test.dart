import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:titanpartner/core/widgets/custom_loader.dart';

void main() {
  group('CustomLoader', () {
    testWidgets('displays three animated dots', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CustomLoader(),
          ),
        ),
      );

      await tester.pump();

      // Find the Row containing the dots
      expect(find.byType(Row), findsOneWidget);
      
      // Find containers (dots)
      expect(find.byType(Container), findsNWidgets(3));
    });

    testWidgets('uses custom size when provided', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CustomLoader(size: 20),
          ),
        ),
      );

      await tester.pump();

      final containers = tester.widgetList<Container>(find.byType(Container));
      expect(containers.length, 3);
      
      for (final container in containers) {
        expect(container.constraints?.maxWidth, 20);
        expect(container.constraints?.maxHeight, 20);
      }
    });

    testWidgets('uses custom color when provided', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: CustomLoader(color: Colors.blue),
          ),
        ),
      );

      await tester.pump();

      final containers = tester.widgetList<Container>(find.byType(Container));
      expect(containers.length, 3);
      
      for (final container in containers) {
        final decoration = container.decoration as BoxDecoration;
        expect(decoration.color, Colors.blue);
      }
    });
  });
}

