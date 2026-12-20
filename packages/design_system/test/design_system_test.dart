import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart' show SemanticsAction;
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:skeletonizer/skeletonizer.dart';

void main() {
  group('Dar Care tokens and themes', () {
    test('expose Figma semantic colors, typography, spacing, and radii', () {
      final light = LightTheme.theme;
      final dark = DarkTheme.theme;

      expect(CustomColors.light.brand, const Color(0xFF135384));
      expect(CustomColors.light.paper, const Color(0xFFFFFFFF));
      expect(CustomColors.light.canvas, const Color(0xFFEAF3FA));
      expect(CustomColors.light.ink, const Color(0xFF142F4B));
      expect(CustomColors.light.muted, const Color(0xFF3E5C76));
      expect(CustomColors.light.inputBorder, const Color(0xFF65819C));
      expect(CustomColors.light.danger, const Color(0xFF8F2F35));
      expect(CustomColors.light.warningInk, const Color(0xFF704719));
      expect(CustomColors.light.blue, const Color(0xFFD6E9F8));
      expect(CustomColors.light.line, const Color(0xFFD3E4F1));

      expect(CustomColors.dark.brand, const Color(0xFF8CC8F2));
      expect(CustomColors.dark.paper, const Color(0xFF19334F));
      expect(CustomColors.dark.canvas, const Color(0xFF0F2136));
      expect(CustomColors.dark.ink, const Color(0xFFEEF6FC));
      expect(CustomColors.dark.muted, const Color(0xFFADC6DB));
      expect(CustomColors.dark.inputBorder, const Color(0xFF7696B6));
      expect(CustomColors.dark.danger, const Color(0xFFFFB4B4));
      expect(CustomColors.dark.warningInk, const Color(0xFFF6D09A));
      expect(CustomColors.dark.blue, const Color(0xFF1F4469));
      expect(CustomColors.dark.line, const Color(0xFF2F4E6D));

      expect(light.scaffoldBackgroundColor, CustomColors.light.canvas);
      expect(dark.scaffoldBackgroundColor, CustomColors.dark.canvas);
      expect(light.colorScheme.outline, CustomColors.light.line);
      expect(dark.colorScheme.outline, CustomColors.dark.line);
      expect(light.extension<CustomColors>()?.paper, CustomColors.light.paper);
      expect(dark.extension<CustomColors>()?.paper, CustomColors.dark.paper);
      expect(
        light.inputDecorationTheme.hintStyle?.color,
        CustomColors.light.muted,
      );
      expect(
        dark.inputDecorationTheme.hintStyle?.color,
        CustomColors.dark.muted,
      );

      expect(light.textTheme.displayLarge?.fontSize, 28);
      expect(light.textTheme.displayLarge?.height, 40 / 28);
      expect(light.textTheme.bodyLarge?.fontSize, 16);
      expect(light.textTheme.bodyLarge?.height, 1.5);
      expect(light.textTheme.bodyMedium?.fontSize, 16);
      expect(light.textTheme.bodyMedium?.height, 1.5);
      expect(
        light.textTheme.bodyMedium?.fontFamily,
        DarCareTypography.fontFamily,
      );
      expect(light.textTheme.labelMedium?.fontSize, 13);
      expect(light.textTheme.labelMedium?.height, 20 / 13);

      final emptyTitle = DarCareTypography.statusTitle(
        color: CustomColors.light.ink,
        warning: false,
      );
      final warningTitle = DarCareTypography.statusTitle(
        color: CustomColors.light.warningInk,
        warning: true,
      );
      expect(emptyTitle.fontSize, 23);
      expect(emptyTitle.height, 29 / 23);
      expect(warningTitle.fontSize, 27);
      expect(warningTitle.height, 29 / 27);

      expect(DarCareSpacing.xxs, 4);
      expect(DarCareSpacing.xs, 6);
      expect(DarCareSpacing.sm, 8);
      expect(DarCareSpacing.md, 12);
      expect(DarCareSpacing.lg, 16);
      expect(DarCareSpacing.xl, 20);
      expect(DarCareSpacing.xxl, 24);
      expect(DarCareSpacing.xxxl, 32);

      expect(DarCareRadii.field, 18);
      expect(DarCareRadii.button, 18);
      expect(DarCareRadii.panel, 20);
      expect(DarCareRadii.statusPanel, 23);
      expect(DarCareRadii.loadingCard, 24);
      expect(DarCareRadii.iconDiscTop, 22);
      expect(DarCareRadii.iconDiscBottom, 12);
    });
  });

  group('DarCareButton', () {
    testWidgets('primary regular button is 54px, labeled, and animates 250ms', (
      WidgetTester tester,
    ) async {
      var activationCount = 0;
      await _pumpResponsiveApp(
        tester,
        theme: LightTheme.theme,
        child: DarCareButton(
          label: 'Continue',
          semanticLabel: 'Continue registration',
          onPressed: () => activationCount++,
        ),
      );

      final button = tester.widget<FilledButton>(find.byType(FilledButton));
      final style = button.style!;
      expect(tester.getSize(find.byType(FilledButton)).height, 54);
      expect(style.animationDuration, const Duration(milliseconds: 250));
      final semantics = tester.getSemantics(
        find.bySemanticsLabel('Continue registration'),
      );
      expect(
        semantics.getSemanticsData().hasAction(SemanticsAction.tap),
        isTrue,
      );
      await tester.tap(find.byType(FilledButton));
      expect(activationCount, 1);
    });

    testWidgets('primary compact button uses 48px height', (
      WidgetTester tester,
    ) async {
      await _pumpResponsiveApp(
        tester,
        theme: LightTheme.theme,
        child: DarCareButton(
          label: 'Save',
          onPressed: () {},
          size: DarCareButtonSize.compact,
        ),
      );

      expect(tester.getSize(find.byType(FilledButton)).height, 48);
    });

    testWidgets('secondary regular button uses dark/light outline tokens', (
      WidgetTester tester,
    ) async {
      var activationCount = 0;
      await _pumpResponsiveApp(
        tester,
        theme: DarkTheme.theme,
        child: DarCareButton(
          label: 'Cancel',
          variant: DarCareButtonVariant.secondary,
          onPressed: () => activationCount++,
        ),
      );

      final button = tester.widget<OutlinedButton>(find.byType(OutlinedButton));
      final style = button.style!;
      expect(tester.getSize(find.byType(OutlinedButton)).height, 54);
      expect(
        style.backgroundColor?.resolve(<WidgetState>{}),
        CustomColors.dark.paper,
      );
      expect(
        style.foregroundColor?.resolve(<WidgetState>{}),
        CustomColors.dark.brand,
      );
      expect(
        style.side?.resolve(<WidgetState>{})?.color,
        CustomColors.dark.line,
      );
      await tester.tap(find.byType(OutlinedButton));
      expect(activationCount, 1);
    });

    testWidgets('secondary compact disabled button matches 48px outline', (
      WidgetTester tester,
    ) async {
      await _pumpResponsiveApp(
        tester,
        theme: LightTheme.theme,
        child: const DarCareButton(
          label: 'Back to home',
          onPressed: null,
          variant: DarCareButtonVariant.secondary,
          size: DarCareButtonSize.compact,
        ),
      );

      final button = tester.widget<OutlinedButton>(find.byType(OutlinedButton));
      final style = button.style!;
      expect(tester.getSize(find.byType(OutlinedButton)).height, 48);
      expect(
        style.backgroundColor?.resolve(<WidgetState>{}),
        CustomColors.light.paper,
      );
      expect(
        style.side?.resolve(<WidgetState>{})?.color,
        CustomColors.light.line,
      );
      expect(
        style.foregroundColor?.resolve(<WidgetState>{WidgetState.disabled}),
        CustomColors.light.muted,
      );
    });

    testWidgets('disabled primary button uses Figma blue and muted ink', (
      WidgetTester tester,
    ) async {
      await _pumpResponsiveApp(
        tester,
        theme: LightTheme.theme,
        child: const DarCareButton(label: 'Continue', onPressed: null),
      );

      final button = tester.widget<FilledButton>(find.byType(FilledButton));
      final style = button.style!;
      expect(
        style.backgroundColor?.resolve(<WidgetState>{WidgetState.disabled}),
        CustomColors.light.blue,
      );
      expect(
        style.foregroundColor?.resolve(<WidgetState>{WidgetState.disabled}),
        CustomColors.light.muted,
      );
    });

    testWidgets('transitions turn off when reduced motion is requested', (
      WidgetTester tester,
    ) async {
      await _pumpResponsiveApp(
        tester,
        theme: LightTheme.theme,
        disableAnimations: true,
        child: const Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            DarCareButton(label: 'Continue', onPressed: null),
            DarCareButton(
              label: 'Back',
              onPressed: null,
              variant: DarCareButtonVariant.secondary,
            ),
          ],
        ),
      );

      final filledStyle = tester
          .widget<FilledButton>(find.byType(FilledButton))
          .style!;
      final outlinedStyle = tester
          .widget<OutlinedButton>(find.byType(OutlinedButton))
          .style!;
      expect(filledStyle.animationDuration, Duration.zero);
      expect(outlinedStyle.animationDuration, Duration.zero);
    });
  });

  group('DarCareTextFormField', () {
    testWidgets(
      'preserves 54px height, 6px label gap, 18px radius, and keyboard/autofill',
      (WidgetTester tester) async {
        await _pumpResponsiveApp(
          tester,
          theme: LightTheme.theme,
          child: DarCareTextFormField(
            label: 'Email',
            hintText: 'name@example.com',
            keyboardType: TextInputType.emailAddress,
            textInputAction: TextInputAction.next,
            textCapitalization: TextCapitalization.words,
            autofillHints: const <String>[AutofillHints.email],
            suffixIcon: IconButton(
              onPressed: () {},
              icon: const Icon(Icons.visibility_outlined),
              tooltip: 'Show value',
            ),
          ),
        );

        final labelBottom = tester.getBottomLeft(find.text('Email')).dy;
        final fieldTop = tester.getTopLeft(find.byType(TextFormField)).dy;
        expect(fieldTop - labelBottom, 6);
        expect(tester.getSize(find.byType(TextFormField)).height, 54);

        final textField = tester.widget<TextField>(find.byType(TextField));
        final border =
            textField.decoration!.enabledBorder! as OutlineInputBorder;
        expect(border.borderRadius, BorderRadius.circular(18));
        expect(
          textField.decoration!.suffixIconConstraints,
          const BoxConstraints(minWidth: 48, minHeight: 48),
        );
        expect(textField.keyboardType, TextInputType.emailAddress);
        expect(textField.textInputAction, TextInputAction.next);
        expect(textField.textCapitalization, TextCapitalization.words);
        expect(textField.autofillHints, const <String>[AutofillHints.email]);
      },
    );

    testWidgets('announces forced and validator errors in RTL at 130%', (
      WidgetTester tester,
    ) async {
      final formKey = GlobalKey<FormState>();
      await _pumpResponsiveApp(
        tester,
        theme: LightTheme.theme,
        textDirection: TextDirection.rtl,
        textScale: 1.3,
        child: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              const DarCareTextFormField(
                label: 'كلمة المرور',
                errorText: 'كلمة المرور غير مكتملة',
                obscureText: true,
              ),
              DarCareTextFormField(
                label: 'رقم الهاتف',
                validator: (String? value) =>
                    (value == null || value.isEmpty) ? 'أدخل رقم الهاتف' : null,
              ),
            ],
          ),
        ),
      );

      expect(formKey.currentState!.validate(), isFalse);
      await tester.pumpAndSettle();

      final forcedError = tester.getSemantics(
        find.bySemanticsLabel('كلمة المرور غير مكتملة'),
      );
      expect(
        forcedError.getSemanticsData().flagsCollection.isLiveRegion,
        isTrue,
      );

      final validatorError = tester.getSemantics(
        find.bySemanticsLabel('أدخل رقم الهاتف'),
      );
      expect(
        validatorError.getSemanticsData().flagsCollection.isLiveRegion,
        isTrue,
      );
      expect(tester.takeException(), isNull);
    });
  });

  group('DarCareHintCard and DarCareListRow', () {
    testWidgets('hint card uses Figma blue panel in dark and RTL 130%', (
      WidgetTester tester,
    ) async {
      await _pumpResponsiveApp(
        tester,
        theme: DarkTheme.theme,
        textDirection: TextDirection.rtl,
        textScale: 1.3,
        child: const DarCareHintCard(
          title: 'Saved filters',
          description: 'Your selections are still available.',
          icon: Icon(Icons.info_outline),
        ),
      );

      final box = tester.widget<DecoratedBox>(
        find.descendant(
          of: find.byType(DarCareHintCard),
          matching: find.byType(DecoratedBox),
        ),
      );
      final decoration = box.decoration as BoxDecoration;
      expect(decoration.color, CustomColors.dark.blue);
      expect(decoration.borderRadius, BorderRadius.circular(20));
      expect(find.text('Saved filters'), findsOneWidget);
      expect(find.text('Your selections are still available.'), findsOneWidget);
      expect(tester.getSize(find.byType(DarCareHintCard)).width, 390);
      expect(tester.takeException(), isNull);
    });

    testWidgets(
      'list row has 72px height, asymmetric icon disc, and 1 target',
      (WidgetTester tester) async {
        var activationCount = 0;
        await _pumpResponsiveApp(
          tester,
          theme: LightTheme.theme,
          textDirection: TextDirection.rtl,
          child: Align(
            alignment: Alignment.topCenter,
            child: DarCareListRow(
              title: 'Prescriptions',
              subtitle: 'Offers and delivery',
              icon: const Icon(Icons.medication_outlined),
              chevron: const Icon(Icons.chevron_left),
              onTap: () => activationCount++,
              semanticLabel: 'Prescriptions, offers and delivery',
            ),
          ),
        );

        expect(tester.getSize(find.byType(DarCareListRow)).height, 72);
        final disc = tester.widget<DecoratedBox>(
          find.descendant(
            of: find.byType(DarCareListRow),
            matching: find.byType(DecoratedBox),
          ),
        );
        final decoration = disc.decoration as BoxDecoration;
        expect(decoration.color, CustomColors.light.blue);
        expect(
          decoration.borderRadius,
          const BorderRadius.vertical(
            top: Radius.circular(22),
            bottom: Radius.circular(12),
          ),
        );
        expect(
          find.bySemanticsLabel('Prescriptions, offers and delivery'),
          findsOneWidget,
        );
        expect(find.bySemanticsLabel('Prescriptions'), findsNothing);
        await tester.tap(find.byType(DarCareListRow));
        expect(activationCount, 1);
      },
    );

    testWidgets('list row reflows vertically above 200% text scale', (
      WidgetTester tester,
    ) async {
      await _pumpResponsiveApp(
        tester,
        theme: DarkTheme.theme,
        textDirection: TextDirection.rtl,
        textScale: 2.1,
        child: Align(
          alignment: Alignment.topCenter,
          child: DarCareListRow(
            title: 'Prescriptions',
            subtitle: 'Offers and delivery',
            icon: const Icon(Icons.medication_outlined),
            chevron: const Icon(Icons.chevron_left),
            onTap: () {},
          ),
        ),
      );

      expect(
        tester.getSize(find.byType(DarCareListRow)).height,
        greaterThan(72),
      );
      expect(
        find.bySemanticsLabel('Prescriptions, Offers and delivery'),
        findsOneWidget,
      );
      expect(tester.takeException(), isNull);
    });
  });

  group('DarCareLoadingCard and DarCareStatusPanel', () {
    testWidgets(
      'loading card renders Skeletonizer bones, 105px height, and shimmer',
      (WidgetTester tester) async {
        await _pumpResponsiveApp(
          tester,
          theme: DarkTheme.theme,
          settle: false,
          child: const DarCareLoadingCard(
            semanticLabel: 'Loading care requests',
          ),
        );
        await tester.pump(const Duration(milliseconds: 300));

        expect(tester.getSize(find.byType(DarCareLoadingCard)).height, 105);
        final semantics = tester.getSemantics(
          find.bySemanticsLabel('Loading care requests'),
        );
        expect(
          semantics.getSemanticsData().flagsCollection.isLiveRegion,
          isTrue,
        );
        expect(
          find.byWidgetPredicate((Widget widget) => widget is Bone),
          findsNWidgets(3),
        );
        final scope = tester.widget<SkeletonizerScope>(
          find.byType(SkeletonizerScope),
        );
        expect(scope.enabled, isTrue);
        expect(scope.isZone, isTrue);
        expect(scope.animationController, isNotNull);
        expect(
          scope.config.effect,
          ShimmerEffect(
            baseColor: CustomColors.dark.blue,
            highlightColor: CustomColors.dark.canvas,
            duration: const Duration(milliseconds: 1500),
          ),
        );
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets(
      'loading card switches to static SolidColorEffect on reduced motion',
      (WidgetTester tester) async {
        await _pumpResponsiveApp(
          tester,
          theme: LightTheme.theme,
          disableAnimations: true,
          child: const DarCareLoadingCard(
            semanticLabel: 'Loading care requests',
          ),
        );

        final scope = tester.widget<SkeletonizerScope>(
          find.byType(SkeletonizerScope),
        );
        expect(scope.animationController, isNull);
        expect(
          scope.config.effect,
          SolidColorEffect(color: CustomColors.light.blue),
        );
        expect(
          find.byWidgetPredicate((Widget widget) => widget is Bone),
          findsNWidgets(3),
        );
        expect(tester.takeException(), isNull);
      },
    );

    testWidgets('loading card stays static when animate is false', (
      WidgetTester tester,
    ) async {
      await _pumpResponsiveApp(
        tester,
        theme: LightTheme.theme,
        child: const DarCareLoadingCard(
          semanticLabel: 'Loading care requests',
          animate: false,
        ),
      );

      final scope = tester.widget<SkeletonizerScope>(
        find.byType(SkeletonizerScope),
      );
      expect(scope.animationController, isNull);
      expect(
        scope.config.effect,
        SolidColorEffect(color: CustomColors.light.blue),
      );
    });

    testWidgets(
      'empty and warning panels render expected ink and live region',
      (WidgetTester tester) async {
        await _pumpResponsiveApp(
          tester,
          theme: LightTheme.theme,
          textDirection: TextDirection.rtl,
          textScale: 1.3,
          child: const DarCareStatusPanel(
            illustration: SizedBox(width: 211.2, height: 176),
            title: 'No bookings yet',
            description: 'Your upcoming visits will appear here.',
            variant: DarCareStatusVariant.empty,
          ),
        );

        final emptyTitle = tester.widget<Text>(find.text('No bookings yet'));
        expect(emptyTitle.style?.color, CustomColors.light.ink);
        final emptySemantics = tester.getSemantics(
          find.byType(DarCareStatusPanel),
        );
        expect(
          emptySemantics.getSemanticsData().flagsCollection.isLiveRegion,
          isTrue,
        );
        expect(tester.takeException(), isNull);

        await _pumpResponsiveApp(
          tester,
          theme: DarkTheme.theme,
          textDirection: TextDirection.rtl,
          textScale: 1.3,
          child: const DarCareStatusPanel(
            illustration: SizedBox(width: 211.2, height: 176),
            title: 'Results did not load',
            description: 'Check the connection and try again.',
            variant: DarCareStatusVariant.warning,
          ),
        );

        final warningTitle = tester.widget<Text>(
          find.text('Results did not load'),
        );
        expect(warningTitle.style?.color, CustomColors.dark.warningInk);
        expect(
          find.text('Check the connection and try again.'),
          findsOneWidget,
        );
        expect(tester.takeException(), isNull);
      },
    );
  });

  group('Compact phone and SafeArea layout', () {
    testWidgets('renders all shared components on 320x568 phone at 130%', (
      WidgetTester tester,
    ) async {
      await _pumpResponsiveApp(
        tester,
        viewportSize: const Size(320, 568),
        theme: LightTheme.theme,
        textDirection: TextDirection.rtl,
        textScale: 1.3,
        settle: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              DarCareButton(label: 'Continue', onPressed: () {}),
              const SizedBox(height: 8),
              DarCareButton(
                label: 'Compact',
                onPressed: () {},
                variant: DarCareButtonVariant.secondary,
                size: DarCareButtonSize.compact,
              ),
              const SizedBox(height: 8),
              const DarCareTextFormField(label: 'Phone'),
              const SizedBox(height: 8),
              const DarCareHintCard(
                title: 'Tip',
                description: 'Fits on compact screens.',
                icon: Icon(Icons.info_outline),
              ),
              const SizedBox(height: 8),
              DarCareListRow(
                title: 'Account',
                subtitle: 'Profile and addresses',
                icon: const Icon(Icons.person_outline),
                chevron: const Icon(Icons.chevron_left),
                onTap: () {},
              ),
              const SizedBox(height: 8),
              const DarCareLoadingCard(semanticLabel: 'Loading'),
              const SizedBox(height: 8),
              const DarCareStatusPanel(
                illustration: SizedBox(width: 211.2, height: 176),
                title: 'Empty',
                description: 'Nothing to show right now.',
                variant: DarCareStatusVariant.empty,
              ),
            ],
          ),
        ),
      );

      expect(
        tester.getSize(find.byType(FilledButton)).height,
        greaterThanOrEqualTo(48),
      );
      expect(
        tester.getSize(find.byType(OutlinedButton)).height,
        greaterThanOrEqualTo(48),
      );
      expect(
        tester.getSize(find.byType(TextFormField)).height,
        greaterThanOrEqualTo(48),
      );
      expect(
        tester.getSize(find.byType(DarCareListRow)).height,
        greaterThanOrEqualTo(48),
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('SafeArea applies top and bottom device insets', (
      WidgetTester tester,
    ) async {
      await _pumpResponsiveApp(
        tester,
        theme: LightTheme.theme,
        child: const MediaQuery(
          data: MediaQueryData(
            size: Size(390, 844),
            padding: EdgeInsets.only(top: 24, bottom: 34),
          ),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: <Widget>[
                DarCareHintCard(
                  title: 'Hint',
                  description: 'Safe area top.',
                  icon: Icon(Icons.info_outline),
                ),
                DarCareButton(label: 'Bottom CTA', onPressed: null),
              ],
            ),
          ),
        ),
      );

      expect(tester.getTopLeft(find.byType(DarCareHintCard)).dy, 24);
      expect(tester.getBottomLeft(find.byType(DarCareButton)).dy, 844 - 34);
    });
  });
}

Future<void> _pumpResponsiveApp(
  WidgetTester tester, {
  required Widget child,
  required ThemeData theme,
  Size viewportSize = const Size(390, 844),
  TextDirection textDirection = TextDirection.ltr,
  double textScale = 1,
  bool disableAnimations = false,
  bool settle = true,
}) async {
  tester.view.devicePixelRatio = 1;
  tester.view.physicalSize = viewportSize;
  addTearDown(tester.view.resetPhysicalSize);
  addTearDown(tester.view.resetDevicePixelRatio);

  await tester.pumpWidget(
    ScreenUtilInit(
      designSize: const Size(390, 844),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (BuildContext context, Widget? screenUtilChild) {
        return MaterialApp(
          theme: theme,
          builder: (BuildContext context, Widget? appChild) {
            return MediaQuery(
              data: MediaQuery.of(context).copyWith(
                textScaler: TextScaler.linear(textScale),
                disableAnimations: disableAnimations,
              ),
              child: Directionality(
                textDirection: textDirection,
                child: appChild!,
              ),
            );
          },
          home: Scaffold(body: child),
        );
      },
    ),
  );
  if (settle) {
    await tester.pumpAndSettle();
  } else {
    await tester.pump();
  }
}
