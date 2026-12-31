import 'package:flutter_test/flutter_test.dart';
import 'package:worksheet5_test/main.dart';

void main() {
  testWidgets('Course Explorer v2 loads JSON via Provider and shows identity', (tester) async {
    await tester.pumpWidget(const CourseExplorerV2App());
    await tester.pumpAndSettle(const Duration(seconds: 1));

    expect(find.text('Course Explorer v2'), findsOneWidget);
    expect(find.textContaining('2415051087'), findsWidgets);
    expect(find.textContaining('Liam Arta Febrio'), findsWidgets);
    expect(find.text('Git & GitHub'), findsOneWidget);
    expect(find.text('Courses'), findsWidgets);
    expect(find.text('Favorites'), findsWidgets);
  });
}
