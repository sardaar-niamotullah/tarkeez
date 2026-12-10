import 'package:material_ui/material_ui.dart';
import 'package:tarkeez/core/theme/theme.dart';

class PausePlayButton extends StatelessWidget {
  const new({
    super.key,
    required this.isRunning,
    required this.onTap,
    this.pauses = false,
  });

  final bool isRunning;
  final VoidCallback onTap;
  final bool pauses;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        customBorder: const CircleBorder(),
        mouseCursor: SystemMouseCursors.click,
        child: Ink(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 320),
            curve: Curves.easeOutCubic,
            height: 72,
            width: 72,
            // decoration: BoxDecoration(
            //   color: isRunning ? AppTheme.crimsonTab : scheme.primary,
            //   shape: .circle,
            // ),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: [
                  isRunning ? AppTheme.crimsonTab : scheme.primaryContainer,
                  isRunning ? AppTheme.error : scheme.primary,
                ],
                begin: .topLeft,
                end: .bottomRight,
              ),
              shape: BoxShape.circle,
            ),
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 280),
              switchInCurve: Curves.easeOutBack,
              switchOutCurve: Curves.easeIn,
              transitionBuilder: (child, animation) =>
                  ScaleTransition(scale: animation, child: child),
              child: Icon(
                // isRunning ? Icons.stop_rounded : Icons.play_arrow_rounded,
                isRunning
                    ? (pauses ? Icons.pause_rounded : Icons.stop_rounded)
                    : Icons.play_arrow_rounded,
                key: ValueKey(isRunning),
                color: Colors.white,
                size: isRunning ? 44 : 48,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
