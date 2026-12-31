import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'repositories/course_repository.dart';
import 'providers/course_provider.dart';
import 'screens/favorites_page.dart';
import 'screens/responsive_shell.dart';
import 'services/course_service.dart';
import 'ws6_stages/ws6_stage_01_local_shared.dart';
import 'ws6_stages/ws6_stage_02_setstate_problem.dart';
import 'ws6_stages/ws6_stage_03_lifting_state.dart';
import 'ws6_stages/ws6_stage_04_value_notifier.dart';
import 'ws6_stages/ws6_stage_05_change_notifier.dart';
import 'ws6_stages/ws6_stage_06_provider_setup.dart';
import 'ws6_stages/ws6_stage_07_watch_read_consumer.dart';
import 'ws6_stages/ws6_stage_11_async_state.dart';
import 'ws6_stages/ws6_stage_15_debugging_state.dart';

void main() {
  runApp(const CourseExplorerV2App());
}

class CourseExplorerV2App extends StatelessWidget {
  final String? stageOverride;
  const CourseExplorerV2App({super.key, this.stageOverride});

  Widget _resolveHome() {
    final stage = stageOverride ?? Uri.base.queryParameters['stage'];
    switch (stage) {
      case 'ws6_01':
        return const Ws6Stage01LocalSharedPage();
      case 'ws6_02':
        return const Ws6Stage02SetStateProblemPage();
      case 'ws6_03':
        return const Ws6Stage03LiftingStatePage();
      case 'ws6_04':
        return const Ws6Stage04ValueNotifierPage();
      case 'ws6_05':
        return const Ws6Stage05ChangeNotifierPage();
      case 'ws6_06':
        return const Ws6Stage06ProviderSetupPage();
      case 'ws6_07':
        return const Ws6Stage07WatchReadConsumerPage();
      case 'ws6_11':
        return const Ws6Stage11AsyncStatePage();
      case 'ws6_13':
        return const ResponsiveShell(initialIndex: 2);
      case 'ws6_15':
        return const Ws6Stage15DebuggingStatePage();
      case 'ws6_courses':
        return const ResponsiveShell(initialIndex: 1);
      case 'ws6_favorites_only':
        return Scaffold(
          appBar: AppBar(title: const Text('Favorites')),
          body: const FavoritesPage(),
        );
      default:
        return const ResponsiveShell(initialIndex: 0);
    }
  }

  @override
  Widget build(BuildContext context) {
    final service = const CourseService();
    final repository = CourseRepository(service);

    return ChangeNotifierProvider(
      create: (_) => CourseProvider(repository)..loadCourses(),
      child: MaterialApp(
        title: 'Course Explorer v2 - 2415051087 Liam Arta Febrio',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
          useMaterial3: true,
        ),
        home: _resolveHome(),
      ),
    );
  }
}
