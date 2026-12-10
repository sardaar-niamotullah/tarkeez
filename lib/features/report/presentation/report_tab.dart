import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tailwind_breakpoints/tailwind_breakpoints.dart';
import 'package:tarkeez/core/shared_files/buttons/go_premium_button.dart';
import 'package:tarkeez/core/shared_files/cubits/premium_cubit.dart';
import 'package:tarkeez/core/shared_files/widgets/floating_action_button_wrapper.dart';
import 'package:tarkeez/core/utils/max_width_box.dart';
import 'package:tarkeez/core/utils/primary_page_margin.dart';
import 'package:tarkeez/features/report/presentation/sections/projects_pie_chart_section.dart';
import 'package:tarkeez/features/report/presentation/sections/report_filter_tile.dart';
import 'package:tarkeez/core/shared_files/widgets/hero_image_background_layer.dart';
import 'package:tarkeez/core/shared_files/widgets/action_page_icon.dart';
import 'package:tarkeez/core/shared_files/widgets/custom_app_bar.dart';
import 'package:tarkeez/core/utils/container_design_utils.dart';
import 'package:tarkeez/core/constants/asset_paths.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarkeez/features/report/presentation/sections/timeline_section.dart';

class ReportTab extends StatelessWidget {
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
              CustomAppBar(
                title: 'Reports',
                isBackButtonEnabled: false,
                actions: [ActionPageIcon(iconPath: AssetPaths.pieChart)],
              ),
              Expanded(
                child: Container(
                  clipBehavior: .hardEdge,
                  decoration: BoxDecoration(
                    color: scheme.surface,
                    borderRadius: ContainerDesignUtils.topRadius,
                  ),
                  child: CustomScrollView(
                    slivers: [
                      //––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––
                      // Filter
                      //––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––
                      if (context.md)
                        SliverToBoxAdapter(child: const SizedBox(height: 16)),
                      const ReportFilterTile(),

                      SliverList.list(
                        children: [
                          MaxWidthBox(
                            child: PrimaryPageMargin(
                              child: Column(
                                crossAxisAlignment: .start,
                                children: [
                                  //––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––
                                  // Timeline section
                                  //––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––
                                  const SizedBox(height: 16),
                                  const TimelineSection(),
                                  const SizedBox(height: 16),
                                  //––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––
                                  // Pie chart part
                                  //––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––––
                                  const ProjectsPieChartSection(),
                                  const SizedBox(height: 64),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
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
