import 'package:material_ui/material_ui.dart';

import '../core/comfort_engine.dart';
import '../core/l10n_helpers.dart';
import '../core/shadow_engine.dart';
import '../l10n/app_localizations.dart';
import '../models/environment_models.dart';
import '../state/umbra_controller.dart';
import '../theme/app_theme.dart';
import '../widgets/comfort_gauge.dart';
import '../widgets/hourly_comfort_chart.dart';
import '../widgets/paw_burn_card.dart';

class ComfortScreen extends StatelessWidget {
  const ComfortScreen({super.key, required this.controller});

  final UmbraController controller;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final muted = UmbraColors.mutedOf(context);
    final indigo = UmbraColors.indigoOf(context);
    final teal = UmbraColors.tealOf(context);
    final amber = UmbraColors.amberOf(context);
    final terra = UmbraColors.terraOf(context);

    return AnimatedBuilder(
      animation: controller,
      builder: (context, _) {
        final s = controller.settings;
        final env = controller.environment;
        final mode = s.selectedMode;
        // The headline verdict is about right now, not the map's time slider.
        final now = controller.localNow;
        final offset = controller.utcOffset;
        final nowSun = ShadowEngine.sunPosition(
          latitude: s.lastLat,
          longitude: s.lastLon,
          dateTime: now,
          utcOffset: offset,
        );

        final currentHourly = HourlyEnvironment(
          time: now,
          tempC: env.currentTempC,
          apparentTempC: env.currentApparentTempC,
          uvIndex: env.currentUvIndex,
          cloudCover: env.currentCloudCover,
          shortwaveRadiationWm2: env.currentShortwaveRadiationWm2,
          europeanAqi: env.currentEaqi,
          pm25: env.currentPm25,
          ozone: env.currentOzone,
          maxPollen: env.currentMaxPollen,
        );
        final currentEval = ComfortEngine.evaluateHour(
          currentHourly,
          mode,
          sunElevation: nowSun.elevation,
        );
        final hourlyScores = env.hourly.map((h) {
          final sun = ShadowEngine.sunPosition(
            latitude: s.lastLat,
            longitude: s.lastLon,
            dateTime: h.time,
            utcOffset: offset,
          );
          return ComfortEngine.evaluateHour(h, mode, sunElevation: sun.elevation);
        }).toList();
        final bestWindows = ComfortEngine.findBestWindows(
          env.hourly,
          mode,
          latitude: s.lastLat,
          longitude: s.lastLon,
          utcOffset: offset,
          notBefore: DateTime(now.year, now.month, now.day, now.hour, now.minute),
        );

        final nearestSpots = List.of(controller.coolSpots)
          ..sort((a, b) => a.position
              .distanceMetersTo(controller.center)
              .compareTo(b.position.distanceMetersTo(controller.center)));

        final lightColor = UmbraColors.trafficColor(context, currentEval.light);

        return Scaffold(
          appBar: AppBar(
            title: Text(l10n.tabComfort),
            actions: <Widget>[
              Padding(
                padding: const EdgeInsets.only(right: 12),
                child: Chip(
                  visualDensity: VisualDensity.compact,
                  avatar: Icon(
                    controller.isLiveData ? Icons.cloud_done_rounded : Icons.cloud_off_rounded,
                    size: 14,
                    color: controller.isLiveData ? teal : amber,
                  ),
                  label: Text(
                    controller.isLiveData ? l10n.liveBadge : l10n.offlineBadge,
                    style: const TextStyle(fontSize: 11, fontWeight: FontWeight.w700),
                  ),
                ),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.fromLTRB(16, 4, 16, 32),
            children: <Widget>[
              // Activity Mode selector
              SegmentedButton<ActivityMode>(
                // Icon above a two-line label so longer languages are not cut off.
                showSelectedIcon: false,
                segments: ActivityMode.values
                    .map(
                      (m) => ButtonSegment<ActivityMode>(
                        value: m,
                        label: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: <Widget>[
                              Icon(l10n.modeIcon(m), size: 18),
                              const SizedBox(height: 2),
                              Text(
                                l10n.modeLabel(m),
                                maxLines: 2,
                                textAlign: TextAlign.center,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(fontSize: 12, height: 1.15),
                              ),
                            ],
                          ),
                        ),
                      ),
                    )
                    .toList(),
                selected: <ActivityMode>{mode},
                onSelectionChanged: (sel) => controller.updateSettings(
                  s.copyWith(selectedMode: sel.first),
                ),
              ),
              const SizedBox(height: 14),

              // Traffic-light hero card
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Row(
                        children: <Widget>[
                          ComfortGauge(score: currentEval.score, light: currentEval.light, size: 84),
                          const SizedBox(width: 16),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: <Widget>[
                                Text(
                                  env.locationName,
                                  style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: muted),
                                ),
                                const SizedBox(height: 2),
                                Text(
                                  l10n.verdictLabel(currentEval.light),
                                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: lightColor),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${s.formatTemp(env.currentTempC)} · UV ${env.currentUvIndex.toStringAsFixed(1)} · EAQI ${env.currentEaqi.round()}',
                                  style: TextStyle(
                                    fontSize: 12.5,
                                    color: muted,
                                    fontFeatures: AppTheme.tabularFeatures,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      if (bestWindows.isNotEmpty) ...<Widget>[
                        const SizedBox(height: 14),
                        Text(
                          l10n.bestWindowsTitle.toUpperCase(),
                          style: TextStyle(fontSize: 10.5, fontWeight: FontWeight.w700, letterSpacing: 0.9, color: muted),
                        ),
                        const SizedBox(height: 6),
                        Wrap(
                          spacing: 8,
                          runSpacing: 6,
                          children: bestWindows.map((w) {
                            return ActionChip(
                              avatar: Icon(Icons.schedule_rounded, size: 16, color: teal),
                              label: Text('${w.label} (${w.averageScore})'),
                              onPressed: () => controller.previewHourOnMap(w.start.hour),
                            );
                          }).toList(),
                        ),
                      ],
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 12),

              // Prominent Paw-Burn card for Dog Walk mode
              if (mode == ActivityMode.dogWalk) ...<Widget>[
                PawBurnCard(
                  asphaltTempC: currentEval.asphaltTempC,
                  shadedTempC: currentEval.shadedSidewalkTempC,
                  risk: currentEval.pawRisk,
                  settings: s,
                ),
                const SizedBox(height: 12),
              ],

              // 4 Environmental metric cards
              Row(
                children: <Widget>[
                  Expanded(
                    child: _EnvMetricCard(
                      icon: Icons.thermostat_rounded,
                      color: env.currentApparentTempC >= 30 ? terra : amber,
                      label: l10n.metricTemp,
                      value: s.formatTemp(env.currentApparentTempC),
                      subtitle: '${env.currentHumidity.round()}% · ${s.formatSpeed(env.currentWindKmh)}',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _EnvMetricCard(
                      icon: Icons.wb_sunny_outlined,
                      color: env.currentUvIndex >= 6 ? terra : amber,
                      label: l10n.metricUv,
                      value: env.currentUvIndex.toStringAsFixed(1),
                      subtitle: l10n.uvLevelLabel(env.currentUvIndex),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: <Widget>[
                  Expanded(
                    child: _EnvMetricCard(
                      icon: Icons.air_rounded,
                      color: env.currentEaqi < 40 ? teal : (env.currentEaqi < 65 ? amber : terra),
                      label: l10n.metricAqi,
                      value: 'EAQI ${env.currentEaqi.round()}',
                      subtitle: '${l10n.aqiLevelLabel(env.currentEaqi)} · PM2.5 ${env.currentPm25.toStringAsFixed(0)}',
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: _EnvMetricCard(
                      icon: Icons.grass_rounded,
                      color: !env.pollenAvailable
                          ? muted
                          : (env.currentMaxPollen! < 20 ? teal : amber),
                      label: l10n.metricPollen,
                      value: l10n.pollenLevelLabel(env.currentMaxPollen, env.pollenAvailable),
                      subtitle: env.pollenAvailable
                          ? '${env.currentMaxPollen!.round()} gr/m³'
                          : 'O₃ ${env.currentOzone.round()} µg/m³',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),

              // 24-Hour Comfort Timeline
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Text(
                        l10n.timelineTitle,
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
                      ),
                      Text(l10n.timelineHint, style: TextStyle(fontSize: 11.5, color: muted)),
                      const SizedBox(height: 12),
                      HourlyComfortChart(
                        scores: hourlyScores,
                        selectedHour: controller.selectedDateTime.hour,
                        onHourTapped: (item) => controller.previewHourOnMap(item.hour.time.hour),
                      ),
                    ],
                  ),
                ),
              ),

              if (mode != ActivityMode.dogWalk) ...<Widget>[
                const SizedBox(height: 12),
                PawBurnCard(
                  asphaltTempC: currentEval.asphaltTempC,
                  shadedTempC: currentEval.shadedSidewalkTempC,
                  risk: currentEval.pawRisk,
                  settings: s,
                ),
              ],
              const SizedBox(height: 16),

              // Nearest Cool Refuges
              Text(
                l10n.nearestRefugesTitle.toUpperCase(),
                style: TextStyle(fontSize: 11, fontWeight: FontWeight.w700, letterSpacing: 1.0, color: muted),
              ),
              const SizedBox(height: 8),
              if (nearestSpots.isEmpty)
                Text(l10n.noSpotsMatch, style: TextStyle(color: muted)),
              Card(
                child: Column(
                  children: nearestSpots.take(5).map((spot) {
                    final dist = controller.center.distanceMetersTo(spot.position);
                    final color = UmbraColors.spotColor(context, spot.type);
                    return ListTile(
                      dense: true,
                      leading: CircleAvatar(
                        radius: 17,
                        backgroundColor: color.withValues(alpha: 0.14),
                        child: Icon(l10n.spotIcon(spot.type), color: color, size: 17),
                      ),
                      title: Text(
                        spot.name.isNotEmpty ? spot.name : l10n.spotUnnamed,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 13.5),
                      ),
                      subtitle: Text(l10n.spotTypeLabel(spot.type), style: TextStyle(fontSize: 11.5, color: muted)),
                      trailing: Text(
                        s.formatDistance(dist),
                        style: AppTheme.metricStyle(context, fontSize: 13, color: indigo),
                      ),
                      onTap: () => controller.focusSpot(spot),
                    );
                  }).toList(),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _EnvMetricCard extends StatelessWidget {
  const _EnvMetricCard({
    required this.icon,
    required this.color,
    required this.label,
    required this.value,
    required this.subtitle,
  });

  final IconData icon;
  final Color color;
  final String label;
  final String value;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final muted = UmbraColors.mutedOf(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(13),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Row(
              children: <Widget>[
                Icon(icon, color: color, size: 18),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    label.toUpperCase(),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(fontSize: 10, fontWeight: FontWeight.w700, letterSpacing: 0.8, color: muted),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 6),
            Text(value, style: AppTheme.metricStyle(context, fontSize: 20, color: color)),
            const SizedBox(height: 1),
            Text(
              subtitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 11.5, color: muted, fontFeatures: AppTheme.tabularFeatures),
            ),
          ],
        ),
      ),
    );
  }
}
