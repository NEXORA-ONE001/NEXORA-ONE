import 'package:flutter_test/flutter_test.dart';
import 'package:nexora_one/app.dart';

void main() {
  testWidgets('NEXORA ONE opens login after splash', (tester) async {
    await tester.pumpWidget(const NexoraApp());

    // Pastikan aplikasi berhasil dimuat.
    expect(find.byType(NexoraApp), findsOneWidget);

    // Lewati animasi splash.
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // Pastikan halaman login muncul.
    expect(find.text('Continue to NEXORA'), findsOneWidget);
  });
}
