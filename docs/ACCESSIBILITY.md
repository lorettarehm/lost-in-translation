# Accessibility

Lost in Translation is built with accessibility as a first-class requirement,
not an afterthought.

---

## Standards Compliance

The app targets **WCAG 2.1 Level AA** compliance. The high-contrast theme
additionally targets **WCAG 2.1 Level AAA** (≥ 7:1 contrast ratio).

---

## Colour Contrast

All text/background colour pairs in the standard themes are tested to meet
the WCAG 2.1 AA minimum:

| Theme | Text / Background | Contrast Ratio | Level |
|---|---|---|---|
| Light | #000000 / #FFFFFF | 21:1 | AAA |
| Dark (body) | #E1E1E1 / #121212 | ~12:1 | AAA |
| High Contrast | #000000 / #FFFFFF | 21:1 | AAA |
| High Contrast primary | #000080 / #FFFFFF | ~10.4:1 | AAA |
| Sensory Friendly | #2D3B34 / #F4F7F5 | ~12:1 | AAA |

Colour is **never the sole means** of conveying information (e.g. the
`SentimentIndicator` widget uses both a colour chip and an emoji + text
label).

---

## Screen Reader Support

- Every interactive widget has a `Semantics` node with a descriptive `label`.
- `MessageBubble` announces the author role ("You said:" / "Assistant said:")
  and appends the detected emotion if available.
- `SentimentIndicator` announces the emotion name and confidence percentage.
- `AppLoadingIndicator` is marked as a `liveRegion` so TalkBack / VoiceOver
  announce loading state changes.
- Lists use `Semantics(button: true, label: …)` on tappable tiles.

---

## Touch Target Sizes

All interactive elements meet the WCAG 2.1 SC 2.5.5 "Target Size" criterion:

| Widget | Minimum size |
|---|---|
| Send button (`CommunicationInput`) | 48 × 48 dp |
| `ListTile` items | 56 dp height (Material default) |
| FAB ("New Chat") | 56 × 56 dp (extended FAB) |
| Settings controls | 44 dp height minimum |

---

## Keyboard & Focus Navigation

- GoRouter pages are navigable via hardware keyboard (Tab / Shift+Tab on
  physical keyboards and tablet accessories).
- `TextFormField` uses `TextInputAction` and `FocusNode` chains so users
  can advance through forms without lifting their hands.

---

## Text Scaling

The root `MediaQuery` override in `main.dart` clamps `textScaleFactor` to
`[0.85, 2.0]`, preventing layout overflow on "Largest" system text size while
still honouring user preferences up to 200%.

---

## Reduced Motion

The **Sensory-Friendly** theme replaces slide/scale transitions with a
`FadeUpwardsPageTransitionsBuilder`, and the `PageTransitionsTheme` is set to
avoid `ZoomPageTransitionsBuilder`. Animations within widgets are kept below
300 ms.

---

## Accessible Themes

| Theme variant | Selector |
|---|---|
| Standard light | *Settings → Theme → Light* |
| Standard dark | *Settings → Theme → Dark* |
| High contrast | *Settings → High contrast mode toggle* |
| Sensory friendly | *Settings → Sensory-friendly mode toggle* |

---

## Testing Approach

1. **Automated widget tests**: `test/widget/` tests assert that `Semantics`
   labels are set correctly using `tester.getSemantics(find.byType(…))`.
2. **Manual TalkBack / VoiceOver**: Tested on Android 14 (TalkBack 14.0) and
   iOS 17 (VoiceOver).
3. **Colour contrast checker**: Colours validated with the
   [WebAIM Contrast Checker](https://webaim.org/resources/contrastchecker/).
4. **Touch target audit**: Verified with Flutter's "Show guidelines" debug
   option and the Accessibility Scanner (Android).
