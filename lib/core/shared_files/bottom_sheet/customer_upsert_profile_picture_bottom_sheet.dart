import 'package:tarkeez/core/shared_files/bottom_sheet/bottom_sheet_title_tile.dart';
import 'package:tarkeez/core/shared_files/bottom_sheet/bottom_sheet_wrapper.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarkeez/core/constants/asset_paths.dart';

class CustomerUpsertProfilePictureBottomSheet extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomSheetWrapper(
      contents: [
        BottomSheetTitleTile(
          title: 'Image selected',
          iconPath: AssetPaths.gitBranch,
        ),
        const SizedBox(height: 24),

        const SizedBox(height: 16),
      ],
    );
  }
}
