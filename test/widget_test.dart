import 'package:flutter_test/flutter_test.dart';
import 'package:nexora_one/app.dart';

void main() {
  testWidgets('NEXORA ONE app launches', (WidgetTester tester) async {
    await tester.pumpWidget(const NexoraApp());

    expect(find.text('NEXORA ONE'), findsWidgets);
    expect(find.text('Continue to NEXORA'), findsOneWidget);
  });
}
