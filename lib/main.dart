import 'package:flutter/material.dart';
import 'pages/responsive_shell.dart';
import 'stages/stage_01_responsive_problem.dart';
import 'stages/stage_02_media_query.dart';
import 'stages/stage_03_layout_builder.dart';
import 'stages/stage_04_expanded_flexible_wrap.dart';
import 'stages/stage_05_gridview_responsive.dart';
import 'stages/stage_06_scrollable_keyboard.dart';
import 'stages/stage_07_navigation_basic.dart';
import 'stages/stage_08_passing_data.dart';
import 'stages/stage_09_returning_data.dart';
import 'stages/stage_10_navigation_bar.dart';
import 'stages/stage_11_adaptive_navigation.dart';
import 'stages/stage_12_interaction.dart';
import 'stages/stage_13_form_validation.dart';
import 'stages/stage_14_snackbar_dialog_loading.dart';
import 'stages/stage_16_debugging_challenges.dart';

void main() {
  runApp(const CourseExplorerApp());
}

class CourseExplorerApp extends StatelessWidget {
  final String? stageOverride;
  const CourseExplorerApp({super.key, this.stageOverride});

  Widget _resolveHome() {
    final stage = stageOverride ?? Uri.base.queryParameters['stage'];
    switch (stage) {
      case 'tahap_01':
        return const Stage01ResponsiveProblemPage();
      case 'tahap_02':
        return const Stage02MediaQueryPage();
      case 'tahap_03':
        return const Stage03LayoutBuilderPage();
      case 'tahap_04':
        return const Stage04ExpandedFlexibleWrapPage();
      case 'tahap_05':
        return const Stage05GridViewResponsivePage();
      case 'tahap_06':
        return const Stage06ScrollableKeyboardPage();
      case 'tahap_07':
        return const Stage07NavigationBasicPage();
      case 'tahap_08':
        return const Stage08PassingDataPage();
      case 'tahap_09':
        return const Stage09ReturningDataPage();
      case 'tahap_10':
        return const Stage10NavigationBarPage();
      case 'tahap_11':
        return const Stage11AdaptiveNavigationPage();
      case 'tahap_12':
        return const Stage12InteractionPage();
      case 'tahap_13':
        return const Stage13FormValidationPage();
      case 'tahap_14':
        return const Stage14SnackbarDialogLoadingPage();
      case 'tahap_16':
        return const Stage16DebuggingChallengesPage();
      default:
        return const ResponsiveShell();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Course Explorer - 2415051087 Liam Arta Febrio',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF1565C0)),
        useMaterial3: true,
      ),
      home: _resolveHome(),
    );
  }
}
