import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:hello_world/main.dart';

void main() {
  testWidgets('menampilkan halaman utama dan SnackBar', (tester) async {
    await tester.pumpWidget(const MyClass());
    await tester.pump();

    expect(find.text('Tugas Mobile Azriel'), findsOneWidget);
    expect(find.text('KING INDO'), findsOneWidget);
    expect(find.text('GAS BANG!'), findsOneWidget);
    expect(find.byIcon(Icons.add), findsNothing);

    await tester.ensureVisible(find.text('GAS BANG!'));
    await tester.tap(find.text('GAS BANG!'));
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));

    expect(find.byType(SnackBar), findsOneWidget);
    expect(find.textContaining('Menyala Abangkuuu!'), findsOneWidget);

    await tester.pump(const Duration(seconds: 5));
  });
}
