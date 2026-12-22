import 'package:flutter_svg/svg.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tarkeez/core/constants/asset_paths.dart';
import 'package:tarkeez/core/shared_files/cubits/navigation_cubit.dart';
import 'package:tarkeez/features/settings/presentation/settings_bottom_sheet.dart';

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
    final count = _tabs.length;
    final scheme = Theme.of(context).colorScheme;
    final selectedIndex = context.watch<NavigationCubit>().currentIndex;

    return Material(
      color: scheme.onSurface,
      borderRadius: .circular(100),
      clipBehavior: .antiAlias,
      child: Padding(
        padding: const .symmetric(horizontal: 16, vertical: 8),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final segmentWidth = constraints.maxWidth / count;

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
                      color: scheme.surface,
                      borderRadius: .circular(100),
                    ),
                  ),
                ),
                Row(
                  children: [
                    for (var index = 0; index < _tabs.length; index++)
                      Expanded(
                        child: MouseRegion(
                          cursor: SystemMouseCursors.click,
                          child: GestureDetector(
                            behavior: .opaque,
                            onTap: () {
                              if (index == 2) {
                                showModalBottomSheet(
                                  context: context,
                                  isScrollControlled: true,
                                  useSafeArea: true,
                                  builder: (context) =>
                                      const SettingsBottomSheet(),
                                );
                                return;
                              }

                              context.read<NavigationCubit>().navigateTo(
                                NavigationTab.values[index],
                              );
                            },
                            child: _Label(
                              iconPath: _tabs[index],
                              active: index == selectedIndex,
                              activeColor: scheme.primary,
                              inactiveColor: scheme.onTertiary.withValues(
                                alpha: .9,
                              ),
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
      height: 48,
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
                width: 26,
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
