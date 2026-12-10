import 'package:flutter_svg/svg.dart';
import 'package:tarkeez/core/app/dependency_injection.dart';
import 'package:tarkeez/core/constants/asset_paths.dart';
import 'package:tarkeez/core/services/review_service.dart';
import 'package:tarkeez/core/shared_files/buttons/primary_button.dart';
import 'package:tarkeez/core/shared_files/widgets/action_page_icon.dart';
import 'package:tarkeez/core/shared_files/widgets/stand_alone_page_outer_structure.dart';
import 'package:tarkeez/core/theme/theme.dart';
import 'package:tarkeez/core/utils/container_design_utils.dart';
import 'package:tarkeez/core/utils/sliver_scroll_max_width_box.dart';
import 'package:tarkeez/core/utils/text_utils.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class FeedbackPage extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    return StandAlonePageOuterStructure(
      title: 'Error report',
      actions: [ActionPageIcon(iconPath: AssetPaths.bugMagnifer)],
      isLoading: false,
      content: SliverScrollMaxWidthBox(
        slivers: [
          SliverList.list(
            children: [
              const SizedBox(height: 16),
              errorReportSection(context),
              const SizedBox(height: 16),
              reviewSection(context),
              const SizedBox(height: 24),
            ],
          ),
        ],
      ),
    );
  }

  Widget errorReportSection(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    return Container(
      padding: .all(ContainerDesignUtils.padding),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: .topLeft,
          end: .bottomRight,
          colors: [
            scheme.error.withValues(alpha: .1),
            AppTheme.crimsonTab.withValues(alpha: .1),
          ],
        ),
        borderRadius: ContainerDesignUtils.allRadius,
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            'Report an issue',
            style: TextUtils.title1(context, color: scheme.error),
          ),
          const SizedBox(height: 12),
          Text(
            'Your feedback matters to us. Whether it\'s a bug you\'ve noticed or an idea for improvement, your valuable feedback can help us understand what\'s working well and what needs to be improved.',
            style: TextUtils.paragraph(context),
          ),
          const SizedBox(height: 8),
          Text(
            'Please use the form below to describe the issue you encountered.',
            style: TextUtils.paragraph(context),
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            title: 'Report link',
            iconPath: AssetPaths.document,
            backgroundColorRight: scheme.error,
            backgroundColorLeft: AppTheme.red,
            onPressed: () async {
              await launchUrl(
                Uri.parse(
                  'https://docs.google.com/forms/d/e/1FAIpQLSfSFyEJTD_FHZfH6if_CaFGhefO3HgiZ5he9QaVm038oeUSNQ/viewform?usp=publish-editor',
                ),
                mode: .externalApplication,
              );
            },
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }

  Widget reviewSection(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isAndroid = Theme.of(context).platform == TargetPlatform.android;
    final String storeName = isAndroid ? 'Play Store' : 'App Store';
    final String reviewUrl = isAndroid
        ? 'https://play.google.com/store/apps/details?id=dev.sardaar.tarkeez&reviewId=0'
        : 'https://apps.apple.com/app/idSomeID';
    return Container(
      padding: .all(ContainerDesignUtils.padding),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: .topLeft,
          end: .bottomRight,
          colors: [
            AppTheme.lightningGold.withValues(alpha: .1),
            AppTheme.fireTone.withValues(alpha: .1),
          ],
        ),
        borderRadius: ContainerDesignUtils.allRadius,
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            'Enjoying your experience?',
            style: TextUtils.title1(context, color: scheme.primary),
          ),
          const SizedBox(height: 16),
          Text(
            'We\'d really appreciate it if you could leave us a 5-star review on the $storeName.',
            style: TextUtils.paragraph(context),
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              SizedBox(
                height: 36,
                child: ListView.builder(
                  itemCount: 5,
                  shrinkWrap: true,
                  scrollDirection: .horizontal,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, i) => SvgPicture.asset(
                    AssetPaths.starBold,
                    colorFilter: .mode(AppTheme.trophyGold, .srcIn),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 24),
          PrimaryButton(
            title: 'Review link',
            onPressed: () async {
              await getIt<ReviewService>().markReviewed();
              await launchUrl(Uri.parse(reviewUrl), mode: .externalApplication);
            },
            backgroundColorRight: AppTheme.fireTone,
            backgroundColorLeft: AppTheme.secondary,
          ),
          const SizedBox(height: 8),
        ],
      ),
    );
  }
}
