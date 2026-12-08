import 'package:material_ui/material_ui.dart';
import '../Pages/SettingsOverview.dart';

class AppRoutes {

  static const String settingsOverview = '/settings_overview';

  static Map<String, WidgetBuilder> routes = {
    settingsOverview: (context) => const SettingsOverview(),
  };

}

