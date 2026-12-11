import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mobile_app_project/core/assets/assets.dart';
import 'package:mobile_app_project/core/theme/theme.dart';
import 'package:mobile_app_project/core/widgets/widgets.dart';

void main() {
  testWidgets('All 7 official Tsl7tk SVG logo assets load and parse cleanly', (
    WidgetTester tester,
  ) async {
    final Map<String, Set<Color>> expectedColors = <String, Set<Color>>{
      Tsl7tkAssets.logoLockup: <Color>{
        Tsl7tkColors.navy,
        Tsl7tkColors.darkRed,
        Tsl7tkColors.charcoal,
      },
      Tsl7tkAssets.logoLockupWhite: <Color>{Tsl7tkColors.white},
      Tsl7tkAssets.logoLockupMono: <Color>{Tsl7tkColors.navy},
      Tsl7tkAssets.logoLockupArabic: <Color>{
        Tsl7tkColors.navy,
        Tsl7tkColors.darkRed,
        Tsl7tkColors.charcoal,
      },
      Tsl7tkAssets.logoMark: <Color>{
        Tsl7tkColors.navy,
        Tsl7tkColors.darkRed,
      },
      Tsl7tkAssets.logoMarkWhite: <Color>{Tsl7tkColors.white},
      Tsl7tkAssets.logoMarkMono: <Color>{Tsl7tkColors.navy},
    };

    for (final MapEntry<String, Set<Color>> entry in expectedColors.entries) {
      final String svg = await rootBundle.loadString(entry.key);
      final Tsl7tkSvgVector vector = parseTsl7tkSvg(svg);

      expect(vector.viewBox.width, greaterThan(0), reason: entry.key);
      expect(vector.viewBox.height, greaterThan(0), reason: entry.key);
      expect(vector.layers, isNotEmpty, reason: entry.key);

      final Set<Color> actualColors = vector.layers
          .map((Tsl7tkSvgPathLayer layer) => layer.color)
          .toSet();
      expect(actualColors, equals(entry.value), reason: entry.key);

      for (final Tsl7tkSvgPathLayer layer in vector.layers) {
        final Rect bounds = layer.path.getBounds();
        expect(bounds.isEmpty, isFalse, reason: entry.key);
      }
    }
  });

  testWidgets('Tsl7tkLogo renders all variants with preserved aspect ratio', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: tsl7tkTheme(),
        home: Scaffold(
          body: SingleChildScrollView(
            child: Column(
              children: <Widget>[
                const Tsl7tkLogo.lockup(width: 220),
                Container(
                  color: Tsl7tkColors.navy,
                  child: const Tsl7tkLogo.lockupWhite(width: 220),
                ),
                const Tsl7tkLogo.lockupMono(width: 220),
                const Tsl7tkLogo.lockupArabic(width: 220),
                const Tsl7tkLogo.mark(width: 64),
                Container(
                  color: Tsl7tkColors.navy,
                  child: const Tsl7tkLogo.markWhite(width: 64),
                ),
                const Tsl7tkLogo.markMono(width: 48),
              ],
            ),
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();

    expect(
      find.byType(Tsl7tkLogo),
      findsNWidgets(Tsl7tkLogoVariant.values.length),
    );
    expect(
      find.bySemanticsLabel('Tsl7tk logo'),
      findsNWidgets(Tsl7tkLogoVariant.values.length),
    );

    final Size lockupSize = tester.getSize(find.byType(Tsl7tkLogo).first);
    expect(lockupSize.width, closeTo(220.0, 0.1));
    expect(lockupSize.height, closeTo(220.0 * 217.0 / 330.0, 0.5));

    final Size markSize = tester.getSize(find.byType(Tsl7tkLogo).last);
    expect(markSize.width, closeTo(48.0, 0.1));
    expect(markSize.height, closeTo(48.0, 0.1));
  });
}
