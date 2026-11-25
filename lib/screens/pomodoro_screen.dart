import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../l10n/l10n.dart';
import '../providers/productivity_provider.dart';
import '../theme/app_palette.dart';
import '../utils/arabic_text_utils.dart';

class PomodoroScreen extends ConsumerWidget {
  const PomodoroScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final timer = ref.watch(pomodoroProvider);
    final controller = ref.read(pomodoroProvider.notifier);
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final theme = ArabicTextUtils.applyLocalizedTypography(
      Theme.of(context),
      isArabic: isArabic,
    );
    final idle = timer.state == PomodoroState.idle;
    final paused = timer.state == PomodoroState.paused;
    ref.listen(pomodoroProvider.select((s) => s.completedSessions), (
      old,
      value,
    ) {
      if (old != null &&
          value > old &&
          ModalRoute.of(context)?.isCurrent == true &&
          ref.read(pomodoroProvider).state == PomodoroState.idle) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(context.l10n.focusSessionSaved)));
      }
    });
    return Theme(
      data: theme,
      child: Scaffold(
        backgroundColor: context.sukoonColors.background,
        appBar: AppBar(title: Text(l10n.focusTitle), centerTitle: false),
        body: FutureBuilder<void>(
          future: controller.ready,
          builder: (context, snapshot) {
            if (snapshot.hasError) {
              return Center(child: Text(l10n.focusHistoryError));
            }
            if (snapshot.connectionState != ConnectionState.done)
              return const SizedBox.shrink();
            return SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 400),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          idle
                              ? l10n.focusDurationLabel
                              : paused
                              ? l10n.focusStatePaused
                              : l10n.focusStateFocusing,
                          style: theme.textTheme.titleMedium,
                        ),
                        FittedBox(
                          child: Directionality(
                            textDirection: TextDirection.ltr,
                            child: Text(
                              timer.timeDisplay,
                              style: theme.textTheme.displayLarge?.copyWith(
                                fontSize: 88,
                                fontWeight: FontWeight.w300,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                          ),
                        ),
                        if (idle)
                          Wrap(
                            alignment: WrapAlignment.center,
                            spacing: 8,
                            children:
                                ({
                                      15,
                                      25,
                                      45,
                                      50,
                                      timer.settings.focusMinutes,
                                    }.toList()..sort())
                                    .map(
                                      (m) => ChoiceChip(
                                        label: Text(
                                          l10n.commonMinutesSpaced(m),
                                        ),
                                        selected:
                                            timer.settings.focusMinutes == m,
                                        onSelected: (_) =>
                                            controller.updateSettings(
                                              timer.settings..focusMinutes = m,
                                            ),
                                      ),
                                    )
                                    .toList(),
                          ),
                        const SizedBox(height: 32),
                        SizedBox(
                          width: 220,
                          child: FilledButton(
                            onPressed: idle
                                ? controller.startFocus
                                : paused
                                ? controller.resume
                                : controller.pause,
                            child: Text(
                              idle
                                  ? l10n.focusStartButton
                                  : paused
                                  ? l10n.focusResumeButton
                                  : l10n.focusPauseButton,
                            ),
                          ),
                        ),
                        if (paused)
                          TextButton(
                            onPressed: controller.finish,
                            child: Text(l10n.focusFinishSession),
                          ),
                        if (idle) ...[
                          const SizedBox(height: 32),
                          Text(
                            l10n.focusTodaySummary(
                              timer.totalFocusMinutesToday,
                              timer.completedSessions,
                            ),
                          ),
                          TextButton(
                            onPressed: () => showModalBottomSheet(
                              context: context,
                              builder: (_) =>
                                  _FocusHistory(controller: controller),
                            ),
                            child: Text(l10n.focusHistoryButton),
                          ),
                        ],
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

class _FocusHistory extends StatefulWidget {
  const _FocusHistory({required this.controller});
  final PomodoroNotifier controller;
  @override
  State<_FocusHistory> createState() => _FocusHistoryState();
}

class _FocusHistoryState extends State<_FocusHistory> {
  DateTime day = DateTime.now();
  late Future<List<FocusSessionLog>> logs = load();
  Future<List<FocusSessionLog>> load() =>
      widget.controller.logsForDate(day.toIso8601String().split('T').first);
  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return SafeArea(
      child: Column(
        children: [
          ListTile(
            title: Text(l10n.focusHistoryTitle),
            subtitle: Text(
              MaterialLocalizations.of(context).formatMediumDate(day),
            ),
            trailing: IconButton(
              tooltip: l10n.focusChooseDayTooltip,
              icon: const Icon(Icons.calendar_today_outlined),
              onPressed: () async {
                final selected = await showDatePicker(
                  context: context,
                  initialDate: day,
                  firstDate: DateTime(1970),
                  lastDate: DateTime.now(),
                );
                if (mounted && selected != null)
                  setState(() {
                    day = selected;
                    logs = load();
                  });
              },
            ),
          ),
          Expanded(
            child: FutureBuilder<List<FocusSessionLog>>(
              future: logs,
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  return Center(child: Text(l10n.focusHistoryReadError));
                }
                if (snapshot.connectionState != ConnectionState.done)
                  return const SizedBox.shrink();
                final entries = snapshot.requireData.reversed
                    .where((e) => e.type == 'focus')
                    .toList();
                if (entries.isEmpty) {
                  return Center(child: Text(l10n.focusHistoryEmpty));
                }
                return ListView.builder(
                  itemCount: entries.length,
                  itemBuilder: (_, i) => ListTile(
                    title: Text(
                      TimeOfDay.fromDateTime(
                        entries[i].startTime,
                      ).format(context),
                    ),
                    trailing: Text(
                      l10n.commonMinutesSpaced(entries[i].durationMinutes),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
