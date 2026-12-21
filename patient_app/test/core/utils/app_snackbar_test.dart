import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:patient_app/core/utils/app_snackbar.dart';

void main() {
  tearDown(AppSnackBar.dismiss);

  group('AppSnackBar', () {
    testWidgets(
      'renders success snackbar with liveRegion and 48px close target',
      (WidgetTester tester) async {
        await _pumpHost(
          tester,
          theme: LightTheme.theme,
          onBuildAction: (BuildContext context) {
            AppSnackBar.showSuccess(context, 'Booking confirmed.');
          },
        );

        await tester.tap(find.text('Trigger'));
        await tester.pump();
        await tester.pump(const Duration(milliseconds: 250));

        expect(find.text('Booking confirmed.'), findsOneWidget);
        final semantics = tester.getSemantics(find.text('Booking confirmed.'));
        expect(
          semantics.getSemanticsData().flagsCollection.isLiveRegion,
          isTrue,
        );
        final closeButton = tester.getSize(find.byType(IconButton));
        expect(closeButton.width, greaterThanOrEqualTo(48));
        expect(closeButton.height, greaterThanOrEqualTo(48));

        await tester.tap(find.byType(IconButton));
        await tester.pumpAndSettle();
        expect(find.text('Booking confirmed.'), findsNothing);
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'supports Dark theme, Arabic RTL, 130% text scale, and reduced motion',
      (WidgetTester tester) async {
        await _pumpHost(
          tester,
          theme: DarkTheme.theme,
          textDirection: TextDirection.rtl,
          textScale: 1.3,
          disableAnimations: true,
          onBuildAction: (BuildContext context) {
            AppSnackBar.showError(
              context,
              'تعذر الاتصال بالخادم. تحقق من اتصال الإنترنت وحاول مرة أخرى.',
            );
          },
        );

        await tester.tap(find.text('Trigger'));
        await tester.pump();

        final textFinder = find.text(
          'تعذر الاتصال بالخادم. تحقق من اتصال الإنترنت وحاول مرة أخرى.',
        );
        expect(textFinder, findsOneWidget);
        expect(
          Directionality.of(tester.element(textFinder)),
          TextDirection.rtl,
        );
        expect(tester.getTopLeft(find.byType(SafeArea).last).dy, 0);
        expect(tester.takeException(), isNull);

        await tester.pump(const Duration(seconds: 4));
        await tester.pumpAndSettle();
        expect(textFinder, findsNothing);
      },
    );

    testWidgets('ignores whitespace-only messages and replaces active banner', (
      WidgetTester tester,
    ) async {
      var step = 0;
      await _pumpHost(
        tester,
        theme: LightTheme.theme,
        onBuildAction: (BuildContext context) {
          if (step == 0) {
            AppSnackBar.showInfo(context, '   ');
          } else if (step == 1) {
            AppSnackBar.showInfo(context, 'First info');
          } else {
            AppSnackBar.showInfo(context, 'Second info');
          }
        },
      );

      await tester.tap(find.text('Trigger'));
      await tester.pump();
      expect(find.text('First info'), findsNothing);

      step = 1;
      await tester.tap(find.text('Trigger'));
      await tester.pump();
      expect(find.text('First info'), findsOneWidget);

      step = 2;
      await tester.tap(find.text('Trigger'));
      await tester.pump();
      expect(find.text('First info'), findsNothing);
      expect(find.text('Second info'), findsOneWidget);

      await tester.pump(const Duration(seconds: 3));
      await tester.pumpAndSettle();
      expect(find.text('Second info'), findsNothing);
    });
  });
}

Future<void> _pumpHost(
  WidgetTester tester, {
  required ThemeData theme,
  required void Function(BuildContext context) onBuildAction,
  TextDirection textDirection = TextDirection.ltr,
  double textScale = 1.0,
  bool disableAnimations = false,
}) async {
  await tester.pumpWidget(
    MaterialApp(
      theme: theme,
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(
            textScaler: TextScaler.linear(textScale),
            disableAnimations: disableAnimations,
            padding: const EdgeInsets.only(top: 24),
          ),
          child: Directionality(textDirection: textDirection, child: child!),
        );
      },
      home: Scaffold(
        body: Builder(
          builder: (BuildContext context) {
            return Center(
              child: ElevatedButton(
                onPressed: () => onBuildAction(context),
                child: const Text('Trigger'),
              ),
            );
          },
        ),
      ),
    ),
  );
}
