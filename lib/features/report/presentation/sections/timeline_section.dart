import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarkeez/core/shared_files/buttons/custom_dropdown_button.dart';
import 'package:tarkeez/core/shared_files/cubits/premium_cubit.dart';
import 'package:tarkeez/core/shared_files/cubits/user_preferences_cubit.dart';
import 'package:tarkeez/core/shared_files/enums/user_preference_enums.dart';
import 'package:tarkeez/core/utils/container_design_utils.dart';
import 'package:tarkeez/core/utils/duration_text_utils.dart';
import 'package:tarkeez/core/utils/text_utils.dart';
import 'package:tarkeez/features/daily_rollups/bloc/daily_rollup_bloc.dart';
import 'package:tarkeez/features/report/presentation/sections/report_bar_chart.dart';
import 'package:tarkeez/features/report/presentation/sections/report_line_chart.dart';

class TimelineSection extends StatefulWidget {
  const new({super.key});

  @override
  State<TimelineSection> createState() => _TimelineSectionState();
}

class _TimelineSectionState extends State<TimelineSection> {
  ChartType _selectedChartType = ChartType.bar;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final periodRange = context.select(
      (UserPreferencesCubit c) => c.state.reportPeriod,
    );
    final isPremiumUser = context.select((PremiumCubit c) => c.isPremium);
    return Column(
      crossAxisAlignment: .start,
      children: [
        Text('Timeline', style: TextUtils.title2(context)),
        const SizedBox(height: 8),
        Container(
          padding: .only(
            right: ContainerDesignUtils.padding,
            left: ContainerDesignUtils.halfPadding,
            top: ContainerDesignUtils.halfPadding,
            bottom: ContainerDesignUtils.halfPadding,
          ),
          decoration: BoxDecoration(
            color: scheme.onSurface,
            borderRadius: ContainerDesignUtils.topRadius,
          ),
          child: Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              CustomDropdownButton<ChartType>(
                buttonWidth: 130,
                items: ChartType.values,
                buttonColor: scheme.surface,
                initialValue: _selectedChartType,
                isLocked: (type) => type.isPremium && !isPremiumUser,
                labelBuilder: (type) => type.label,
                onChanged: (value) {
                  setState(() => _selectedChartType = value);
                },
              ),
              BlocBuilder<DailyRollupBloc, DailyRollupState>(
                builder: (context, state) {
                  final totalSeconds = state is DailyRollupLoaded
                      ? state.totalSecondsForPeriod(periodRange)
                      : 0;
                  return DurationTextUtils(
                    durationInSeconds: totalSeconds,
                    fontSizePrimary: 18,
                    fontSizeSeconday: 14,
                  );
                },
              ),
            ],
          ),
        ),
        switch (_selectedChartType) {
          ChartType.bar => const ReportBarChart(),
          ChartType.line => const ReportLineChart(),
        },
      ],
    );
  }
}
