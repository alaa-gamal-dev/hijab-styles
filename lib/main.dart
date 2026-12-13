import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';

import 'data.dart';
import 'profile_store.dart';
import 'screens/collections.dart';
import 'screens/home_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/tools_screen.dart';
import 'shell.dart';
import 'theme.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final ProfileStore profile = ProfileStore();
  await profile.load();
  runApp(HijabApp(profile: profile));
}

class HijabApp extends StatefulWidget {
  const HijabApp({super.key, this.profile});

  /// Her name and picture, already loaded from the device in [main]. Tests can
  /// leave it out and get a fresh store.
  final ProfileStore? profile;

  @override
  State<HijabApp> createState() => _HijabAppState();
}

class _HijabAppState extends State<HijabApp> {
  final SavedStore _store = SavedStore();
  late final ProfileStore _profile = widget.profile ?? ProfileStore();

  @override
  Widget build(BuildContext context) {
    return ProfileScope(
      store: _profile,
      child: SavedScope(
        store: _store,
        child: MaterialApp(
          title: 'أنماط لفات الحجاب',
          debugShowCheckedModeBanner: false,
          locale: const Locale('ar'),
          supportedLocales: const <Locale>[Locale('ar'), Locale('en')],
          localizationsDelegates: GlobalMaterialLocalizations.delegates,
          theme: ThemeData(
            useMaterial3: true,
            fontFamily: 'Cairo',
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColors.plum,
              primary: AppColors.plum,
            ),
            scaffoldBackgroundColor: Colors.transparent,
            splashFactory: InkSparkle.splashFactory,
          ),
          builder: (BuildContext context, Widget? child) {
            return LayoutBuilder(
              builder: (BuildContext context, BoxConstraints constraints) {
                // The design is authored at 390 pt wide and scales with the
                // available width, so every screen size keeps the proportions.
                final double width = math.min(constraints.maxWidth, 520);
                final double factor = (width / 390).clamp(0.72, 1.34);
                return ColoredBox(
                  color: AppColors.bgBottom,
                  child: Center(
                    child: SizedBox(
                      width: width,
                      child: MetricsScope(
                        metrics: M(factor),
                        child: MediaQuery.withNoTextScaling(
                          child: child ?? const SizedBox.shrink(),
                        ),
                      ),
                    ),
                  ),
                );
              },
            );
          },
          home: const RootShell(),
        ),
      ),
    );
  }
}

/// The five tabs of the bottom navigation, in RTL reading order.
enum AppTab { home, explore, tools, saved, profile }

extension AppTabInfo on AppTab {
  String get label {
    switch (this) {
      case AppTab.home:
        return 'الرئيسية';
      case AppTab.explore:
        return 'استكشاف';
      case AppTab.tools:
        return 'تنسيق';
      case AppTab.saved:
        return 'حفظ';
      case AppTab.profile:
        return 'حسابي';
    }
  }

  String get icon {
    switch (this) {
      case AppTab.home:
        return 'ic_home';
      case AppTab.explore:
        return 'ic_compass';
      case AppTab.tools:
        return 'ic_scissors';
      case AppTab.saved:
        return 'ic_bookmark';
      case AppTab.profile:
        return 'ic_person';
    }
  }

  Widget get screen {
    switch (this) {
      case AppTab.home:
        return const HomeScreen();
      case AppTab.explore:
        return const CollectionScreen(category: 'الكل', embedded: true);
      case AppTab.tools:
        return const ToolsScreen();
      case AppTab.saved:
        return const SavedTab();
      case AppTab.profile:
        return const ProfileScreen();
    }
  }
}
