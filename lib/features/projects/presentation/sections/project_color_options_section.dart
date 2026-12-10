import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tarkeez/core/constants/project_colors.dart';
import 'package:tarkeez/core/constants/asset_paths.dart';
import 'package:tarkeez/core/utils/container_design_utils.dart';
import 'package:tarkeez/core/utils/text_utils.dart';
import 'package:tarkeez/features/projects/presentation/sections/widgets/project_color_selection_box.dart';

class ProjectColorOptionsSection extends StatelessWidget {
  const new({
    super.key,
    required this.selectedColorId,
    required this.onColorSelected,
  });

  final int? selectedColorId;
  final ValueChanged<int> onColorSelected;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final colors = ProjectColors.colors;
    return Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          children: [
            SvgPicture.asset(
              AssetPaths.colorPalette,
              colorFilter: .mode(
                scheme.onTertiary.withValues(alpha: .9),
                .srcIn,
              ),
            ),
            const SizedBox(width: 6),
            Text('Select a color', style: TextUtils.title3(context)),
          ],
        ),
        const SizedBox(height: 12),
        Container(
          padding: const .all(ContainerDesignUtils.halfPadding),
          decoration: BoxDecoration(
            color: scheme.onSurface,
            borderRadius: ContainerDesignUtils.allRadius,
          ),
          child: Column(
            children: [
              GridView.count(
                shrinkWrap: true,
                crossAxisCount: 7,
                mainAxisSpacing: 4,
                crossAxisSpacing: 4,
                childAspectRatio: 1,
                physics: const NeverScrollableScrollPhysics(),
                children: [
                  for (int i = 0; i < colors.length; i++)
                    ProjectColorSelectionBox(
                      color: colors[i],
                      isSelected: i == selectedColorId,
                      onTap: () => onColorSelected(i),
                    ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}
