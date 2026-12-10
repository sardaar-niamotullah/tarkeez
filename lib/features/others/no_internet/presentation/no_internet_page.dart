import 'package:material_ui/material_ui.dart';
import 'package:tarkeez/core/shared_files/widgets/stand_alone_page_outer_structure.dart';
import 'package:tarkeez/core/utils/text_utils.dart';

class NoInternetPage extends StatelessWidget {
  const new({super.key, required this.title, required this.actions});

  final String title;
  final List<Widget> actions;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;

    return StandAlonePageOuterStructure(
      title: title,
      actions: actions,
      content: Center(
        child: Padding(
          padding: const .symmetric(horizontal: 16),
          child: Column(
            mainAxisSize: .min,
            children: [
              Container(
                padding: const .all(12),
                decoration: BoxDecoration(
                  color: scheme.errorContainer.withValues(alpha: 0.3),
                  shape: .circle,
                ),
                child: Icon(
                  Icons.wifi_off_rounded,
                  size: 44,
                  color: scheme.error,
                ),
              ),
              const SizedBox(height: 24),
              Text(
                'No Internet Connection',
                textAlign: TextAlign.center,
                style: TextUtils.title2(context),
              ),
              const SizedBox(height: 12),
              Text(
                'This page needs an internet connection.\nCheck your connection and try again.',
                textAlign: TextAlign.center,
                style: TextUtils.paragraph(context),
              ),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
    );
  }
}
