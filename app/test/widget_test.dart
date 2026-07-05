import 'package:flutter_test/flutter_test.dart';

import 'package:get_my_car_ai/main.dart';

void main() {
  testWidgets('shows app title', (WidgetTester tester) async {
    await tester.pumpWidget(const GetMyCarApp());

    expect(find.text('Get My Car AI'), findsOneWidget);
    expect(find.text('Vehicle Intelligence Platform'), findsOneWidget);
  });
}
