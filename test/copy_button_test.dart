import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:horizontal_credit_card/horizontal_credit_card.dart';

Widget _testApp(Widget child) {
  return WidgetsApp(
    color: const Color(0xFF000000),
    pageRouteBuilder: <T>(RouteSettings settings, WidgetBuilder builder) {
      return PageRouteBuilder<T>(
        settings: settings,
        pageBuilder: (context, _, __) => builder(context),
      );
    },
    home: child,
  );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('Copy Card Number Button Tests', () {
    testWidgets('Does not render copy button when enableCopy is false',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        _testApp(
          const HorizontalCard(
            cardNumber: '4532 8812 9043 7721',
            cardHolder: 'Alexander Wright',
            expiryDate: '09/29',
            cvv: '842',
            enableCopy: false,
          ),
        ),
      );

      expect(find.byIcon(const IconData(0xf66c, fontFamily: 'MaterialIcons')),
          findsNothing);
    });

    testWidgets('Renders copy button when enableCopy is true',
        (WidgetTester tester) async {
      await tester.pumpWidget(
        _testApp(
          const HorizontalCard(
            cardNumber: '4532 8812 9043 7721',
            cardHolder: 'Alexander Wright',
            expiryDate: '09/29',
            cvv: '842',
            enableCopy: true,
          ),
        ),
      );

      expect(find.byIcon(const IconData(0xf66c, fontFamily: 'MaterialIcons')),
          findsOneWidget);
    });

    testWidgets(
        'Tapping copy button copies clean card number and displays checkmark',
        (WidgetTester tester) async {
      String? copiedValue;

      await tester.pumpWidget(
        _testApp(
          HorizontalCard(
            cardNumber: '4532 8812 9043 7721',
            cardHolder: 'Alexander Wright',
            expiryDate: '09/29',
            cvv: '842',
            enableCopy: true,
            cleanCopiedNumber: true,
            onCardNumberCopied: (val) => copiedValue = val,
          ),
        ),
      );

      expect(find.byIcon(const IconData(0xf66c, fontFamily: 'MaterialIcons')),
          findsOneWidget);
      expect(find.byIcon(const IconData(0xf636, fontFamily: 'MaterialIcons')),
          findsNothing);

      await tester.tap(
          find.byIcon(const IconData(0xf66c, fontFamily: 'MaterialIcons')));
      await tester.pump();

      // Check callback received cleaned card number without spaces
      expect(copiedValue, equals('4532881290437721'));

      // Check visual transition to checkmark
      await tester.pump(const Duration(milliseconds: 300));
      expect(find.byIcon(const IconData(0xf636, fontFamily: 'MaterialIcons')),
          findsOneWidget);

      // After 1800ms reset timer expires, returns to copy icon
      await tester.pump(const Duration(milliseconds: 2000));
      expect(find.byIcon(const IconData(0xf66c, fontFamily: 'MaterialIcons')),
          findsOneWidget);
    });

    testWidgets(
        'Tapping copy button preserves formatted spaces when cleanCopiedNumber is false',
        (WidgetTester tester) async {
      String? copiedValue;

      await tester.pumpWidget(
        _testApp(
          HorizontalCard(
            cardNumber: '4532 8812 9043 7721',
            cardHolder: 'Alexander Wright',
            expiryDate: '09/29',
            cvv: '842',
            enableCopy: true,
            cleanCopiedNumber: false,
            onCardNumberCopied: (val) => copiedValue = val,
          ),
        ),
      );

      await tester.tap(
          find.byIcon(const IconData(0xf66c, fontFamily: 'MaterialIcons')));
      await tester.pump();

      expect(copiedValue, equals('4532 8812 9043 7721'));
    });
  });
}
