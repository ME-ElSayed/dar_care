import 'package:design_system/design_system.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  group('LightTheme and DarkTheme', () {
    test('register their Figma palette and Readex Pro text theme', () {
      final light = LightTheme.theme;
      final dark = DarkTheme.theme;

      expect(light.colorScheme.primary, CustomColors.light.brand);
      expect(light.scaffoldBackgroundColor, CustomColors.light.canvas);
      expect(
        light.textTheme.bodyMedium?.fontFamily,
        DarCareTypography.fontFamily,
      );
      expect(light.extension<CustomColors>()?.paper, CustomColors.light.paper);
      expect(dark.colorScheme.primary, CustomColors.dark.brand);
      expect(dark.scaffoldBackgroundColor, CustomColors.dark.canvas);
      expect(
        dark.textTheme.bodyMedium?.fontFamily,
        DarCareTypography.fontFamily,
      );
      expect(dark.extension<CustomColors>()?.paper, CustomColors.dark.paper);
    });
  });

  testWidgets('button has an accessible label and 54px minimum height', (
    WidgetTester tester,
  ) async {
    await _pumpResponsiveApp(
      tester,
      theme: LightTheme.theme,
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: DarCareButton(
            label: 'إنشاء الحساب',
            semanticLabel: 'إنشاء حساب جديد',
            onPressed: () {},
          ),
        ),
      ),
    );

    expect(
      tester.getSize(find.byType(FilledButton)).height,
      greaterThanOrEqualTo(54),
    );
    expect(find.bySemanticsLabel('إنشاء حساب جديد'), findsOneWidget);
  });

  testWidgets('button and form field keep 48px targets on a compact phone', (
    WidgetTester tester,
  ) async {
    await _pumpResponsiveApp(
      tester,
      viewportSize: const Size(320, 568),
      theme: LightTheme.theme,
      home: Scaffold(
        body: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              DarCareButton(label: 'متابعة', onPressed: () {}),
              const SizedBox(height: 8),
              const DarCareTextFormField(label: 'البريد الإلكتروني'),
            ],
          ),
        ),
      ),
    );

    expect(
      tester.getSize(find.byType(FilledButton)).height,
      greaterThanOrEqualTo(48),
    );
    expect(
      tester.getSize(find.byType(TextFormField)).height,
      greaterThanOrEqualTo(48),
    );
    expect(tester.takeException(), isNull);
  });

  testWidgets('form field exposes an announced error and scales in RTL', (
    WidgetTester tester,
  ) async {
    await _pumpResponsiveApp(
      tester,
      theme: LightTheme.theme,
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(1.3)),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: child!,
          ),
        );
      },
      home: const Scaffold(
        body: Padding(
          padding: EdgeInsets.all(20),
          child: DarCareTextFormField(
            label: 'كلمة المرور',
            errorText: 'كلمة المرور ناقصها شرطين',
            obscureText: true,
          ),
        ),
      ),
    );

    expect(find.byType(TextFormField), findsOneWidget);
    expect(find.bySemanticsLabel('كلمة المرور ناقصها شرطين'), findsOneWidget);
    expect(tester.takeException(), isNull);
    expect(
      tester.getSize(find.byType(TextFormField)).height,
      greaterThanOrEqualTo(48),
    );
  });

  testWidgets('status panel announces its copy and scales in RTL', (
    WidgetTester tester,
  ) async {
    await _pumpResponsiveApp(
      tester,
      theme: DarkTheme.theme,
      builder: (BuildContext context, Widget? child) {
        return MediaQuery(
          data: MediaQuery.of(context)
              .copyWith(textScaler: const TextScaler.linear(1.3)),
          child: Directionality(
            textDirection: TextDirection.rtl,
            child: child!,
          ),
        );
      },
      home: const Scaffold(
        body: DarCareStatusPanel(
          illustration: SizedBox.expand(),
          title: 'النتائج محمّلتش',
          description: 'راجع الاتصال وجرب تاني.',
          variant: DarCareStatusVariant.warning,
        ),
      ),
    );

    expect(find.text('النتائج محمّلتش'), findsOneWidget);
    expect(find.text('راجع الاتصال وجرب تاني.'), findsOneWidget);
    expect(tester.takeException(), isNull);
  });

  testWidgets('loading card exposes one localized live-region label', (
    WidgetTester tester,
  ) async {
    await _pumpResponsiveApp(
      tester,
      theme: LightTheme.theme,
      home: const Scaffold(
        body: Padding(
          padding: EdgeInsets.all(20),
          child: DarCareLoadingCard(semanticLabel: 'تحميل طلبات الرعاية'),
        ),
      ),
    );

    expect(find.bySemanticsLabel('تحميل طلبات الرعاية'), findsOneWidget);
    expect(
      find.byWidgetPredicate(
        (Widget widget) =>
            widget is DecoratedBox &&
            widget.decoration is BoxDecoration &&
            (widget.decoration as BoxDecoration).borderRadius ==
                BorderRadius.circular(7),
      ),
      findsNWidgets(3),
    );
    expect(tester.takeException(), isNull);
  });
}

Future<void> _pumpResponsiveApp(
  WidgetTester tester, {
  Size viewportSize = const Size(390, 844),
  required ThemeData theme,
  required Widget home,
  TransitionBuilder? builder,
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
      builder: (BuildContext context, Widget? child) {
        return MaterialApp(theme: theme, builder: builder, home: home);
      },
    ),
  );
  await tester.pumpAndSettle();
}
