import 'package:material_ui/material_ui.dart';
import 'package:tarkeez/core/utils/container_design_utils.dart';
import 'package:tarkeez/core/utils/text_utils.dart';
import 'package:tarkeez/features/profile/presentation/sections/widgets/heatmap_point.dart';

class HeatmapTitleAndGuideTile extends StatelessWidget {
  const HeatmapTitleAndGuideTile({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Row(
      mainAxisAlignment: .spaceBetween,
      crossAxisAlignment: .end,
      children: [
        Text('Heatmap', style: TextUtils.title2(context)),
        Container(
          padding: .symmetric(vertical: 2, horizontal: 8),
          decoration: BoxDecoration(
            color: scheme.onSurface,
            borderRadius: ContainerDesignUtils.allRadius,
          ),
          child: Row(
            children: [
              Text(
                'Less',
                style: TextUtils.paragraphSmall(context).copyWith(fontSize: 10),
              ),
              SizedBox(width: 4),
              HeatmapPoint(seconds: 0),
              HeatmapPoint(seconds: 60 * 30),
              HeatmapPoint(seconds: 60 * 60 * 2),
              HeatmapPoint(seconds: 60 * 60 * 5),
              HeatmapPoint(seconds: 60 * 60 * 10),
              SizedBox(width: 4),
              Text(
                'More',
                style: TextUtils.paragraphSmall(context).copyWith(fontSize: 10),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
