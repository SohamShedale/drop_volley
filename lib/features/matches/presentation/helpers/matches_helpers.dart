import 'package:drop_volley/app/theme/app_colors.dart';
import 'package:drop_volley/core/extensions/date_time_extension.dart';
import 'package:drop_volley/features/matches/domain/entities/match_entity.dart';
import 'package:drop_volley/features/matches/presentation/bloc/date_filter/date_selection_bloc.dart';
import 'package:drop_volley/features/matches/presentation/bloc/fixtures/fixtures_bloc.dart';
import 'package:drop_volley/generated/l10n/app_localizations.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

({String status, Color statusColor}) matchStatus({
  required AppLocalizations locale,
  required AppColors colors,
  required MatchEntity data,
}) {
  final hasEventStatus = data.eventStatus.isNotEmpty && data.eventStatus.length > 1;

  if (data.isLive) {
    final livePrefix = locale.live.toUpperCase();
    return (status: hasEventStatus ? '$livePrefix • ${data.eventStatus}' : livePrefix, statusColor: colors.primary);
  }

  if (hasEventStatus) {
    return (status: data.eventStatus, statusColor: colors.contentMuted);
  }

  final scheduled = (data.isScheduled && (data.scheduledTime?.isNotEmpty ?? false))
      ? data.scheduledTime!.to12HourFormat() ?? ''
      : '';

  return (status: scheduled, statusColor: colors.contentMuted);
}

Future<void> handleRefresh(BuildContext context) async {
  final date = context.read<DateSelectionBloc>().state.selectedDate;
  final fixtureBloc = context.read<FixturesBloc>();

  final stateFuture = fixtureBloc.stream.firstWhere(
    (state) => state is FixturesFetched || state is FixturesFetchedError,
  );

  fixtureBloc.add(FetchFixtures(dateTime: date));
  await stateFuture.timeout(const Duration(seconds: 10), onTimeout: () => fixtureBloc.state);
}
