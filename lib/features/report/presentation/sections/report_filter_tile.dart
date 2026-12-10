import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tailwind_breakpoints/tailwind_breakpoints.dart';
import 'package:tarkeez/core/constants/asset_paths.dart';
import 'package:tarkeez/core/shared_files/buttons/custom_icon_button.dart';
import 'package:tarkeez/core/shared_files/cubits/user_preferences_cubit.dart';
import 'package:tarkeez/core/shared_files/enums/user_preference_enums.dart';
import 'package:tarkeez/core/utils/container_design_utils.dart';
import 'package:tarkeez/core/utils/max_width_box.dart';
import 'package:tarkeez/core/utils/text_utils.dart';
import 'package:tarkeez/features/report/presentation/sections/report_filter_bottom_sheet.dart';

class ReportFilterTile extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return SliverAppBar(
      pinned: false,
      floating: true,
      automaticallyImplyLeading: false,
      automaticallyImplyActions: false,
      backgroundColor: scheme.surface,
      surfaceTintColor: Colors.transparent,
      shadowColor: Colors.transparent,
      toolbarHeight: 47,
      expandedHeight: 47,
      flexibleSpace: FlexibleSpaceBar(
        background: MaxWidthBox(
          maxWidth: Breakpoints.lg,
          child: Container(
            margin: .symmetric(
              horizontal: context.md ? ContainerDesignUtils.margin : 0,
            ),
            padding: const .only(left: 16, right: 10, top: 8, bottom: 8),
            decoration: BoxDecoration(
              color: scheme.onSurface,
              borderRadius: context.md ? ContainerDesignUtils.allRadius : null,
            ),
            child: Align(
              alignment: .center,
              child: Row(
                crossAxisAlignment: .center,
                mainAxisAlignment: .spaceBetween,
                children: [
                  BlocSelector<
                    UserPreferencesCubit,
                    UserPreferencesState,
                    PeriodRange
                  >(
                    selector: (preferences) => preferences.reportPeriod,
                    builder: (context, period) => Text(
                      period.label,
                      style: TextUtils.paragraphBold(context),
                    ),
                  ),
                  Row(
                    children: [
                      CustomIconButton(
                        iconPath: AssetPaths.filter,
                        onTap: () => showModalBottomSheet(
                          context: context,
                          builder: (_) => const ReportFilterBottomSheet(),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
