import 'dart:ui' show Size;

import 'package:flutter_test/flutter_test.dart';
import 'package:parallax/main.dart';
import 'package:parallax/presentation/screens/quickplay_screen_widget.dart';

void main() {
  testWidgets('Parallax shell shows Quickplay content', (WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(1600, 1200));
    addTearDown(() => tester.binding.setSurfaceSize(null));

    await tester.pumpWidget(const MainApp());
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 100));

    expect(find.byType(QuickPlayScreenWidget), findsOneWidget);
    expect(find.textContaining('quickplay'), findsWidgets);
    expect(find.text('pins'), findsOneWidget);
  });
}
