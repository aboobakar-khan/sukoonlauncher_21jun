import 'dart:async';
import 'package:flutter/material.dart';
import 'package:geolocator/geolocator.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../l10n/l10n.dart';
import '../providers/prayer_alarm_provider.dart';
import '../services/aladhan_api_service.dart';
import '../services/location_service.dart';
import 'prayer_alarm_settings_screen.dart';

class SalahWakeOnboardingScreen extends ConsumerStatefulWidget {
  const SalahWakeOnboardingScreen({super.key});
  @override
  ConsumerState<SalahWakeOnboardingScreen> createState() => _SetupState();
}

class _SetupState extends ConsumerState<SalahWakeOnboardingScreen> with WidgetsBindingObserver {
  Completer<void>? settingsReturn;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && settingsReturn != null) {
      final pending = settingsReturn!;
      settingsReturn = null;
      if (!pending.isCompleted) pending.complete();
    }
  }

  Future<void> openSettings(Future<bool> Function() open) async {
    final pending = Completer<void>();
    settingsReturn = pending;
    if (!await open()) {
      settingsReturn = null;
      return;
    }
    await pending.future;
  }
  final city = TextEditingController();
  List<Map<String, dynamic>> results = [];
  ({String name, double lat, double lng})? place;
  bool busy = false;
  bool saving = false;
  String? message;
  int method = 3;
  int school = 0;
  int generation = 0;

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    settingsReturn?.complete();
    settingsReturn = null;
    city.dispose();
    super.dispose();
  }

  Future<void> locate({required bool gps}) async {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final query = city.text.trim();
    if (!gps && query.length < 2) {
      setState(
        () => message = l10n.salahOnboardingEnter2Chars,
      );
      return;
    }
    final current = ++generation;
    FocusScope.of(context).unfocus();
    setState(() {
      busy = true;
      message = null;
      results = [];
      place = null;
    });
    try {
      if (gps) {
        if (!await Geolocator.isLocationServiceEnabled()) {
          await openSettings(Geolocator.openLocationSettings);
          if (!mounted) return;
        }
        if (await Geolocator.checkPermission() == LocationPermission.deniedForever) {
          await openSettings(Geolocator.openAppSettings);
          if (!mounted) return;
        }
        final coords = await LocationService.getCurrentLocation();
        final name = await LocationService.getCityName(
          coords['lat']!,
          coords['lng']!,
          acceptLanguage: lang,
          fallbackBuilder: l10n.locationLatLngFallback,
        );
        if (!mounted || current != generation) return;
        setState(
          () => place = (name: name, lat: coords['lat']!, lng: coords['lng']!),
        );
      } else {
        final matches =
            await LocationService.searchCity(query, acceptLanguage: lang);
        if (!mounted || current != generation) return;
        setState(() {
          results = matches;
          if (matches.isEmpty) {
            message = l10n.salahOnboardingNoMatches;
          }
        });
      }
    } catch (error) {
      if (mounted && current == generation) {
        final errL10n = context.l10n;
        setState(
          () => message = error is LocationException
              ? error.localizedMessage(errL10n)
              : errL10n.salahOnboardingLocError,
        );
      }
    } finally {
      if (mounted && current == generation) setState(() => busy = false);
    }
  }

  Future<void> save() async {
    final selected = place;
    if (selected == null || saving) return;
    setState(() {
      saving = true;
      message = null;
    });
    try {
      await ref
          .read(prayerAlarmProvider.notifier)
          .updateConfig(
            latitude: selected.lat,
            longitude: selected.lng,
            timezone: await AladhanApiService.deviceTimeZone(),
            locationLabel: selected.name,
            calculationMethod: method,
            asrSchool: school,
            backgroundRefresh: true,
          );
      if (mounted) {
        Navigator.of(context).pushReplacement(
          MaterialPageRoute<void>(
            builder: (_) => const PrayerAlarmSettingsScreen(),
          ),
        );
      }
    } catch (error, stack) {
      debugPrint('Salah setup save failed: $error\n$stack');
      if (mounted) {
        setState(() {
          saving = false;
          message = context.l10n.salahOnboardingSaveError;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.salahWakeTitle)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(24, 20, 24, 32),
          children: [
            Text(
              l10n.salahOnboardingWhereTitle,
              style: Theme.of(context).textTheme.headlineMedium,
            ),
            const SizedBox(height: 8),
            Text(l10n.salahOnboardingWhereSub),
            const SizedBox(height: 24),
            OutlinedButton.icon(
              onPressed: busy || saving ? null : () => locate(gps: true),
              icon: const Icon(Icons.my_location),
              label: Text(l10n.salahOnboardingUseLocation),
            ),
            const SizedBox(height: 12),
            TextField(
              controller: city,
              enabled: !saving,
              textInputAction: TextInputAction.search,
              onChanged: (_) => setState(() {
                generation++;
                busy = false;
                place = null;
                results = [];
                message = null;
              }),
              onSubmitted: (_) => locate(gps: false),
              decoration: InputDecoration(
                labelText: l10n.salahOnboardingCityLabel,
                hintText: l10n.salahOnboardingCityHint,
                suffixIcon: IconButton(
                  tooltip: l10n.salahOnboardingSearchCitiesTip,
                  icon: const Icon(Icons.search),
                  onPressed: busy || saving ? null : () => locate(gps: false),
                ),
              ),
            ),
            if (busy) const LinearProgressIndicator(),
            if (message != null)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(message!),
              ),
            for (final result in results)
              ListTile(
                title: Text(result['name'] as String),
                onTap: () => setState(() {
                  place = (
                    name: result['name'] as String,
                    lat: result['lat'] as double,
                    lng: result['lng'] as double,
                  );
                  city.text = place!.name;
                  results = [];
                  message = null;
                }),
              ),
            if (place != null)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.check_circle_outline),
                title: Text(place!.name),
              ),
            const SizedBox(height: 16),
            ExpansionTile(
              tilePadding: EdgeInsets.zero,
              title: Text(l10n.salahOnboardingCalcTitle),
              subtitle: Text(l10n.salahOnboardingCalcSub),
              children: [
                DropdownButtonFormField<int>(
                  initialValue: method,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.salahOnboardingCalcMethodLabel,
                  ),
                  items: AladhanApiService.calculationMethods
                      .map(
                        (m) => DropdownMenuItem(
                          value: m['id'] as int,
                          child: Text(
                            l10n.calculationMethodName(
                              m['id'] as int,
                              fallback: m['name'] as String,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      )
                      .toList(),
                  onChanged: saving ? null : (v) => setState(() => method = v!),
                ),
                DropdownButtonFormField<int>(
                  initialValue: school,
                  isExpanded: true,
                  decoration: InputDecoration(
                    labelText: l10n.salahOnboardingAsrLabel,
                  ),
                  items: [
                    DropdownMenuItem(
                      value: 0,
                      child: Text(l10n.asrSchoolStandard),
                    ),
                    DropdownMenuItem(
                      value: 1,
                      child: Text(l10n.asrSchoolHanafi),
                    ),
                  ],
                  onChanged: saving ? null : (v) => setState(() => school = v!),
                ),
              ],
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: place == null || saving ? null : save,
              child: Text(
                saving
                    ? l10n.salahOnboardingSaving
                    : l10n.salahOnboardingChooseAlerts,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
