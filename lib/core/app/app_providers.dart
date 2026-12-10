import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarkeez/core/app/dependency_injection.dart';
import 'package:tarkeez/core/services/review_service.dart';
import 'package:tarkeez/core/services/session_live_activity_service.dart';
import 'package:tarkeez/core/services/session_notification_service.dart';
import 'package:tarkeez/core/services/sound_service.dart';
import 'package:tarkeez/core/shared_files/cubits/app_update_cubit.dart';
import 'package:tarkeez/core/shared_files/cubits/navigation_cubit.dart';
import 'package:tarkeez/core/shared_files/cubits/premium_cubit.dart';
import 'package:tarkeez/core/shared_files/cubits/session_timer_cubit.dart';
import 'package:tarkeez/core/shared_files/cubits/user_preferences_cubit.dart';
import 'package:tarkeez/core/sync/bloc/sync_bloc.dart';
import 'package:tarkeez/features/auth/bloc/auth_bloc.dart';
import 'package:tarkeez/features/daily_rollups/bloc/daily_rollup_bloc.dart';
import 'package:tarkeez/features/project_rollups/bloc/project_rollup_bloc.dart';
import 'package:tarkeez/features/projects/bloc/project_bloc.dart';
import 'package:tarkeez/features/sessions/bloc/session_bloc.dart';
import 'package:tarkeez/features/subscription/cubit/subscription_cubit.dart';

class AppProviders extends StatelessWidget {
  const new({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => NavigationCubit()),
        BlocProvider(create: (_) => getIt<UserPreferencesCubit>()),
        BlocProvider(create: (_) => getIt<AuthBloc>()),
        BlocProvider(create: (_) => getIt<PremiumCubit>()),
        BlocProvider(create: (_) => getIt<SyncBloc>()),
        BlocProvider(create: (_) => getIt<ProjectBloc>()),
        BlocProvider(create: (_) => getIt<SessionBloc>()),
        BlocProvider(create: (_) => getIt<DailyRollupBloc>()),
        BlocProvider(create: (_) => getIt<ProjectRollupBloc>()),
        BlocProvider(create: (_) => getIt<AppUpdateCubit>()),
        BlocProvider(lazy: false, create: (_) => getIt<SubscriptionCubit>()),
        BlocProvider(
          create: (_) {
            final timer = SessionTimerCubit(
              getIt<SessionBloc>(),
              getIt<SoundService>(),
            );
            // Both keep themselves alive through their stream subscriptions
            // and clean up when the cubit closes. Each one does nothing on
            // the other platform: Android gets the notification, iOS the
            // Live Activity.
            SessionNotificationService(
              timer,
              getIt<UserPreferencesCubit>(),
              getIt<DailyRollupBloc>(),
            );
            SessionLiveActivityService(
              timer,
              getIt<UserPreferencesCubit>(),
              getIt<DailyRollupBloc>(),
            );
            return timer;
          },
        ),
      ],
      child: MultiBlocListener(
        listeners: [
          // A session was saved, failed to save, or deleted: re-read the stats.
          BlocListener<SessionBloc, SessionState>(
            listenWhen: (_, current) =>
                current is SessionFailure ||
                (current is SessionLoaded &&
                    (current.isEntered || current.isDeleted)),
            listener: (context, state) {
              final daily = context.read<DailyRollupBloc>();
              final projects = context.read<ProjectRollupBloc>();
              if (state is SessionLoaded && state.isDeleted) {
                // Another session may be running: reload only.
                daily.add(DailyRollupSynced());
                projects.add(ProjectRollupSynced());
              } else {
                // Entered, or failed to enter: the running part is now in
                // SQLite, so swap the live part for the saved rows.
                daily.add(DailyRollupLiveStopped());
                projects.add(ProjectRollupLiveStopped());

                if (state is SessionLoaded && state.isEntered) {
                  getIt<ReviewService>().onSessionSaved();
                }
              }
            },
          ),
          // Running session -> live stats. Stopping is handled by the
          // listener above, once the session is saved.
          BlocListener<SessionTimerCubit, SessionTimerState>(
            listenWhen: (_, current) => current.isRunning,
            listener: (context, timer) {
              final startedAt = timer.startedAt!;
              context.read<DailyRollupBloc>().add(
                DailyRollupLiveTicked(startedAt),
              );
              context.read<ProjectRollupBloc>().add(
                ProjectRollupLiveTicked(startedAt, timer.project?.id),
              );
            },
          ),
          // Premium end date changed (refund, or a new date from sync): put
          // premium-only settings back to the free defaults. Does nothing while premium.
          BlocListener<PremiumCubit, DateTime?>(
            listener: (context, _) =>
                context.read<UserPreferencesCubit>().resetPremiumSettings(),
          ),
        ],
        child: child,
      ),
    );
  }
}
