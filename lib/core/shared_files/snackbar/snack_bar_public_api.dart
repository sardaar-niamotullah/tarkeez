import 'package:tarkeez/core/shared_files/snackbar/snack_bar_overlay_initializer.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tarkeez/core/constants/asset_paths.dart';
import 'package:tarkeez/core/theme/theme.dart';

// ──────────────────────────────────────────────
// Public API
// ──────────────────────────────────────────────
void showSuccessSnackBar(BuildContext context, {required String message}) {
  snackBarOverlayInitializer(
    context,
    title: 'Success',
    message: message,
    iconPath: AssetPaths.doneBold,
    backgroundColor: Theme.of(context).colorScheme.primary,
    backgroundColorBright: Theme.of(context).colorScheme.primaryContainer,
    textColor: AppTheme.white,
    iconColor: AppTheme.white,
  );
}

void showWarningSnackBar(BuildContext context, {required String message}) {
  snackBarOverlayInitializer(
    context,
    title: 'Warning',
    message: message,
    iconPath: AssetPaths.exclamation,
    backgroundColor: Theme.of(context).colorScheme.secondary,
    backgroundColorBright: Theme.of(context).colorScheme.secondaryContainer,
    textColor: AppTheme.black,
    iconColor: AppTheme.black,
  );
}

void showErrorSnackBar(BuildContext context, {required String message}) {
  snackBarOverlayInitializer(
    context,
    title: 'Error',
    message: message,
    iconPath: AssetPaths.exclamation,
    backgroundColor: AppTheme.error,
    backgroundColorBright: AppTheme.errorBright,
    textColor: AppTheme.white,
    iconColor: AppTheme.white,
  );
}

void showInfoSnackBar(
  BuildContext context, {
  required String iconPath,
  required String message,
  Color? iconColor,
}) {
  snackBarOverlayInitializer(
    context,
    message: message,
    iconPath: iconPath,
    backgroundColor: Theme.of(context).colorScheme.onTertiary,
    backgroundColorBright: Theme.of(context).colorScheme.onTertiary,
    textColor: Theme.of(context).colorScheme.tertiary,
    iconColor: iconColor ?? Theme.of(context).colorScheme.tertiary,
  );
}
