import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:parking_mobile_app/main.dart';

void main() {
  testWidgets('Parking dashboard loads', (WidgetTester tester) async {
    await tester.pumpWidget(const ParkingApp());

    expect(find.text('PARKING'), findsOneWidget);
    expect(find.text('YOUR REWARDS'), findsOneWidget);
    expect(find.text('Find Parking'), findsOneWidget);
    expect(find.text('Leaving Parking'), findsOneWidget);
    expect(find.text('Rent My Space'), findsOneWidget);
    expect(find.text('Business Offers'), findsOneWidget);
  });

  testWidgets('Find Parking screen loads', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: FindParkingScreen()),
    );

    expect(find.text('Find a Parking Spot'), findsOneWidget);
    expect(find.text('Street Parking'), findsWidgets);
    expect(find.text('Private Parking'), findsWidgets);
    expect(find.text('4 parking listings'), findsOneWidget);
  });

  testWidgets('Leaving Parking screen loads', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: LeavingParkingScreen()),
    );

    expect(find.text('Announce Your Departure'), findsOneWidget);
    expect(find.text('Street name'), findsOneWidget);
    expect(find.text('Nearest cross street'), findsOneWidget);
    expect(find.text('Announce Departure'), findsOneWidget);
  });

  testWidgets('Leaving Parking awards 5 demo points', (WidgetTester tester) async {
    await tester.pumpWidget(
      const MaterialApp(home: LeavingParkingScreen()),
    );

    await tester.enterText(
      find.widgetWithText(TextField, 'Example: Valencia Street'),
      'Valencia Street',
    );

    await tester.enterText(
      find.widgetWithText(TextField, 'Example: 18th Street'),
      '18th Street',
    );

    await tester.tap(find.text('Announce Departure'));
    await tester.pumpAndSettle();

    expect(find.text('Departure Announced!'), findsOneWidget);
    expect(find.text('+5 Points'), findsOneWidget);
  });
}
