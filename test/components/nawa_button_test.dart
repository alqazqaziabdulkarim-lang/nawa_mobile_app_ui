import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:nawa_mobile_app_ui/nawa_mobile_app_ui.dart';

void main() {
  Widget wrapWithApp(Widget child) {
    return MaterialApp(
      theme: NawaTheme.light(),
      home: Scaffold(body: child),
    );
  }

  group('NawaButton isExpanded', () {
    testWidgets('takes full available width inside Column', (tester) async {
      await tester.pumpWidget(
        wrapWithApp(
          SizedBox(
            width: 300,
            child: Column(
              children: [
                NawaButton.primary(
                  label: 'Save',
                  isExpanded: true,
                  onPressed: () {},
                ),
              ],
            ),
          ),
        ),
      );

      final buttonSize = tester.getSize(find.byType(NawaButton));
      expect(buttonSize.width, 300);
    });

    testWidgets('renders safely inside Row without Expanded', (tester) async {
      await tester.pumpWidget(
        wrapWithApp(
          Row(
            children: [
              NawaButton.primary(
                label: 'Action',
                isExpanded: true,
                onPressed: () {},
              ),
            ],
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      expect(find.text('Action'), findsOneWidget);
    });

    testWidgets('fills allocated space evenly inside Row with Expanded', (tester) async {
      await tester.pumpWidget(
        wrapWithApp(
          SizedBox(
            width: 300,
            child: Row(
              children: [
                Expanded(
                  child: NawaButton.outline(
                    label: 'Cancel',
                    isExpanded: true,
                    onPressed: () {},
                  ),
                ),
                const NawaGap.sm(),
                Expanded(
                  child: NawaButton.primary(
                    label: 'Confirm',
                    isExpanded: true,
                    onPressed: () {},
                  ),
                ),
              ],
            ),
          ),
        ),
      );

      final cancelWidth = tester.getSize(find.widgetWithText(NawaButton, 'Cancel')).width;
      final confirmWidth = tester.getSize(find.widgetWithText(NawaButton, 'Confirm')).width;

      expect(cancelWidth, closeTo(146, 0.1));
      expect(confirmWidth, closeTo(146, 0.1));
    });
  });
}
