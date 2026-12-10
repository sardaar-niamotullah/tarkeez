import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tailwind_breakpoints/tailwind_breakpoints.dart';
import 'package:tarkeez/core/shared_files/buttons/go_premium_button.dart';
import 'package:tarkeez/core/shared_files/cubits/premium_cubit.dart';
import 'package:tarkeez/core/shared_files/widgets/floating_action_button_wrapper.dart';
import 'package:tarkeez/core/shared_files/widgets/hero_image_background_layer.dart';
import 'package:tarkeez/core/utils/container_design_utils.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarkeez/core/utils/sliver_scroll_max_width_box.dart';
import 'package:tarkeez/features/home/presentation/sections/home_app_bar.dart';
import 'package:tarkeez/features/home/presentation/sections/home_bar_chart_section.dart';
import 'package:tarkeez/features/home/presentation/sections/recent_project_rollups_section.dart';
import 'package:tarkeez/features/sessions/presentation/session_log_interface.dart';

class HomeTab extends StatelessWidget {
  const new({super.key, required this.onMenuTap});

  final VoidCallback onMenuTap;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isPremiumUser = context.select((PremiumCubit c) => c.isPremium);
    return Stack(
      children: [
        const Positioned.fill(child: HeroImageBackgroundLayer()),
        Column(
          children: [
            HomeAppBar(onAppMenuTap: onMenuTap),
            // ──────────────────────────────────────────────
            // Homepage content
            // ──────────────────────────────────────────────
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    child: Container(
                      clipBehavior: .hardEdge,
                      padding: .symmetric(
                        horizontal: context.md
                            ? ContainerDesignUtils.padding
                            : 0,
                      ),
                      decoration: BoxDecoration(
                        color: context.md ? scheme.surface : scheme.onSurface,
                        borderRadius: ContainerDesignUtils.topRadius,
                      ),
                      child: SliverScrollMaxWidthBox(
                        slivers: [
                          SliverList.list(
                            children: [
                              SizedBox(
                                height: context.md
                                    ? ContainerDesignUtils.padding
                                    : 0,
                              ),
                              if (context.md) ...[
                                Row(
                                  children: [
                                    Expanded(
                                      child: const SessionLogInterface(),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: const HomeBarChartSection(),
                                    ),
                                  ],
                                ),
                              ] else ...[
                                const SessionLogInterface(),
                                const HomeBarChartSection(),
                              ],
                              // FakeClockText(),
                              const SizedBox(height: 16),
                              const RecentProjectRollupsSection(),
                              const SizedBox(height: 48),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
        if (!isPremiumUser)
          const FloatingActionButtonWrapper(actionButton: GoPremiumButton()),
      ],
    );
  }
}
