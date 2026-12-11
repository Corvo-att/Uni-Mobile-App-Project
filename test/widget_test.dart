import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mobile_app_project/app.dart';
import 'package:mobile_app_project/core/routing/app_routes.dart';
import 'package:mobile_app_project/core/theme/theme.dart';
import 'package:mobile_app_project/core/widgets/widgets.dart';

void main() {
  testWidgets('Page 31 Account / Profile renders header and all 8 menu items', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const Tsl7tkApp());

    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('Mohamed Ahmed'), findsOneWidget);
    expect(find.text('New Cairo, Egypt'), findsOneWidget);
    expect(find.text('Toyota Corolla (2022)'), findsOneWidget);

    expect(find.text('Rewards'), findsOneWidget);
    expect(find.text('1,450 points'), findsOneWidget);
    expect(find.text('Your orders'), findsOneWidget);
    expect(find.text('Tsl7tk Pay'), findsOneWidget);
    expect(find.text('Refer a friend'), findsOneWidget);
    expect(find.text('Vouchers'), findsOneWidget);
    expect(find.text('Tsl7tk Pro'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Your account is verified & protected'),
      200,
      scrollable: find.byType(Scrollable),
    );
    expect(find.text('Get Help & Support'), findsOneWidget);
    expect(find.text('About App & Network'), findsOneWidget);
    expect(
      find.text('Your account is verified & protected'),
      findsOneWidget,
    );
  });

  testWidgets('Page 32 Settings opens from Profile and displays log out dialog', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const Tsl7tkApp());

    await tester.tap(find.byTooltip('Settings'));
    await tester.pumpAndSettle();

    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('Account info'), findsOneWidget);
    expect(find.text('Saved addresses'), findsOneWidget);
    expect(find.text('Notifications'), findsOneWidget);
    expect(find.text('Enabled'), findsOneWidget);
    expect(find.text('Language'), findsOneWidget);
    expect(find.text('English'), findsOneWidget);
    expect(find.text('Country'), findsOneWidget);
    expect(find.text('Egypt'), findsOneWidget);
    expect(find.text('Log out'), findsOneWidget);

    await tester.tap(find.text('Log out'));
    await tester.pumpAndSettle();

    expect(find.text('Log out of your account?'), findsOneWidget);
    expect(find.text('Stay signed in'), findsOneWidget);
  });

  testWidgets('Page 33 Refer a Friend renders steps and referral code', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const Tsl7tkApp());

    await tester.tap(find.text('Refer a friend'));
    await tester.pumpAndSettle();

    expect(find.text('Spread the word, get EGP 60'), findsOneWidget);
    expect(find.text('Share your code'), findsOneWidget);
    expect(find.text('Treat your friends'), findsOneWidget);
    expect(find.text('Enjoy your reward'), findsOneWidget);
    expect(find.text('SHAHDHA-582190'), findsOneWidget);
  });

  testWidgets(
    'Pages 34-36 Vouchers switches Active, Used, Expired and adds promo code',
    (WidgetTester tester) async {
      await tester.pumpWidget(const Tsl7tkApp());

      await tester.tap(find.text('Vouchers'));
      await tester.pumpAndSettle();

      // Page 34: Active
      expect(find.text('2 available vouchers'), findsOneWidget);
      expect(find.text('EGP 100 off'), findsOneWidget);
      expect(find.text('Code: PARTS100'), findsOneWidget);
      expect(find.text('Code: OIL75'), findsOneWidget);

      // Page 35: Used
      await tester.tap(find.text('Used'));
      await tester.pumpAndSettle();
      expect(find.text('Your redeemed vouchers'), findsOneWidget);
      expect(find.text('Code: WELCOME100'), findsOneWidget);
      expect(find.text('Code: SERVICE60'), findsOneWidget);

      // Page 36: Expired
      await tester.tap(find.text('Expired'));
      await tester.pumpAndSettle();
      expect(find.text('Vouchers past their valid date'), findsOneWidget);
      expect(find.text('Code: BATTERY150'), findsOneWidget);
      expect(find.text('Code: PARTS50'), findsOneWidget);

      // Add a new code via Got a code?
      await tester.tap(find.text('Got a code?'));
      await tester.pumpAndSettle();

      await tester.enterText(find.byType(TextFormField), 'SAVE50');
      await tester.tap(find.text('Apply voucher'));
      await tester.pumpAndSettle();

      expect(find.text('3 available vouchers'), findsOneWidget);
      expect(find.text('Code: SAVE50'), findsOneWidget);
    },
  );

  testWidgets(
    'Page 37 Orders & Parts History filters, rates, and opens order details',
    (WidgetTester tester) async {
      await tester.pumpWidget(const Tsl7tkApp());

      await tester.tap(find.text('Your orders'));
      await tester.pumpAndSettle();

      expect(find.text('Orders'), findsOneWidget);
      expect(
        find.text('Bosch Front Ceramic Brake Pads (Set of 4)'),
        findsOneWidget,
      );
      expect(find.text('You rated 5/5'), findsAtLeastNWidgets(1));

      // Filter to Maintenance
      await tester.tap(find.text('Maintenance'));
      await tester.pumpAndSettle();
      expect(
        find.text('Periodic 40,000 km Maintenance & Inspection'),
        findsOneWidget,
      );
      expect(
        find.text('Bosch Front Ceramic Brake Pads (Set of 4)'),
        findsNothing,
      );

      // Filter to Spare Parts and open View details modal on first order
      await tester.tap(find.text('Spare Parts'));
      await tester.pumpAndSettle();
      expect(find.text('Rate'), findsOneWidget);

      await tester.tap(find.text('View details').first);
      await tester.pumpAndSettle();
      expect(find.text('Order #4694475345'), findsOneWidget);
      await tester.tap(find.text('Close'));
      await tester.pumpAndSettle();

      // Scroll down to rate the unrated second Spare Parts order (ord-2)
      await tester.drag(find.byType(ListView), const Offset(0, -300));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Rate 5 stars').first);
      await tester.pumpAndSettle();
      expect(find.text('You rated 5/5'), findsAtLeastNWidgets(2));
    },
  );

  testWidgets('Page 38 About App & Network renders Tsl7tk info cards', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const Tsl7tkApp());

    await tester.scrollUntilVisible(
      find.text('About App & Network'),
      200,
      scrollable: find.byType(Scrollable),
    );
    await tester.tap(find.text('About App & Network'));
    await tester.pumpAndSettle();

    expect(find.byType(Tsl7tkLogo), findsOneWidget);
    expect(find.bySemanticsLabel('Tsl7tk logo'), findsOneWidget);
    expect(find.text('For drivers in Egypt'), findsOneWidget);
    expect(find.text('Pilot area: Cairo'), findsOneWidget);
    expect(find.text('A network, not a workshop'), findsOneWidget);
    expect(
      find.text(
        'Tsl7tk connects you with providers. The platform does not operate workshops or hold spare-parts inventory.',
      ),
      findsOneWidget,
    );
    expect(find.text('Provider information'), findsOneWidget);
    expect(find.text('Get Help & Support'), findsOneWidget);
  });

  testWidgets('Unknown route shows Page not found and returns to root', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: tsl7tkTheme(),
        initialRoute: AppRoutes.root,
        onGenerateRoute: AppRoutes.onGenerateRoute,
        builder: (BuildContext context, Widget? child) {
          return child ?? const SizedBox.shrink();
        },
      ),
    );

    final NavigatorState navigator = tester.state<NavigatorState>(
      find.byType(Navigator),
    );
    navigator.pushNamed('/does-not-exist');
    await tester.pumpAndSettle();

    expect(find.text('Page not found'), findsOneWidget);
    expect(find.text('Route unavailable'), findsOneWidget);

    await tester.tap(find.text('Go to Home'));
    await tester.pumpAndSettle();

    expect(find.text('Mohamed Ahmed'), findsOneWidget);
  });

  testWidgets('Custom design system widgets render and handle interactions', (
    WidgetTester tester,
  ) async {
    int buttonTapCount = 0;
    bool chipSelected = false;
    int iconTapCount = 0;

    await tester.pumpWidget(
      MaterialApp(
        theme: tsl7tkTheme(),
        home: Scaffold(
          appBar: const Tsl7tkAppBar(title: 'Widget Showcase'),
          body: StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
              return SingleChildScrollView(
                padding: Tsl7tkSpacing.screenAll,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    Tsl7tkButton(
                      label: 'Primary Action',
                      onPressed: () => buttonTapCount++,
                    ),
                    const SizedBox(height: Tsl7tkSpacing.sm),
                    Tsl7tkFilterChip(
                      label: 'Nearby',
                      selected: chipSelected,
                      onSelected: (bool value) {
                        setState(() {
                          chipSelected = value;
                        });
                      },
                    ),
                    const SizedBox(height: Tsl7tkSpacing.sm),
                    const Wrap(
                      spacing: Tsl7tkSpacing.sm,
                      children: <Widget>[
                        Tsl7tkBadge.verified(),
                        Tsl7tkBadge.topRated(),
                      ],
                    ),
                    const SizedBox(height: Tsl7tkSpacing.sm),
                    const Tsl7tkAlert(
                      message: 'This provider is currently unavailable.',
                      variant: Tsl7tkAlertVariant.error,
                    ),
                    const SizedBox(height: Tsl7tkSpacing.sm),
                    Tsl7tkCircleIconButton(
                      icon: Icons.build_outlined,
                      tooltip: 'Service tool',
                      variant: Tsl7tkCircleIconVariant.darkRed,
                      onPressed: () => iconTapCount++,
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );

    await tester.tap(find.text('Primary Action'));
    expect(buttonTapCount, 1);

    await tester.tap(find.text('Nearby'));
    await tester.pump();
    expect(chipSelected, isTrue);

    await tester.tap(find.byTooltip('Service tool'));
    expect(iconTapCount, 1);

    expect(find.text('Verified'), findsOneWidget);
    expect(find.text('Top Rated'), findsOneWidget);
    expect(
      find.text('This provider is currently unavailable.'),
      findsOneWidget,
    );
  });
}
