import 'package:flutter_map/flutter_map.dart';
import 'package:latlong2/latlong.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/l10n_helpers.dart';
import '../core/shadow_engine.dart';
import '../l10n/app_localizations.dart';
import '../models/geo_models.dart';
import '../state/umbra_controller.dart';
import '../theme/app_theme.dart';

class ShadowMapScreen extends StatefulWidget {
  const ShadowMapScreen({
    super.key,
    required this.controller,
    this.enableNetworkTiles = true,
  });

  final UmbraController controller;
  final bool enableNetworkTiles;

  @override
  State<ShadowMapScreen> createState() => _ShadowMapScreenState();
}

class _ShadowMapScreenState extends State<ShadowMapScreen> {
  final MapController _mapController = MapController();
  GeoPoint? _lastMovedCenter;

  void _syncMapCenter(GeoPoint target) {
    if (_lastMovedCenter == null) {
      _lastMovedCenter = target;
      return;
    }
    if ((_lastMovedCenter!.lat - target.lat).abs() > 0.002 ||
        (_lastMovedCenter!.lon - target.lon).abs() > 0.002) {
      _lastMovedCenter = target;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        try {
          _mapController.move(LatLng(target.lat, target.lon), 16.2);
        } catch (_) {}
      });
    }
  }

  void _openCitySheet() {
    final l10n = AppLocalizations.of(context)!;
    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 20),
          children: <Widget>[
            Text(
              l10n.chooseCity,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: kCityPresets.map((city) {
                final selected = widget.controller.settings.lastCityName == city.name;
                return ChoiceChip(
                  label: Text('${city.name} (${city.countryCode})'),
                  selected: selected,
                  onSelected: (_) {
                    Navigator.of(ctx).pop();
                    widget.controller.selectCity(city);
                  },
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }

  void _openSpotSheet(CoolSpot spot) {
    final l10n = AppLocalizations.of(context)!;
    final s = widget.controller.settings;
    final distMeters = widget.controller.center.distanceMetersTo(spot.position);
    final walkMin = (distMeters / 75.0).ceil().clamp(1, 90);
    final color = UmbraColors.spotColor(context, spot.type);

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (ctx) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              Row(
                children: <Widget>[
                  CircleAvatar(
                    backgroundColor: color.withValues(alpha: 0.16),
                    child: Icon(l10n.spotIcon(spot.type), color: color),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Text(
                          spot.name.isNotEmpty ? spot.name : l10n.spotUnnamed,
                          style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w800),
                        ),
                        Text(
                          '${l10n.spotTypeLabel(spot.type)} · ${s.formatDistance(distMeters)} · ${l10n.walkMinutes(walkMin)}',
                          style: TextStyle(
                            fontSize: 12.5,
                            color: UmbraColors.mutedOf(ctx),
                            fontFeatures: AppTheme.tabularFeatures,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: () async {
                    final uri = Uri.parse(
                      'https://www.openstreetmap.org/directions?engine=fossgis_osrm_foot&route=${widget.controller.center.lat}%2C${widget.controller.center.lon}%3B${spot.position.lat}%2C${spot.position.lon}',
                    );
                    Navigator.of(ctx).pop();
                    await launchUrl(uri, mode: LaunchMode.externalApplication);
                  },
                  icon: const Icon(Icons.directions_walk_rounded),
                  label: Text(l10n.navigateExternal),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Future<void> _onGpsTap() async {
    final l10n = AppLocalizations.of(context)!;
    final messenger = ScaffoldMessenger.of(context);
    final ok = await widget.controller.locateWithGps();
    if (!ok) {
      messenger.showSnackBar(SnackBar(content: Text(l10n.gpsUnavailable)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isDark = UmbraColors.isDark(context);
    final indigo = UmbraColors.indigoOf(context);
    final amber = UmbraColors.amberOf(context);
    final muted = UmbraColors.mutedOf(context);
    final cardBg = UmbraColors.cardOf(context);
    final border = UmbraColors.borderOf(context);

    return AnimatedBuilder(
      animation: widget.controller,
      builder: (context, _) {
        final ctrl = widget.controller;
        final center = ctrl.center;
        _syncMapCenter(center);

        final selectedDt = ctrl.selectedDateTime;
        final sun = ShadowEngine.sunPosition(
          latitude: center.lat,
          longitude: center.lon,
          dateTime: selectedDt,
        );
        final advice = ShadowEngine.sidewalkShadeAdvice(
          sunAzimuth: sun.azimuth,
          sunElevation: sun.elevation,
        );

        final shadowPolygons = <Polygon>[];
        final buildingPolygons = <Polygon>[];
        for (final b in ctrl.buildings) {
          final shadow = ShadowEngine.projectBuildingShadow(
            building: b,
            sunAzimuth: sun.azimuth,
            sunElevation: sun.elevation,
          );
          if (shadow.length >= 3) {
            shadowPolygons.add(
              Polygon(
                points: shadow.map((p) => LatLng(p.lat, p.lon)).toList(),
                color: (isDark ? const Color(0xFF060A14) : const Color(0xFF1F355E))
                    .withValues(alpha: isDark ? 0.50 : 0.34),
              ),
            );
          }
          buildingPolygons.add(
            Polygon(
              points: b.vertices.map((p) => LatLng(p.lat, p.lon)).toList(),
              color: isDark ? const Color(0xFF283440) : const Color(0xFFDFE2D8),
              borderColor: isDark ? const Color(0xFF445668) : const Color(0xFFB5BCB0),
              borderStrokeWidth: 1.0,
            ),
          );
        }

        final markers = ctrl.filteredSpots.map((spot) {
          final color = UmbraColors.spotColor(context, spot.type);
          return Marker(
            point: LatLng(spot.position.lat, spot.position.lon),
            width: 34,
            height: 34,
            child: GestureDetector(
              onTap: () => _openSpotSheet(spot),
              child: Container(
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                  border: Border.all(color: Colors.white, width: 2),
                ),
                child: Icon(l10n.spotIcon(spot.type), color: Colors.white, size: 17),
              ),
            ),
          );
        }).toList();

        final hh = (ctrl.selectedMinutes ~/ 60).toString().padLeft(2, '0');
        final mm = (ctrl.selectedMinutes % 60).toString().padLeft(2, '0');

        return Scaffold(
          body: Stack(
            children: <Widget>[
              FlutterMap(
                mapController: _mapController,
                options: MapOptions(
                  initialCenter: LatLng(center.lat, center.lon),
                  initialZoom: 16.2,
                  minZoom: 12,
                  maxZoom: 19,
                ),
                children: <Widget>[
                  if (widget.enableNetworkTiles)
                    TileLayer(
                      urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png',
                      userAgentPackageName: 'com.umbraway.umbraway',
                    ),
                  PolygonLayer(polygons: shadowPolygons),
                  PolygonLayer(polygons: buildingPolygons),
                  MarkerLayer(markers: markers),
                ],
              ),

              // Top floating controls
              SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 8, 12, 6),
                      child: Row(
                        children: <Widget>[
                          Expanded(
                            child: Material(
                              color: cardBg.withValues(alpha: 0.94),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(14),
                                side: BorderSide(color: border),
                              ),
                              child: InkWell(
                                borderRadius: BorderRadius.circular(14),
                                onTap: _openCitySheet,
                                child: Padding(
                                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
                                  child: Row(
                                    children: <Widget>[
                                      Icon(Icons.location_on_rounded, color: indigo, size: 18),
                                      const SizedBox(width: 6),
                                      Expanded(
                                        child: Text(
                                          ctrl.settings.lastCityName,
                                          maxLines: 1,
                                          overflow: TextOverflow.ellipsis,
                                          style: const TextStyle(fontSize: 13.5, fontWeight: FontWeight.w800),
                                        ),
                                      ),
                                      if (ctrl.isLoading)
                                        const SizedBox(
                                          width: 14,
                                          height: 14,
                                          child: CircularProgressIndicator(strokeWidth: 2),
                                        )
                                      else
                                        const Icon(Icons.expand_more_rounded, size: 18),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          _FloatingIconBtn(
                            icon: Icons.my_location_rounded,
                            tooltip: l10n.useGps,
                            onTap: _onGpsTap,
                          ),
                          const SizedBox(width: 6),
                          _FloatingIconBtn(
                            icon: Icons.refresh_rounded,
                            tooltip: l10n.refresh,
                            onTap: () => ctrl.refreshCurrentLocation(),
                          ),
                        ],
                      ),
                    ),
                    // Cool spot filter chips
                    SizedBox(
                      height: 40,
                      child: ListView(
                        scrollDirection: Axis.horizontal,
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        children: <Widget>[
                          Padding(
                            padding: const EdgeInsets.only(right: 6),
                            child: FilterChip(
                              label: Text(l10n.spotAll),
                              selected: ctrl.spotFilter == null,
                              visualDensity: VisualDensity.compact,
                              onSelected: (_) => ctrl.setSpotFilter(null),
                            ),
                          ),
                          ...CoolSpotType.values.map(
                            (type) => Padding(
                              padding: const EdgeInsets.only(right: 6),
                              child: FilterChip(
                                avatar: Icon(l10n.spotIcon(type), size: 15),
                                label: Text(l10n.spotTypeLabel(type)),
                                selected: ctrl.spotFilter == type,
                                visualDensity: VisualDensity.compact,
                                onSelected: (_) => ctrl.setSpotFilter(ctrl.spotFilter == type ? null : type),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              // Bottom floating Time-of-Day Shadow Scrubber
              Positioned(
                left: 12,
                right: 12,
                bottom: 12,
                child: Card(
                  color: cardBg.withValues(alpha: 0.96),
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(14, 12, 14, 10),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: <Widget>[
                        Row(
                          children: <Widget>[
                            Text(
                              '$hh:$mm',
                              style: AppTheme.metricStyle(context, fontSize: 22, color: indigo),
                            ),
                            const SizedBox(width: 8),
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                              decoration: BoxDecoration(
                                color: amber.withValues(alpha: 0.14),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: Text(
                                l10n.sunElevationLabel(sun.elevation.round()),
                                style: TextStyle(
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  color: amber,
                                  fontFeatures: AppTheme.tabularFeatures,
                                ),
                              ),
                            ),
                            const Spacer(),
                            TextButton(
                              onPressed: ctrl.resetToNow,
                              style: TextButton.styleFrom(
                                visualDensity: VisualDensity.compact,
                                padding: const EdgeInsets.symmetric(horizontal: 10),
                              ),
                              child: Text(l10n.nowButton, style: const TextStyle(fontWeight: FontWeight.w700)),
                            ),
                          ],
                        ),
                        Slider(
                          min: 360,
                          max: 1290,
                          divisions: 62,
                          value: ctrl.selectedMinutes.toDouble(),
                          onChanged: (v) => ctrl.setSelectedMinutes(v.round()),
                        ),
                        Row(
                          children: <Widget>[
                            Icon(
                              advice.isDaylight ? Icons.contrast_rounded : Icons.nightlight_round,
                              size: 15,
                              color: indigo,
                            ),
                            const SizedBox(width: 6),
                            Expanded(
                              child: Text(
                                advice.isDaylight
                                    ? l10n.sidewalkAdvice(
                                        l10n.cardinalWord(advice.ewShadedSide),
                                        l10n.cardinalWord(advice.nsShadedSide),
                                        advice.estimatedShadePercent,
                                      )
                                    : l10n.nightShadeAdvice,
                                style: TextStyle(fontSize: 11.5, color: muted, fontWeight: FontWeight.w600),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _FloatingIconBtn extends StatelessWidget {
  const _FloatingIconBtn({
    required this.icon,
    required this.tooltip,
    required this.onTap,
  });

  final IconData icon;
  final String tooltip;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: UmbraColors.cardOf(context).withValues(alpha: 0.94),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: UmbraColors.borderOf(context)),
      ),
      child: IconButton(
        tooltip: tooltip,
        icon: Icon(icon, size: 20),
        onPressed: onTap,
      ),
    );
  }
}
