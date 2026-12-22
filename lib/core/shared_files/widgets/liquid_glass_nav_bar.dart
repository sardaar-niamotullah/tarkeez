import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tailwind_breakpoints/tailwind_breakpoints.dart';
import 'package:tarkeez/core/constants/asset_paths.dart';
import 'package:tarkeez/core/shared_files/cubits/navigation_cubit.dart';
import 'package:tarkeez/core/shared_files/widgets/hero_image_background_layer.dart';
import 'package:tarkeez/core/theme/theme.dart';
import 'package:tarkeez/core/utils/container_design_utils.dart';

class LiquidGlassNavBar extends StatelessWidget {
  const new({super.key, required this.onMenuTap, required this.isMenuOpen});

  final VoidCallback onMenuTap;
  final bool isMenuOpen;

  static const List<String> _tabs = [
    AssetPaths.home,
    AssetPaths.pieChart,
    AssetPaths.projects,
    AssetPaths.user,
  ];

  @override
  Widget build(BuildContext context) {
    final tabs = [..._tabs, if (context.sm) AssetPaths.hamburger];
    final scheme = Theme.of(context).colorScheme;
    final tabIndex = context.watch<NavigationCubit>().currentIndex;
    final selectedIndex = isMenuOpen && context.sm ? 4 : tabIndex;

    return Material(
      color: scheme.primary,
      borderRadius: ContainerDesignUtils.allRadius,
      clipBehavior: .antiAlias,
      child: Stack(
        children: [
          const Positioned.fill(child: HeroImageBackgroundLayer()),
          Padding(
            padding: const .all(4),
            child: LayoutBuilder(
              builder: (context, constraints) {
                final segmentWidth = constraints.maxWidth / tabs.length;

                return Stack(
                  children: [
                    AnimatedPositioned(
                      duration: const Duration(milliseconds: 200),
                      curve: Curves.easeInOut,
                      left: segmentWidth * selectedIndex,
                      top: 0,
                      bottom: 0,
                      width: segmentWidth,
                      child: Container(
                        decoration: BoxDecoration(
                          color: scheme.onSurface.withValues(alpha: .975),
                          borderRadius: ContainerDesignUtils.allRadius,
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        for (var index = 0; index < tabs.length; index++)
                          Expanded(
                            child: MouseRegion(
                              cursor: SystemMouseCursors.click,
                              child: GestureDetector(
                                behavior: .opaque,
                                onTap: () {
                                  if (index == 4) {
                                    onMenuTap();
                                    return;
                                  }

                                  context.read<NavigationCubit>().navigateTo(
                                    NavigationTab.values[index],
                                  );
                                },
                                child: _Label(
                                  iconPath: tabs[index],
                                  active: index == selectedIndex,
                                  activeColor: scheme.primary,
                                  inactiveColor: AppTheme.white,
                                ),
                              ),
                            ),
                          ),
                      ],
                    ),
                  ],
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _Label extends StatelessWidget {
  const _Label({
    required this.iconPath,
    required this.active,
    required this.activeColor,
    required this.inactiveColor,
  });

  final String iconPath;
  final bool active;
  final Color activeColor;
  final Color inactiveColor;

  @override
  Widget build(BuildContext context) {
    final targetColor = active ? activeColor : inactiveColor;

    return SizedBox(
      height: 42,
      width: .infinity,
      child: Center(
        child: AnimatedScale(
          scale: active ? 1.05 : 1.0,
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeOutBack,
          child: TweenAnimationBuilder<Color?>(
            tween: ColorTween(end: targetColor),
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
            builder: (context, color, child) {
              return SvgPicture.asset(
                iconPath,
                height: 26,
                colorFilter: ColorFilter.mode(color ?? targetColor, .srcIn),
              );
            },
          ),
        ),
      ),
    );
  }
}
