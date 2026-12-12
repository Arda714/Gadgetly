import 'package:flutter_test/flutter_test.dart';

import 'package:gadgetly/main.dart';

void main() {
  testWidgets('Uygulama açılıyor', (WidgetTester tester) async {
    await tester.pumpWidget(const GadgetlyApp());
    await tester.pump();

    expect(find.text('Discover'), findsOneWidget);
  });
}
