import 'package:flauncher/widgets/app_icon.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets("falls back to an Android icon when bytes are missing", (tester) async {
    await tester.pumpWidget(MaterialApp(home: appIconImage(null, width: 48, height: 48)));
    expect(find.byIcon(Icons.android), findsOneWidget);
  });
}
