import 'package:flutter_test/flutter_test.dart';
import 'package:get_my_car_ai/app.dart';

void main() {
  testWidgets('shows vehicle shell and brand', (WidgetTester tester) async {
    await tester.pumpWidget(const GetMyCarApp());
    await tester.pump(); // fonts / first frame

    expect(find.text('Get My Car AI'), findsWidgets);
    expect(find.text('Vehicle'), findsOneWidget);
    expect(find.text('Trips'), findsOneWidget);
    expect(find.text('Alerts'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('My Car'), findsOneWidget);
  });
}
