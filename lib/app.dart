import 'package:material_ui/material_ui.dart';

import 'core/routing/app_routes.dart';
import 'core/theme/theme.dart';

/// Root widget configuring the Tsl7tk theme and initial navigation route.
class Tsl7tkApp extends StatelessWidget {
  const Tsl7tkApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tsl7tk',
      debugShowCheckedModeBanner: false,
      theme: tsl7tkTheme(),
      initialRoute: AppRoutes.root,
      onGenerateRoute: AppRoutes.onGenerateRoute,
    );
  }
}
