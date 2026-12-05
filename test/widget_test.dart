import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:planlama/main.dart';

void main() {
  testWidgets('Planora uygulaması açılır', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: PlanoraApp()));
    expect(find.text('Planora'), findsOneWidget);
  });
}
