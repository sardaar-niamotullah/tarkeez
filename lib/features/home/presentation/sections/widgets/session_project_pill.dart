import 'package:material_ui/material_ui.dart';
import 'package:tarkeez/core/constants/project_colors.dart';
import 'package:tarkeez/core/theme/theme.dart';
import 'package:tarkeez/core/utils/container_design_utils.dart';
import 'package:tarkeez/core/utils/text_utils.dart';
import 'package:tarkeez/features/projects/data/models/project_model.dart';

class SessionProjectPill extends StatelessWidget {
  const new({
    super.key,
    this.project,
    this.width = 116,
    this.alignment = .center,
  });
  final ProjectModel? project;
  final double width;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final projectColors = ProjectColors.colors;

    final resolvedColor = project != null
        ? projectColors[project!.colorId]
        : scheme.onTertiary;

    return Container(
      width: width,
      padding: .symmetric(
        horizontal: ContainerDesignUtils.halfPadding,
        vertical: 2,
      ),
      decoration: BoxDecoration(
        color: resolvedColor,
        borderRadius: ContainerDesignUtils.allQuarterRadius,
      ),
      child: Align(
        alignment: alignment,
        child: Text(
          project?.name ?? 'No project',
          style: TextUtils.paragraphBold(
            context,
            color: project != null ? AppTheme.white : scheme.tertiary,
          ),
          maxLines: 1,
          overflow: .ellipsis,
        ),
      ),
    );
  }
}
