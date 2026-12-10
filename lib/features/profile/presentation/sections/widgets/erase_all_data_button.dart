import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:tarkeez/core/constants/app_limits.dart';
import 'package:tarkeez/core/shared_files/buttons/primary_button.dart';
import 'package:tarkeez/core/shared_files/cubits/premium_cubit.dart';
import 'package:tarkeez/core/shared_files/snackbar/snack_bar_public_api.dart';
import 'package:tarkeez/core/shared_files/widgets/delete_dialog.dart';
import 'package:tarkeez/core/shared_files/widgets/go_premium_dialog.dart';
import 'package:tarkeez/core/sync/bloc/sync_bloc.dart';
import 'package:tarkeez/core/sync/sync_status.dart';
import 'package:tarkeez/core/theme/theme.dart';
import 'package:tarkeez/core/utils/container_design_utils.dart';
import 'package:tarkeez/core/utils/text_utils.dart';

class EraseAllDataButton extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isPremiumUser = context.select((PremiumCubit c) => c.isPremium);

    return BlocConsumer<SyncBloc, SyncState>(
      // Only the answer to an erase.
      listenWhen: (_, current) => switch (current.status.phase) {
        SyncPhase.resetDone ||
        SyncPhase.resetFailed ||
        SyncPhase.resetOffline => true,
        _ => false,
      },
      listener: (context, state) {
        switch (state.status.phase) {
          case SyncPhase.resetDone:
            showSuccessSnackBar(
              context,
              message: 'All your data has been erased. You can start fresh.',
            );
          case SyncPhase.resetOffline:
            showErrorSnackBar(
              context,
              message: 'No internet connection. Connect to the internet and try again.',
            );
          default:
            showErrorSnackBar(
              context,
              message: 'Could not confirm the erase. Please check your connection and try again.',
            );
        }
      },
      builder: (context, state) {
        final isErasing = state.status.phase == SyncPhase.resetting;

        return Container(
          padding: const .symmetric(
            horizontal: ContainerDesignUtils.padding,
            vertical: 6,
          ),
          decoration: BoxDecoration(
            color: scheme.onSurface,
            borderRadius: ContainerDesignUtils.allRadius,
          ),
          child: Row(
            crossAxisAlignment: .center,
            mainAxisAlignment: .spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Erase all data, and start fresh.',
                  style: TextUtils.paragraphBold(context),
                ),
              ),
              Column(
                mainAxisAlignment: .center,
                children: [
                  PrimaryButton(
                    title: 'Erase all',
                    width: 108,
                    enable: !isErasing,
                    isLoading: isErasing,
                    backgroundColorRight: scheme.error,
                    backgroundColorLeft: AppTheme.errorBright,
                    onPressed: () {
                      if (!isPremiumUser) {
                        showDialog(
                          context: context,
                          builder: (_) => GoPremiumDialog(
                            message: eraseAllDataLockedMessage,
                          ),
                        );
                        return;
                      }

                      final syncBloc = context.read<SyncBloc>();
                      showDialog(
                        context: context,
                        builder: (dialogContext) => DeleteDialog(
                          message:
                              'This will permanently delete all your Tarkeez data, including projects, sessions, and stats.\n\n'
                              'If you have a Premium subscription, it will remain active, so you can start fresh as a Premium member.',
                          onDeleteTap: () {
                            dialogContext.pop();
                            syncBloc.add(const HistoryResetRequested());
                          },
                        ),
                      );
                    },
                  ),
                ],
              ),
            ],
          ),
        );
      },
    );
  }
}
