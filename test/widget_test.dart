import 'package:flutter_test/flutter_test.dart';
import 'package:lab_prm393/main.dart';

void main() {
  testWidgets('Lab4App loads successfully',
          (WidgetTester tester) async {

        await tester.pumpWidget(const Lab4App());

        expect(find.text('Lab 4 Exercises'), findsOneWidget);
      });
}