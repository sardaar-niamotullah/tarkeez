import 'package:material_ui/material_ui.dart';
import 'package:tailwind_breakpoints/tailwind_breakpoints.dart';

class FloatingActionButtonWrapper extends StatelessWidget {
  const new({super.key, required this.actionButton});

  final Widget actionButton;

  @override
  Widget build(BuildContext context) {
    final isMobile = {
      TargetPlatform.android,
      TargetPlatform.iOS,
    }.contains(Theme.of(context).platform);

    return Positioned.fill(
      child: Align(
        alignment: .bottomCenter,
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: Breakpoints.lg),
          child: Align(
            alignment: .bottomRight,
            child: Padding(
              padding: .only(
                right: 16,
                bottom: context.md
                    ? isMobile
                          ? MediaQuery.paddingOf(context).bottom + 32
                          : 32
                    : isMobile
                    ? MediaQuery.paddingOf(context).bottom + 80
                    : 92,
              ),
              child: actionButton,
            ),
          ),
        ),
      ),
    );
  }
}
