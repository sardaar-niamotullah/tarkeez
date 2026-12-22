import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:skeletonizer/skeletonizer.dart';
import 'package:tailwind_breakpoints/tailwind_breakpoints.dart';
import 'package:tarkeez/core/shared_files/buttons/go_premium_button.dart';
import 'package:tarkeez/core/shared_files/cubits/premium_cubit.dart';
import 'package:tarkeez/core/shared_files/widgets/floating_action_button_wrapper.dart';
import 'package:tarkeez/core/shared_files/widgets/hero_image_background_layer.dart';
import 'package:tarkeez/core/utils/container_design_utils.dart';
import 'package:tarkeez/core/utils/sliver_scroll_max_width_box.dart';
import 'package:tarkeez/core/utils/text_utils.dart';
import 'package:tarkeez/features/profile/presentation/sections/heatmap.dart';
import 'package:tarkeez/features/profile/presentation/sections/personal_bests_section.dart';
import 'package:tarkeez/features/profile/presentation/sections/profile_app_bar.dart';
import 'package:tarkeez/features/profile/presentation/sections/streaks.dart';
import 'package:tarkeez/features/profile/presentation/sections/widgets/erase_all_data_button.dart';
import 'package:tarkeez/features/profile/presentation/sections/widgets/sync_button.dart';
import 'package:tarkeez/features/report/presentation/sections/invested_times_section.dart';

class ProfileTab extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isPremiumUser = context.select((PremiumCubit c) => c.isPremium);

    return Stack(
      children: [
        const Positioned.fill(child: HeroImageBackgroundLayer()),
        SafeArea(
          bottom: false,
          child: Column(
            children: [
              const ProfileAppBar(),
              Expanded(
                child: Skeletonizer(
                  enabled: false,
                  child: Container(
                    clipBehavior: .hardEdge,
                    decoration: BoxDecoration(
                      color: scheme.surface,
                      borderRadius: ContainerDesignUtils.topRadius,
                    ),
                    child: Column(
                      children: [
                        Expanded(
                          child: SliverScrollMaxWidthBox(
                            slivers: [
                              SliverPadding(
                                padding: .symmetric(
                                  horizontal: !context.xl
                                      ? ContainerDesignUtils.padding
                                      : 0,
                                ),
                                sliver: SliverList.list(
                                  children: [
                                    const SizedBox(height: 16),
                                    if (!context.sm)
                                      Column(
                                        children: [
                                          const Streaks(),
                                          SizedBox(
                                            height:
                                                ContainerDesignUtils.padding,
                                          ),
                                          Heatmap(isLocked: !isPremiumUser),
                                        ],
                                      ),
                                    if (context.sm)
                                      Row(
                                        crossAxisAlignment: .start,
                                        children: [
                                          Expanded(flex: 2, child: Streaks()),
                                          SizedBox(
                                            width: ContainerDesignUtils.padding,
                                          ),
                                          Expanded(
                                            flex: 5,
                                            child: Heatmap(
                                              isLocked: !isPremiumUser,
                                            ),
                                          ),
                                        ],
                                      ),

                                    const SizedBox(height: 16),
                                    PersonalBestsSection(
                                      isLocked: !isPremiumUser,
                                    ),
                                    const SizedBox(height: 16),
                                    Text(
                                      'Invested times',
                                      style: TextUtils.title2(context),
                                    ),
                                    const SizedBox(height: 8),
                                    if (!context.lg)
                                      Column(
                                        crossAxisAlignment: .start,
                                        children: [
                                          InvestedTimesSection(
                                            isLocked: !isPremiumUser,
                                          ),
                                          SizedBox(
                                            height:
                                                ContainerDesignUtils.padding,
                                          ),
                                          const SyncButton(),
                                          SizedBox(
                                            height: ContainerDesignUtils
                                                .halfPadding,
                                          ),
                                          const EraseAllDataButton(),
                                        ],
                                      ),
                                    if (context.lg)
                                      Row(
                                        crossAxisAlignment: .start,
                                        children: [
                                          Expanded(
                                            flex: 3,
                                            child: InvestedTimesSection(
                                              isLocked: !isPremiumUser,
                                            ),
                                          ),
                                          SizedBox(
                                            width: ContainerDesignUtils.padding,
                                          ),
                                          Expanded(
                                            flex: 2,
                                            child: Column(
                                              children: [
                                                const SyncButton(),
                                                const SizedBox(height: 11),
                                                const EraseAllDataButton(),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    const SizedBox(height: 200),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        if (!isPremiumUser)
          const FloatingActionButtonWrapper(actionButton: GoPremiumButton()),
      ],
    );
  }
}
