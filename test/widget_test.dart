import 'package:flutter_test/flutter_test.dart';
import 'package:roam/app.dart';

void main() {
  testWidgets('App renders Roam text', (tester) async {
    await tester.pumpWidget(const RoamApp());
    expect(find.text('Roam'), findsOneWidget);
  });
}
