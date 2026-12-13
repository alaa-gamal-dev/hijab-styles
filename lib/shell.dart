import 'package:flutter/material.dart';

import 'main.dart';
import 'theme.dart';
import 'widgets/common.dart';

class RootShell extends StatefulWidget {
  const RootShell({super.key});

  @override
  State<RootShell> createState() => _RootShellState();
}

class _RootShellState extends State<RootShell> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    final double deviceInset = MediaQuery.paddingOf(context).top;
    // On a phone the status bar supplies the top inset; in a browser (no
    // system inset) reserve the same space so the layout keeps its rhythm.
    final double topInset = deviceInset > 0 ? deviceInset : m(38);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackground(
        child: Padding(
          padding: EdgeInsets.only(top: topInset),
          child: Stack(
            children: <Widget>[
              Positioned.fill(
                child: IndexedStack(
                  index: _index,
                  children: AppTab.values
                      .map(
                        (AppTab tab) => KeyedSubtree(
                          key: ValueKey<int>(tab.index),
                          child: tab.screen,
                        ),
                      )
                      .toList(),
                ),
              ),
              Positioned(
                left: m(12),
                right: m(12),
                bottom: 0,
                child: BottomNav(
                  index: _index,
                  onTap: (int value) => setState(() => _index = value),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class BottomNav extends StatelessWidget {
  const BottomNav({super.key, required this.index, required this.onTap});

  final int index;
  final ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    final double bottomInset = MediaQuery.paddingOf(context).bottom;

    return Container(
      height: m(62) + bottomInset,
      padding: EdgeInsets.only(bottom: bottomInset),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(m(31)),
        border: Border.all(color: AppColors.border, width: m(1)),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: const Color(0xFF6B4A63).withValues(alpha: 0.10),
            blurRadius: m(24),
            offset: Offset(0, m(8)),
          ),
        ],
      ),
      child: Row(
        children: List<Widget>.generate(AppTab.values.length, (int i) {
          final AppTab tab = AppTab.values[i];
          final bool active = i == index;
          return Expanded(
            child: GestureDetector(
              onTap: () => onTap(i),
              behavior: HitTestBehavior.opaque,
              child: Center(
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  height: m(46),
                  width: m(72),
                  decoration: BoxDecoration(
                    color: active ? AppColors.pillActive : Colors.transparent,
                    borderRadius: BorderRadius.circular(m(23)),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: <Widget>[
                      AppIcon(
                        tab.icon,
                        size: m(20),
                        color: active ? AppColors.plum : AppColors.inkMuted,
                      ),
                      SizedBox(height: m(2)),
                      Text(
                        tab.label,
                        style: active ? m.navLabelActive : m.navLabel,
                        maxLines: 1,
                      ),
                    ],
                  ),
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
