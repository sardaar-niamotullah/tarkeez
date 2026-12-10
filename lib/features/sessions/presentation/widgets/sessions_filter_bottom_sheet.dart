import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tarkeez/core/constants/asset_paths.dart';
import 'package:tarkeez/core/shared_files/bottom_sheet/bottom_sheet_title_tile.dart';
import 'package:tarkeez/core/shared_files/bottom_sheet/bottom_sheet_wrapper.dart';
import 'package:tarkeez/core/shared_files/bottom_sheet/duration_filter_bottom_sheet_section.dart';
import 'package:tarkeez/core/shared_files/buttons/cancel_button.dart';
import 'package:tarkeez/core/shared_files/buttons/primary_button.dart';
import 'package:tarkeez/core/shared_files/cubits/premium_cubit.dart';
import 'package:tarkeez/core/shared_files/enums/user_preference_enums.dart';
import 'package:tarkeez/features/sessions/bloc/session_bloc.dart';

class SessionsFilterBottomSheet extends StatefulWidget {
  const new({super.key});

  @override
  State<SessionsFilterBottomSheet> createState() =>
      _SessionsFilterBottomSheetState();
}

class _SessionsFilterBottomSheetState extends State<SessionsFilterBottomSheet> {
  late PeriodRange _pending;

  @override
  void initState() {
    super.initState();
    _pending = context.read<SessionBloc>().period;
  }

  @override
  Widget build(BuildContext context) {
    final isPremiumUser = context.select((PremiumCubit c) => c.isPremium);

    return BottomSheetWrapper(
      contents: [
        BottomSheetTitleTile(
          title: 'Sessions filter',
          iconPath: AssetPaths.filter,
        ),
        const SizedBox(height: 16),
        DurationFilterBottomSheetSection(
          selected: _pending,
          onSelected: (period) {
            // Locked options already trigger GoPremiumDialog inside
            // FilterDurationSelectorButton and never reach here selectable.
            if (period.isPremium && !isPremiumUser) return;
            setState(() => _pending = period);
          },
        ),
        const SizedBox(height: 16),
        Row(
          children: [
            Expanded(child: CancelButton(onPressed: () => context.pop())),
            const SizedBox(width: 16),
            Expanded(
              child: PrimaryButton(
                title: 'Apply',
                onPressed: () {
                  context.read<SessionBloc>().add(
                    FetchSessionsForPeriodRequested(_pending),
                  );
                  context.pop();
                },
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
      ],
    );
  }
}
