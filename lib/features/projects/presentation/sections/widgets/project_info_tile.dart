import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:tarkeez/core/constants/app_limits.dart';
import 'package:tarkeez/core/constants/project_colors.dart';
import 'package:tarkeez/core/constants/asset_paths.dart';
import 'package:tarkeez/core/shared_files/buttons/action_button.dart';
import 'package:tarkeez/core/shared_files/widgets/go_premium_dialog.dart';
import 'package:tarkeez/core/utils/container_design_utils.dart';
import 'package:tarkeez/core/utils/duration_text_utils.dart';
import 'package:tarkeez/core/utils/text_utils.dart';
import 'package:tarkeez/features/projects/data/models/project_model.dart';
import 'package:tarkeez/features/projects/presentation/sections/add_or_update_project_dialog.dart';
import 'package:tarkeez/features/projects/presentation/sections/widgets/project_delete_button.dart';

class ProjectInfoTile extends StatelessWidget {
  const new({
    super.key,
    this.project,
    this.durationInSeconds,
    required this.tileColor,
    this.isLocked = false,
  });

  final ProjectModel? project;
  final int? durationInSeconds;
  final Color tileColor;
  final bool isLocked;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final projectColors = ProjectColors.colors;

    final resolvedColor = project != null
        ? projectColors[project!.colorId]
        : scheme.onTertiary;

    return Container(
      padding: .symmetric(
        horizontal: ContainerDesignUtils.padding,
        vertical: ContainerDesignUtils.halfPadding,
      ),
      decoration: BoxDecoration(
        color: tileColor,
        borderRadius: ContainerDesignUtils.allRadius,
      ),
      child: Row(
        children: [
          Container(
            padding: .all(2),
            decoration: BoxDecoration(
              shape: .circle,
              color: resolvedColor.withValues(alpha: .5),
            ),
            child: Container(
              width: 28,
              height: 28,
              decoration: BoxDecoration(shape: .circle, color: resolvedColor),
              child: !isLocked
                  ? null
                  : Center(
                      child: SvgPicture.asset(
                        AssetPaths.lock,
                        height: 12,
                        colorFilter: .mode(scheme.onTertiary, .srcIn),
                      ),
                    ),
            ),
          ),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              project?.name ?? 'No project',
              style: TextUtils.paragraphBold(context),
              maxLines: 1,
              overflow: .ellipsis,
            ),
          ),
          if (durationInSeconds == null && project != null) ...[
            const SizedBox(width: 16),
            Row(
              children: [
                ActionButton(
                  iconPath: AssetPaths.editPen,
                  iconColor: scheme.primary,
                  backgroundColor: scheme.primary.withValues(alpha: .1),
                  onTap: () => showDialog(
                    context: context,
                    builder: (_) => isLocked
                        ? GoPremiumDialog(message: projectLimitMessage)
                        : AddOrUpdateProjectDialog(project: project),
                  ),
                ),
                const SizedBox(width: 6),
                ProjectDeleteButton(project: project!),
              ],
            ),
          ],
          if (durationInSeconds != null) ...[
            const SizedBox(width: 16),
            DurationTextUtils(durationInSeconds: durationInSeconds!),
          ],
        ],
      ),
    );
  }
}
