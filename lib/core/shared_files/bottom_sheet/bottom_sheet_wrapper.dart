import 'package:tarkeez/core/shared_files/bottom_sheet/bottom_sheet_close_button.dart';
import 'package:tarkeez/core/shared_files/bottom_sheet/bottom_sheet_drag_handle.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarkeez/core/utils/container_design_utils.dart';

class BottomSheetWrapper extends StatelessWidget {
  const new({super.key, required this.contents, this.bottomMargin = 16});

  final List<Widget> contents;
  final double bottomMargin;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Stack(
      clipBehavior: .none,
      children: [
        Container(
          padding: const .symmetric(horizontal: 24),
          decoration: BoxDecoration(
            color: scheme.surface,
            borderRadius: ContainerDesignUtils.topRadius,
          ),
          child: Column(
            mainAxisSize: .min,
            children: [
              // Drag handle
              const SizedBox(height: 16),
              const BottomSheetDragHandle(),
              const SizedBox(height: 16),
              ...contents,
              SizedBox(
                height: bottomMargin + MediaQuery.paddingOf(context).bottom,
              ),
            ],
          ),
        ),
        // Close button
        const BottomSheetCloseButton(),
      ],
    );
  }
}
