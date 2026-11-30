import 'package:flutter_test/flutter_test.dart';
import 'package:parking_mobile_app/main.dart';

void main() {
  testWidgets('Parking dashboard loads', (WidgetTester tester) async {
    await tester.pumpWidget(const ParkingApp());

    expect(find.text('PARKING'), findsOneWidget);
    expect(find.text('YOUR REWARDS BALANCE'), findsOneWidget);
    expect(find.text('Find Parking'), findsOneWidget);
    expect(find.text('Leaving Parking'), findsOneWidget);
    expect(find.text('Rent My Space'), findsOneWidget);
    expect(find.text('Business Offers'), findsOneWidget);
  });
}
