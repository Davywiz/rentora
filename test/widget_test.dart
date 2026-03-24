import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:rentora/app.dart';

void main() {
  testWidgets('shows Rentora splash screen', (tester) async {
    await tester.pumpWidget(const ProviderScope(child: RentoraApp()));

    expect(find.text('Stay beautifully booked.'), findsOneWidget);
    expect(find.text('Rentora'), findsNothing);
  });
}
