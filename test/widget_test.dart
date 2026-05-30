import 'package:flutter_test/flutter_test.dart';

import 'package:aura_fashion/main.dart';

void main() {
  testWidgets('Aura Fashion splash renders', (tester) async {
    await tester.pumpWidget(const AuraFashionApp());

    expect(find.text('AURA'), findsOneWidget);
    expect(find.text('Fashion that feels personal.'), findsOneWidget);
  });
}
