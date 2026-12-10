import 'package:material_ui/material_ui.dart';
import 'package:tailwind_breakpoints/tailwind_breakpoints.dart';
import 'package:tarkeez/core/constants/asset_paths.dart';
import 'package:tarkeez/core/utils/text_utils.dart';
import 'package:tarkeez/features/subscription/presentation/sections/widgets/perk_tile.dart';

class PremiumPerksSection extends StatelessWidget {
  const new({super.key, required this.iconColor});

  final Color iconColor;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return SliverPadding(
      padding: .only(top: context.md ? 24 : 16, bottom: 8),
      sliver: SliverList.list(
        children: [
          Text(
            'Your premium membership unlocks these exclusive features',
            style: TextUtils.paragraph(context, color: scheme.onTertiary),
          ),
          const SizedBox(height: 16),
          PerkTile(
            title: 'Unlimited projects',
            subTitle: 'Break past the 2-project limit and manage everything at once, freely.',
            iconPath: AssetPaths.projects,
            iconColor: iconColor,
          ),
          PerkTile(
            title: 'Advanced insights',
            subTitle: 'Unlock heatmaps, personal bests, invested times and other advanced insights',
            iconPath: AssetPaths.graphUp,
            iconColor: iconColor,
          ),
          PerkTile(
            title: 'Extended date filters',
            subTitle: 'Unlock more ranges in report filter, from last month to all time.',
            iconPath: AssetPaths.filter,
            iconColor: iconColor,
          ),
          PerkTile(
            title: 'Theme colors',
            subTitle: 'Personalize your app with a curated set of premium color themes.',
            iconPath: AssetPaths.colorPalette,
            iconColor: iconColor,
          ),
          PerkTile(
            title: 'Fresh start anytime',
            subTitle: 'Clear all your data and start fresh, your premium status stays intact.',
            iconPath: AssetPaths.delete,
            iconColor: iconColor,
          ),
        ],
      ),
    );
  }
}
