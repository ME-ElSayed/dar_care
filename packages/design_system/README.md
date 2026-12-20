# Dar Care design system

This package owns the shared Patient and Caregiver themes, semantic color and
type tokens, spacing and radii, and reusable controls. Feature packages own
screen copy and provide the exact Figma illustrations and row icons as widgets.

## Tokens and themes

- `LightTheme.theme` and `DarkTheme.theme`: Material 3 `ThemeData` built via
  `createDarCareTheme`, registering `CustomColors` (`blue`, `line`, `brand`,
  `paper`, `canvas`, `ink`, `muted`, `inputBorder`, `danger`, `warningInk`,
  and illustration/skeleton tokens), `colorScheme.outline`, `filledButtonTheme`,
  `outlinedButtonTheme`, and `inputDecorationTheme`.
- `DarCareTypography`: `Readex Pro` text theme using `28/40` `displayLarge`,
  `16/24` body (`bodyLarge` / `bodyMedium`), `13/20` field label (`labelMedium`),
  and `statusTitle` (`23/29` empty, `27/29` warning).
- `DarCareSpacing`: `xxs` (4), `xs` (6), `sm` (8), `md` (12), `lg` (16), `xl`
  (20), `xxl` (24), and `xxxl` (32).
- `DarCareRadii`: `field` (18), `button` (18), `panel` (20), `statusPanel`
  (23), `loadingCard` (24), `iconDiscTop` (22), and `iconDiscBottom` (12).

## Components

- `DarCareButton`: primary filled (`brand`/`paper`, disabled `blue`/`muted`)
  and secondary outlined (`paper`/`brand`, `line` border) actions in regular
  (`54px`) and compact (`48px`) heights.
- `DarCareTextFormField`: labeled input with `54px` input height, `6px` label
  gap, `18px` radius, keyboard/autofill options, `48x48` suffix icon target,
  and live-region error announcements.
- `DarCareHintCard`: informational `blue`-surface hint card used in empty and
  retry states with caller-supplied icon.
- `DarCareListRow`: `72px` single-action accessible row with caller-supplied
  icon and directional chevron, asymmetric icon disc (`22`/`12` radius), and
  vertical reflow above `200%` text scaling.
- `DarCareLoadingCard`: `105px` loading placeholder built with `skeletonizer`
  (`ShimmerEffect` using `blue`/`canvas` tokens, falling back to static
  `SolidColorEffect` when `animate: false` or `MediaQuery.disableAnimations` is
  enabled) with `liveRegion` semantics.
- `DarCareStatusPanel`: empty and warning/connection-error state panel with
  caller-supplied illustration and `liveRegion` semantics.

## Layout and accessibility conventions

- Use `SafeArea` at screen boundaries. Shared components do not add fixed
  bottom inset padding.
- Respect `MediaQuery.disableAnimations`: interactive button transitions run at
  `250ms` by default and `Duration.zero` when reduced motion is enabled, and
  `DarCareLoadingCard` switches from `ShimmerEffect` to static `SolidColorEffect`.
- Maintain `>= 48x48` touch targets, RTL directionality via directional padding
  and `TextAlign.start`, and `130%+` text scaling.

Figma references: `Mature / Button` (1:1012), `Mature / Field` (1:992),
`Mature / List row` (1:17257), `Loading placeholder` (1:3009), empty and
connection-error states (1:3056 and 1:3124), and accessibility guidance
(1:16382) in
[darCare_prefinal](https://www.figma.com/design/cTHexRXHcYXmpQUJQJE9GC/darCare_prefinal).
