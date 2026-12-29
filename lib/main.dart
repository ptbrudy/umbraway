import 'package:material_ui/material_ui.dart';

import 'l10n/app_localizations.dart';
import 'screens/home_shell.dart';
import 'state/umbra_controller.dart';
import 'theme/app_theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final controller = UmbraController();
  await controller.initialize();
  runApp(UmbraWayApp(controller: controller));
  // Kick off background live refresh without blocking first frame.
  controller.refreshCurrentLocation();
}

class UmbraWayApp extends StatelessWidget {
  const UmbraWayApp({
    super.key,
    required this.controller,
    this.enableNetworkTiles = true,
  });

  final UmbraController controller;
  final bool enableNetworkTiles;

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final settings = controller.settings;
        return MaterialApp(
          title: 'UmbraWay',
          debugShowCheckedModeBanner: false,
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: settings.themeMode,
          locale: settings.locale,
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const <LocalizationsDelegate<dynamic>>[
            AppLocalizations.delegate,
            ...GlobalMaterialLocalizations.delegates,
          ],
          home: HomeShell(
            controller: controller,
            enableNetworkTiles: enableNetworkTiles,
          ),
        );
      },
    );
  }
}
