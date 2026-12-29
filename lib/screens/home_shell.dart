import 'package:material_ui/material_ui.dart';

import '../l10n/app_localizations.dart';
import '../state/umbra_controller.dart';
import 'comfort_screen.dart';
import 'settings_screen.dart';
import 'shadow_map_screen.dart';

class HomeShell extends StatelessWidget {
  const HomeShell({
    super.key,
    required this.controller,
    this.enableNetworkTiles = true,
  });

  final UmbraController controller;
  final bool enableNetworkTiles;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final pages = <Widget>[
          ShadowMapScreen(controller: controller, enableNetworkTiles: enableNetworkTiles),
          ComfortScreen(controller: controller),
          SettingsScreen(controller: controller),
        ];

        return Scaffold(
          body: IndexedStack(index: controller.activeTab, children: pages),
          bottomNavigationBar: NavigationBar(
            selectedIndex: controller.activeTab,
            onDestinationSelected: controller.setTab,
            destinations: <NavigationDestination>[
              NavigationDestination(
                icon: const Icon(Icons.map_outlined),
                selectedIcon: const Icon(Icons.map_rounded),
                label: l10n.tabMap,
              ),
              NavigationDestination(
                icon: const Icon(Icons.wb_twilight_outlined),
                selectedIcon: const Icon(Icons.wb_twilight_rounded),
                label: l10n.tabComfort,
              ),
              NavigationDestination(
                icon: const Icon(Icons.tune_outlined),
                selectedIcon: const Icon(Icons.tune_rounded),
                label: l10n.tabSettings,
              ),
            ],
          ),
        );
      },
    );
  }
}
