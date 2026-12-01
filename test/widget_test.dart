import 'package:flutter_test/flutter_test.dart';
import 'package:uye_kayit_uygulamasi/main.dart';

void main() {
  testWidgets('Üye kayıt ekranı açılır', (WidgetTester tester) async {
    await tester.pumpWidget(const HomePage());

    expect(find.text('Üye Kayıt'), findsOneWidget);
    expect(find.text('Kaydet'), findsOneWidget);
  });
}
