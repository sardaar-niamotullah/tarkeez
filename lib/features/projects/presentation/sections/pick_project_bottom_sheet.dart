import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tarkeez/core/constants/app_limits.dart';
import 'package:tarkeez/core/constants/asset_paths.dart';
import 'package:tarkeez/core/shared_files/bottom_sheet/bottom_sheet_wrapper.dart';
import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:tarkeez/core/shared_files/buttons/primary_button.dart';
import 'package:tarkeez/core/shared_files/buttons/primary_icon_button.dart';
import 'package:tarkeez/core/shared_files/cubits/navigation_cubit.dart';
import 'package:tarkeez/core/shared_files/cubits/premium_cubit.dart';
import 'package:tarkeez/core/utils/text_utils.dart';
import 'package:tarkeez/features/projects/bloc/project_bloc.dart';
import 'package:tarkeez/features/projects/data/models/project_model.dart';
import 'package:tarkeez/features/projects/presentation/sections/widgets/project_picker_tile.dart';

class ProjectSelectionResult {
  const new(this.project);

  final ProjectModel? project;
}

class PickProjectBottomSheet extends StatefulWidget {
  const new({super.key, this.selectedProject});

  final ProjectModel? selectedProject;

  @override
  State<PickProjectBottomSheet> createState() => _PickProjectBottomSheetState();
}

class _PickProjectBottomSheetState extends State<PickProjectBottomSheet> {
  int selectedIndex = 0;
  bool _initialized = false;

  @override
  Widget build(BuildContext context) {
    final isPremium = context.select((PremiumCubit c) => c.isPremium);

    return BlocBuilder<ProjectBloc, ProjectState>(
      builder: (context, state) {
        final all = state is ProjectLoaded ? state.projects : <ProjectModel>[];
        // Newest first. A free account can pick only the newest ones.
        final projects = isPremium ? all : all.take(freeProjectLimit).toList();

        // Seed selectedIndex from the currently selected project the first
        // time we have the project list, so the picker opens on the right item.
        if (!_initialized) {
          _initialized = true;
          if (widget.selectedProject != null) {
            final index = projects.indexWhere(
              (p) => p.id == widget.selectedProject!.id,
            );
            selectedIndex = index != -1 ? index : projects.length;
          } else {
            selectedIndex = projects.length;
          }
        }

        return BottomSheetWrapper(
          contents: [
            SizedBox(
              height: 180,
              child: CupertinoTheme(
                data: CupertinoThemeData(
                  textTheme: CupertinoTextThemeData(
                    pickerTextStyle: TextUtils.title1(context),
                  ),
                ),
                child: CupertinoPicker(
                  scrollController: FixedExtentScrollController(
                    initialItem: selectedIndex,
                  ),
                  looping: projects.length > 3,
                  itemExtent: 40,
                  onSelectedItemChanged: (index) {
                    setState(() {
                      selectedIndex = index;
                    });
                  },
                  children: List.generate(projects.length + 1, (index) {
                    if (index == projects.length) {
                      return ProjectPickerTile(index: index);
                    }
                    return ProjectPickerTile(
                      index: index,
                      project: projects[index],
                    );
                  }),
                ),
              ),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: PrimaryIconButton(
                    iconPath: AssetPaths.editPen,
                    onPressed: () {
                      context.pop();
                      context.read<NavigationCubit>().navigateTo(
                        NavigationTab.projects,
                      );
                    },
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: PrimaryButton(
                    title: 'Done',
                    onPressed: () {
                      final chosen = selectedIndex < projects.length
                          ? projects[selectedIndex]
                          : null;
                      context.pop(ProjectSelectionResult(chosen));
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
          ],
        );
      },
    );
  }
}
