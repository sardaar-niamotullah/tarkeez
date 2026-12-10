import 'package:material_ui/material_ui.dart';
import 'package:tailwind_breakpoints/tailwind_breakpoints.dart';

class MaxWidthBox extends StatelessWidget {
  const new({super.key, required this.child, this.maxWidth = Breakpoints.lg});
  final Widget child;
  final double maxWidth;

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: .topCenter,
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: maxWidth),
        child: child,
      ),
    );
  }
}
