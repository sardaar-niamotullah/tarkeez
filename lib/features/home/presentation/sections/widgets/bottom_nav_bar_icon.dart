import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/svg.dart';

class BottomNavBarIcon extends StatelessWidget {
  const new({
    super.key,
    required this.iconPath,
    required this.isActive,
    this.size = 24,
  });
  
  final String iconPath;
  final bool isActive;
  final double size;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SvgPicture.asset(
      iconPath,
      width: size,
      height: size,
      colorFilter: .mode(
        isActive ? scheme.primary : scheme.onTertiary.withValues(alpha: .75),
        .srcIn,
      ),
    );
  }
}
