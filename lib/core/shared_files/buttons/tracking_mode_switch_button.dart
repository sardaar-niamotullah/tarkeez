import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:tarkeez/core/constants/app_limits.dart';
import 'package:tarkeez/core/constants/asset_paths.dart';
import 'package:tarkeez/core/shared_files/cubits/premium_cubit.dart';
import 'package:tarkeez/core/shared_files/cubits/session_timer_cubit.dart';
import 'package:tarkeez/core/shared_files/cubits/user_preferences_cubit.dart';
import 'package:tarkeez/core/shared_files/enums/user_preference_enums.dart';
import 'package:tarkeez/core/shared_files/widgets/go_premium_dialog.dart';
import 'package:tarkeez/core/utils/container_design_utils.dart';
import 'package:tarkeez/core/utils/text_utils.dart';

class TrackingModeSwitchButton extends StatelessWidget {
  const new({super.key});

  static const List<TrackingMode> _options = TrackingMode.values;

  @override
  Widget build(BuildContext context) {
    final isPremiumUser = context.select((PremiumCubit c) => c.isPremium);
    final mode = context.select(
      (UserPreferencesCubit c) => c.state.trackingMode,
    );
    final count = _options.length;
    final scheme = Theme.of(context).colorScheme;
    final selectedIndex = _options.indexOf(mode);

    return SizedBox(
      width: 208,
      child: Container(
        decoration: BoxDecoration(
          color: scheme.onSurface,
          borderRadius: ContainerDesignUtils.allRadius,
        ),
        padding: const .symmetric(horizontal: 8, vertical: 3),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final segmentWidth = constraints.maxWidth / count;

            return Stack(
              children: [
                AnimatedPositioned(
                  duration: const Duration(milliseconds: 150),
                  curve: Curves.easeInOut,
                  left: segmentWidth * selectedIndex,
                  top: 0,
                  bottom: 0,
                  width: segmentWidth,
                  child: Container(
                    decoration: BoxDecoration(
                      color: scheme.surface,
                      borderRadius: ContainerDesignUtils.allRadius,
                    ),
                  ),
                ),
                Row(
                  children: [
                    for (final option in _options)
                      Expanded(
                        child: MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: GestureDetector(
                            behavior: HitTestBehavior.opaque,
                            onTap: () {
                              if (option.isPremium && !isPremiumUser) {
                                showDialog<void>(
                                  context: context,
                                  builder: (_) => const GoPremiumDialog(
                                    message: pomodoroLockedMessage,
                                  ),
                                );
                                return;
                              }
                              // Tapping the active option must not stop a running session.
                              if (option == mode) return;
                              // Stop and save the current session before switching modes.
                              context.read<SessionTimerCubit>().reset();
                              context
                                  .read<UserPreferencesCubit>()
                                  .setTrackingMode(option);
                            },

                            child: _Label(
                              context: context,
                              text: option.label,
                              active: option == mode,
                              isLocked: option.isPremium && !isPremiumUser,
                              activeColor: scheme.primary,
                              inactiveColor: scheme.onTertiary.withValues(
                                alpha: .9,
                              ),
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const new({
    required this.text,
    required this.active,
    required this.activeColor,
    required this.inactiveColor,
    required this.context,
    required this.isLocked,
  });

  final String text;
  final bool active, isLocked;
  final Color activeColor;
  final Color inactiveColor;
  final BuildContext context;

  @override
  Widget build(BuildContext ctx) {
    final targetColor = active ? activeColor : inactiveColor;

    return Padding(
      padding: const .symmetric(vertical: 5, horizontal: 12),
      child: AnimatedDefaultTextStyle(
        duration: const Duration(milliseconds: 150),
        style: TextUtils.paragraphSmallBold(context, color: targetColor),
        child: Row(
          mainAxisAlignment: .center,
          children: [
            Text(text, textAlign: .center, overflow: .ellipsis),
            if (isLocked) ...[
              const SizedBox(width: 6),
              Transform.translate(
                offset: Offset(0, -1),
                child: SvgPicture.asset(
                  height: 10,
                  width: 10,
                  AssetPaths.lock,
                  colorFilter: .mode(
                    Theme.of(context).colorScheme.onTertiary,
                    .srcIn,
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
