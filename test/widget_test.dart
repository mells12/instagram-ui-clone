import 'package:flutter_test/flutter_test.dart';
import 'package:instagram_ui/main.dart';

void main() {
  testWidgets('App launches and shows splash screen', (WidgetTester tester) async {
    await tester.pumpWidget(const InstagramCloneApp());
    expect(find.text('Instagram'), findsOneWidget);
  });
}
