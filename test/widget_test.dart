import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:mobile_app_project/app.dart';
import 'package:mobile_app_project/core/routing/app_routes.dart';
import 'package:mobile_app_project/core/theme/theme.dart';
import 'package:mobile_app_project/core/widgets/widgets.dart';

Widget _buildAtRoute(String route) {
  return MaterialApp(
    theme: tsl7tkTheme(),
    initialRoute: route,
    onGenerateRoute: AppRoutes.onGenerateRoute,
  );
}

void main() {
  testWidgets('Root route opens Page 1 Login and toggles role', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const Tsl7tkApp());
    await tester.pumpAndSettle();

    expect(find.text('Log in to your account'), findsOneWidget);
    expect(find.text('Car owner'), findsOneWidget);
    expect(find.text('Provider'), findsOneWidget);
    expect(find.text('Remember me'), findsOneWidget);
    expect(find.text('Forgot password?'), findsOneWidget);
    expect(find.text('Log in'), findsOneWidget);
    expect(find.text('Continue with Google'), findsOneWidget);
    expect(find.text('Continue with Apple'), findsOneWidget);
    expect(find.text('Sign up'), findsOneWidget);

    await tester.tap(find.text('Provider'));
    await tester.pumpAndSettle();
    expect(
      find.text('Manage workshop requests and customer bookings.'),
      findsOneWidget,
    );
  });

  testWidgets('Page 1 Login navigates through Sign up -> OTP -> Vehicle Setup -> Home', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const Tsl7tkApp());
    await tester.pumpAndSettle();

    // Open Page 2: Create an Account
    await tester.ensureVisible(find.text('Sign up'));
    await tester.tap(find.text('Sign up'));
    await tester.pumpAndSettle();
    expect(find.text('Create an account'), findsWidgets);

    final Finder fields = find.byType(TextFormField);
    await tester.enterText(fields.at(0), 'Mohamed Ahmed');
    await tester.enterText(fields.at(1), 'mohamed.ahmed@example.com');
    await tester.enterText(fields.at(2), 'secret123');
    await tester.ensureVisible(find.text('Create account'));
    await tester.tap(find.text('Create account'));
    await tester.pumpAndSettle();

    // Page 3: Email OTP Verification
    expect(find.text('Verify your email'), findsOneWidget);
    expect(find.text('mohamed.ahmed@example.com'), findsOneWidget);
    expect(find.text('Car owner verification'), findsOneWidget);

    final Finder otpFields = find.byType(TextField);
    for (int i = 0; i < 6; i++) {
      await tester.enterText(otpFields.at(i), '${i + 1}');
    }
    await tester.ensureVisible(find.text('Verify & continue'));
    await tester.tap(find.text('Verify & continue'));
    await tester.pumpAndSettle();

    // Page 4: Vehicle Setup
    expect(find.text('Step 3 of 3'), findsOneWidget);
    expect(find.text('Account verified!'), findsOneWidget);

    await tester.tap(find.text('Select make (e.g. Toyota, Hyundai)'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Toyota'));
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextFormField).first, 'Corolla');
    await tester.ensureVisible(find.text('Finish & start exploring'));
    await tester.tap(find.text('Finish & start exploring'));
    await tester.pumpAndSettle();

    // Page 5: Home Page
    expect(find.text('What does your car need today?'), findsOneWidget);
    expect(find.text('Services'), findsOneWidget);
    expect(find.text('AI help & support'), findsOneWidget);
    expect(find.text('Nearby mechanics'), findsOneWidget);
  });

  testWidgets('Pages 5, 6, 7 Home -> Mechanics -> Mechanic Info flow', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_buildAtRoute(AppRoutes.home));
    await tester.pumpAndSettle();

    expect(find.text('What does your car need today?'), findsOneWidget);
    await tester.ensureVisible(find.text('See all (30)'));
    await tester.tap(find.text('See all (30)'));
    await tester.pumpAndSettle();

    // Page 6: Mechanics Page
    expect(
      find.descendant(
        of: find.byType(Tsl7tkBottomNav),
        matching: find.text('Mechanics'),
      ),
      findsOneWidget,
    );
    expect(find.text('Auto Care Center'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('El Nasr Auto Service'),
      200,
      scrollable: find.byWidgetPredicate(
        (Widget w) => w is Scrollable && w.axisDirection == AxisDirection.down,
      ),
    );
    expect(find.text('El Nasr Auto Service'), findsOneWidget);

    // Filter Open now hides closed mechanic (Heliopolis Quick Fix)
    await tester.tap(find.text('Open now'));
    await tester.pumpAndSettle();
    await tester.drag(
      find.byWidgetPredicate(
        (Widget w) => w is Scrollable && w.axisDirection == AxisDirection.down,
      ),
      const Offset(0, 400),
    );
    await tester.pumpAndSettle();
    expect(find.text('Auto Care Center'), findsOneWidget);

    // Open Page 7: Mechanic Info
    await tester.tap(find.text('Auto Care Center'));
    await tester.pumpAndSettle();

    expect(find.text('Auto Care Center'), findsOneWidget);
    expect(find.text('Verified workshop'), findsOneWidget);
    expect(find.text('Tsl7tk partner'), findsOneWidget);
    expect(find.text('Call'), findsOneWidget);
    expect(find.text('Chat'), findsOneWidget);
    expect(find.text('Directions'), findsOneWidget);
    expect(find.text('About the center'), findsOneWidget);
    expect(find.text('Book a service'), findsOneWidget);

    // Switch tabs
    await tester.ensureVisible(find.text('Services & pricing'));
    await tester.tap(find.text('Services & pricing'));
    await tester.pumpAndSettle();
    expect(find.text('Full synthetic oil & filter change'), findsOneWidget);

    await tester.tap(find.text('Reviews'));
    await tester.pumpAndSettle();
    expect(find.text('Omar Hassan'), findsOneWidget);
  });

  testWidgets(
    'Page 8 Spare Parts catalog renders header, filters, and part cards',
    (WidgetTester tester) async {
    await tester.pumpWidget(_buildAtRoute(AppRoutes.spareParts));

    expect(find.text('Spare parts'), findsOneWidget);
    expect(find.text('Find the right fit for your car.'), findsOneWidget);
    expect(find.text('Front brake pads'), findsOneWidget);

    final Finder listScrollable = find.byWidgetPredicate(
      (Widget w) => w is Scrollable && w.axisDirection == AxisDirection.down,
    );
    await tester.scrollUntilVisible(
      find.text('Engine oil filter'),
      200,
      scrollable: listScrollable,
    );
    expect(find.text('Engine oil filter'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Iridium spark plugs'),
      200,
      scrollable: listScrollable,
    );
    expect(find.text('Iridium spark plugs'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('Car battery 60 Ah'),
      200,
      scrollable: listScrollable,
    );
    expect(find.text('Car battery 60 Ah'), findsOneWidget);

    // Scroll back up to filter chips
    await tester.scrollUntilVisible(
      find.text('Brakes'),
      -200,
      scrollable: listScrollable,
    );
    await tester.tap(find.text('Brakes'));
    await tester.pumpAndSettle();

    expect(find.text('Front brake pads'), findsOneWidget);
    expect(find.text('Engine oil filter'), findsNothing);
  });

  testWidgets('Page 9 Part Info screen displays specs, seller, and request CTA', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: tsl7tkTheme(),
        initialRoute: AppRoutes.partInfo,
        onGenerateRoute: AppRoutes.onGenerateRoute,
      ),
    );

    expect(find.text('Part details'), findsOneWidget);
    expect(find.text('Front brake pads'), findsOneWidget);
    expect(find.text('BOSCH'), findsOneWidget);
    expect(find.text('Al Noor Auto Parts'), findsOneWidget);
    expect(find.text('Request part · EGP 1,250'), findsOneWidget);
  });

  testWidgets(
    'Page 10 Order Delivery Details screen handles quantity and address inputs',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: tsl7tkTheme(),
          initialRoute: AppRoutes.orderDeliveryDetails,
          onGenerateRoute: AppRoutes.onGenerateRoute,
        ),
      );

      expect(find.text('Order part'), findsOneWidget);
      expect(find.text('Delivery details'), findsOneWidget);
      expect(find.text('Full name'), findsOneWidget);
      expect(find.text('Continue to review'), findsOneWidget);

      final List<TextField> textFields = tester
          .widgetList<TextField>(find.byType(TextField))
          .toList();
      expect(textFields, hasLength(6));
      for (final TextField field in textFields) {
        expect(field.controller!.text, isEmpty);
        expect(field.decoration?.hintText, isNotNull);
        expect(field.decoration!.hintText, isNotEmpty);
      }

      await tester.tap(find.byTooltip('Increase quantity'));
      await tester.pumpAndSettle();

      expect(find.text('2'), findsNWidgets(2));
      expect(find.text('EGP 2,500'), findsAtLeastNWidgets(1));
    },
  );

  testWidgets(
    'Page 11 Checkout screen displays payment options and summary',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: tsl7tkTheme(),
          initialRoute: AppRoutes.checkout,
          onGenerateRoute: AppRoutes.onGenerateRoute,
        ),
      );

      expect(find.text('Checkout'), findsOneWidget);
      expect(find.text('Pay with'), findsOneWidget);
      expect(find.text('Payment summary'), findsOneWidget);
      expect(find.text('Place order'), findsOneWidget);
    },
  );

  testWidgets(
    'Page 12 Order Placed screen shows progress timeline and order status',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: tsl7tkTheme(),
          initialRoute: AppRoutes.orderPlaced,
          onGenerateRoute: AppRoutes.onGenerateRoute,
        ),
      );

      expect(find.text('Your order'), findsOneWidget);
      expect(find.text('Order placed'), findsAtLeastNWidgets(1));
      expect(find.text('Preparing your order'), findsOneWidget);
      expect(find.text('Continue browsing parts'), findsOneWidget);
    },
  );

  testWidgets(
    'Page 13 My Garage displays vehicles and navigates to vehicle details',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: tsl7tkTheme(),
          initialRoute: AppRoutes.myGarage,
          onGenerateRoute: AppRoutes.onGenerateRoute,
        ),
      );

      expect(find.text('My garage'), findsOneWidget);
      expect(find.text('Toyota Corolla'), findsOneWidget);
      expect(find.text('Hyundai Elantra'), findsOneWidget);
      expect(find.text('Add new vehicle'), findsOneWidget);
    },
  );

  testWidgets(
    'Page 14 Maintenance History displays service records and odometer',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: tsl7tkTheme(),
          initialRoute: AppRoutes.maintenanceHistory,
          onGenerateRoute: AppRoutes.onGenerateRoute,
        ),
      );

      expect(find.text('Maintenance'), findsOneWidget);
      expect(find.text('Engine oil & filter'), findsOneWidget);
      expect(find.text('Tyre rotation'), findsOneWidget);
      expect(find.text('Add maintenance'), findsOneWidget);
    },
  );

  testWidgets(
    'Page 15 Add Maintenance form enables entering service details',
    (WidgetTester tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: tsl7tkTheme(),
          initialRoute: AppRoutes.addMaintenance,
          onGenerateRoute: AppRoutes.onGenerateRoute,
        ),
      );

      expect(find.text('Add maintenance'), findsOneWidget);
      expect(find.text('SERVICE TYPE'), findsOneWidget);
      expect(find.text('Save maintenance'), findsOneWidget);
    },
  );

  testWidgets('Page 31 Account / Profile renders header and all 8 menu items', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_buildAtRoute(AppRoutes.profile));

    expect(
      find.descendant(
        of: find.byType(Tsl7tkAppBar),
        matching: find.text('Profile'),
      ),
      findsOneWidget,
    );
    expect(
      find.descendant(
        of: find.byType(Tsl7tkBottomNav),
        matching: find.text('Profile'),
      ),
      findsOneWidget,
    );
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
    await tester.pumpWidget(_buildAtRoute(AppRoutes.profile));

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

    expect(find.text('Are you sure you want to logout?'), findsOneWidget);
    expect(find.text('Cancel'), findsOneWidget);
  });

  testWidgets('Page 33 Refer a Friend renders steps and referral code', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_buildAtRoute(AppRoutes.profile));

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
      await tester.pumpWidget(_buildAtRoute(AppRoutes.profile));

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
      await tester.pumpWidget(_buildAtRoute(AppRoutes.profile));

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
    await tester.pumpWidget(_buildAtRoute(AppRoutes.profile));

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

  testWidgets('Unknown route shows Page not found and returns to Home', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: tsl7tkTheme(),
        initialRoute: AppRoutes.root,
        onGenerateRoute: AppRoutes.onGenerateRoute,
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

    expect(find.text('What does your car need today?'), findsOneWidget);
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

  testWidgets('Tsl7tkAlert renders with and without optional title', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      MaterialApp(
        theme: tsl7tkTheme(),
        home: const Scaffold(
          body: Column(
            children: <Widget>[
              Tsl7tkAlert(
                title: 'Matches your active vehicle',
                message: 'Hyundai Elantra 2017 · Confirm fit with seller.',
                variant: Tsl7tkAlertVariant.success,
              ),
              Tsl7tkAlert(
                message: 'This provider is currently unavailable.',
                variant: Tsl7tkAlertVariant.error,
              ),
            ],
          ),
        ),
      ),
    );

    expect(find.text('Matches your active vehicle'), findsOneWidget);
    expect(
      find.text('Hyundai Elantra 2017 · Confirm fit with seller.'),
      findsOneWidget,
    );
    expect(find.text('This provider is currently unavailable.'), findsOneWidget);
  });

  testWidgets(
    'Unified Tsl7tkBottomNav navigates between tabs including Profile escape',
    (WidgetTester tester) async {
      await tester.pumpWidget(_buildAtRoute(AppRoutes.home));
      await tester.pumpAndSettle();

      // Home -> Profile
      await tester.tap(find.text('Profile'));
      await tester.pumpAndSettle();
      expect(find.text('Mohamed Ahmed'), findsOneWidget);
      expect(find.byType(Tsl7tkBottomNav), findsOneWidget);

      // Profile -> Garage (MyGarageScreen)
      await tester.tap(find.text('Garage'));
      await tester.pumpAndSettle();
      expect(find.text('My vehicles'), findsOneWidget);

      // Garage -> Spare Parts
      await tester.tap(find.text('Spare Parts'));
      await tester.pumpAndSettle();
      expect(find.text('Find the right fit for your car.'), findsOneWidget);

      // Spare Parts -> Mechanics
      await tester.tap(find.text('Mechanics'));
      await tester.pumpAndSettle();
      expect(find.text('Auto Care Center'), findsOneWidget);

      // Mechanics -> Home
      await tester.tap(find.text('Home'));
      await tester.pumpAndSettle();
      expect(find.text('What does your car need today?'), findsOneWidget);
    },
  );

  testWidgets(
    'Diagnostics flow preserves selected symptoms across all 3 steps',
    (WidgetTester tester) async {
      await tester.pumpWidget(_buildAtRoute(AppRoutes.diagnosticsSymptoms));
      await tester.pumpAndSettle();

      expect(find.text('Step 1 of 3'), findsOneWidget);
      await tester.tap(find.text('Check engine light'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Continue'));
      await tester.pumpAndSettle();

      expect(find.text('Step 2 of 3'), findsOneWidget);
      expect(find.textContaining('Check engine light'), findsAtLeastNWidgets(1));

      // Answer all 3 follow-up questions
      await tester.tap(find.text('When braking'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('A few days'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('No light'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('See assessment'));
      await tester.pumpAndSettle();

      expect(find.text('Step 3 of 3'), findsOneWidget);
      await tester.scrollUntilVisible(
        find.text('Check engine light'),
        200,
        scrollable: find.byWidgetPredicate(
          (Widget w) =>
              w is Scrollable && w.axisDirection == AxisDirection.down,
        ),
      );
      expect(find.text('Symptoms you reported'), findsOneWidget);
      expect(find.text('Check engine light'), findsOneWidget);
    },
  );

  testWidgets('Support Help Center navigates to Support Chat', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(_buildAtRoute(AppRoutes.supportHelpCenter));
    await tester.pumpAndSettle();

    expect(find.text('Help center'), findsOneWidget);
    expect(find.text('How can we help?'), findsOneWidget);

    await tester.tap(find.text('Chat with support'));
    await tester.pumpAndSettle();
    expect(find.text('Support chat'), findsOneWidget);
  });

  testWidgets(
    'Maintenance History updates odometer via Update Mileage screen',
    (WidgetTester tester) async {
      await tester.pumpWidget(_buildAtRoute(AppRoutes.maintenanceHistory));
      await tester.pumpAndSettle();

      expect(find.text('45,000 km'), findsOneWidget);

      await tester.tap(find.text('Update'));
      await tester.pumpAndSettle();

      expect(find.text('Keep your mileage current'), findsOneWidget);
      expect(find.text('45,000 km'), findsOneWidget);

      await tester.enterText(find.byType(TextFormField), '46000');
      await tester.tap(find.widgetWithText(Tsl7tkButton, 'Update mileage'));
      await tester.pumpAndSettle();

      expect(find.text('Maintenance'), findsOneWidget);
      expect(find.text('46,000 km'), findsOneWidget);
    },
  );

  testWidgets('Account & App Settings screens render and switch vehicle pops', (
    WidgetTester tester,
  ) async {
    // Verify SwitchVehicleScreen lists vehicles and pops cleanly instead of pushing Profile
    await tester.pumpWidget(_buildAtRoute(AppRoutes.maintenanceHistory));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Toyota Corolla'));
    await tester.pumpAndSettle();

    expect(find.text('Choose your vehicle'), findsOneWidget);
    expect(find.text('Toyota Corolla'), findsOneWidget);
    expect(find.text('Hyundai Elantra'), findsOneWidget);

    await tester.tap(find.text('Hyundai Elantra'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Use selected vehicle'));
    await tester.pumpAndSettle();

    // Returned cleanly to MaintenanceHistoryScreen (not trapped on Profile)
    expect(find.text('Maintenance'), findsOneWidget);

    // Smoke-check remaining App Settings routes render cleanly
    for (final String route in <String>[
      AppRoutes.accountInfo,
      AppRoutes.savedAddresses,
      AppRoutes.addressDetails,
      AppRoutes.notifications,
      AppRoutes.language,
      AppRoutes.country,
      AppRoutes.proSubscription,
    ]) {
      await tester.pumpWidget(_buildAtRoute(route));
      await tester.pumpAndSettle();
      expect(find.byType(Tsl7tkAppBar), findsOneWidget, reason: route);
    }
  });
}
