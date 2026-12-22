import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:tailwind_breakpoints/tailwind_breakpoints.dart';
import 'package:tarkeez/core/constants/app_limits.dart';
import 'package:tarkeez/core/shared_files/cubits/navigation_cubit.dart';
import 'package:tarkeez/core/shared_files/snackbar/snack_bar_public_api.dart';
import 'package:tarkeez/core/shared_files/widgets/liquid_glass_nav_bar.dart';
import 'package:tarkeez/core/shared_files/widgets/main_navigation_rail.dart';
import 'package:tarkeez/features/home/presentation/home_tab.dart';
import 'package:tarkeez/features/home/presentation/sections/app_drawer.dart';
import 'package:tarkeez/features/profile/presentation/profile_tab.dart';
import 'package:tarkeez/features/projects/bloc/project_bloc.dart';
import 'package:tarkeez/features/projects/presentation/projects_tab.dart';
import 'package:tarkeez/features/report/presentation/report_tab.dart';
import 'package:tarkeez/features/sessions/bloc/session_bloc.dart';

class MainScaffold extends StatefulWidget {
  const new({super.key});

  @override
  State<MainScaffold> createState() => _MainScaffoldState();
}

class _MainScaffoldState extends State<MainScaffold> {
  final GlobalKey<ScaffoldState> _scaffoldKey = GlobalKey<ScaffoldState>();
  bool _isDrawerOpen = false;
  void _openDrawer() => _scaffoldKey.currentState?.openDrawer();
  void _openEndDrawer() => _scaffoldKey.currentState?.openEndDrawer();

  late final List<Widget> _tabs;

  @override
  void initState() {
    super.initState();
    _tabs = [
      HomeTab(onMenuTap: _openDrawer),
      ReportTab(),
      ProjectsTab(),
      ProfileTab(),
    ];
  }

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final currentIndex = context.watch<NavigationCubit>().currentIndex;
    final isMobile = {
      TargetPlatform.android,
      TargetPlatform.iOS,
    }.contains(Theme.of(context).platform);

    return MultiBlocListener(
      listeners: [
        BlocListener<SessionBloc, SessionState>(
          listenWhen: (_, state) =>
              state is SessionLoaded && state.isLimitReached,
          listener: (context, _) => showWarningSnackBar(
            context,
            message:
                'You have reached the UTC daily limit of $maxSessionsPerDay sessions. Your limit will reset tomorrow.',
          ),
        ),
        BlocListener<ProjectBloc, ProjectState>(
          listenWhen: (_, state) =>
              state is ProjectLoaded && state.isLimitReached,
          listener: (context, _) => showWarningSnackBar(
            context,
            message:
                'You have reached the UTC daily limit of $maxProjectsPerDay new projects. Your limit will reset tomorrow.',
          ),
        ),
      ],
      child: Scaffold(
        key: _scaffoldKey,
        backgroundColor: scheme.onSurface,

        // ────────────────────────────────────────────────────────────
        // App drawer
        // ────────────────────────────────────────────────────────────
        drawer: const AppDrawer(),
        endDrawer: const AppDrawer(),
        onEndDrawerChanged: (isOpen) => setState(() => _isDrawerOpen = isOpen),

        body: Stack(
          children: [
            // ────────────────────────────────────────────────────────────
            // Rail (wide screens) + tabs
            // ────────────────────────────────────────────────────────────
            Row(
              children: [
                if (context.md)
                  MainNavigationRail(
                    onMenuTap: _openEndDrawer,
                    isMenuOpen: _isDrawerOpen,
                    showMenu: true,
                  ),
                Expanded(
                  child: IndexedStack(index: currentIndex, children: _tabs),
                ),
              ],
            ),

            // ────────────────────────────────────────────────────────────
            // Floating nav bar (small screens only)
            // ────────────────────────────────────────────────────────────
            if (!context.md)
              Positioned(
                left: 16,
                right: 16,
                bottom: isMobile ? MediaQuery.paddingOf(context).bottom : 16,
                child: LiquidGlassNavBar(
                  onMenuTap: _openEndDrawer,
                  isMenuOpen: _isDrawerOpen,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
