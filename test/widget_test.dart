import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:valopedia_mobile/main.dart';

void main() {
  testWidgets('archive loads and tabs navigate', (tester) async {
    await tester.pumpWidget(const ValopediaApp());
    await tester.pump(const Duration(milliseconds: 800));

    expect(find.text('VALOPEDIA'), findsOneWidget);
    expect(find.text('EN ROTACIÓN'), findsOneWidget);

    await tester.tap(find.text('Agentes'));
    await tester.pump(const Duration(milliseconds: 600));

    expect(find.text('AGENTES'), findsWidgets);
    expect(find.text('Jett'), findsWidgets);

    await tester.pumpWidget(const SizedBox.shrink());
    await tester.pump();
  });
}
