import 'package:flutter_test/flutter_test.dart';
import 'package:worksheet5_test/main.dart';

void main() {
  testWidgets('Course Explorer displays student identity and courses', (tester) async {
    await tester.pumpWidget(const CourseExplorerApp());
    expect(find.text('Course Explorer'), findsOneWidget);
    expect(find.textContaining('Liam Arta Febrio'), findsWidgets);
    expect(find.textContaining('2415051087'), findsWidgets);
    expect(find.text('Responsive Layout'), findsOneWidget);
  });
}
