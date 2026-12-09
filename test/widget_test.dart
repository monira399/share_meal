import 'package:flutter_test/flutter_test.dart';
import 'package:share_meal/app/app.dart';

void main() {
  testWidgets('ShareMeal app launches successfully', (WidgetTester tester) async {
    await tester.pumpWidget(const ShareMealApp());
    await tester.pump(const Duration(seconds: 3));

    expect(find.byType(ShareMealApp), findsOneWidget);
  });
}
