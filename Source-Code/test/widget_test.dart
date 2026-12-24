import 'package:flutter_test/flutter_test.dart';
import 'package:punctiva/app.dart';

void main() {
  testWidgets('Punctiva shell renders 4 bottom nav destinations', (tester) async {
    await tester.pumpWidget(const PunctivaApp());

    expect(find.text('Punctiva'), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Learn'), findsOneWidget);
    expect(find.text('Practice'), findsOneWidget);
    expect(find.text('Progress'), findsOneWidget);
  });
}
