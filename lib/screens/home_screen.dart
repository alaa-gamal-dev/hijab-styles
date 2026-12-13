import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'collections.dart';
import 'profile_screen.dart';
import 'style_detail.dart';
import 'tools_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  String _selectedCategory = 'الكل';

  void _openStyle(HijabStyle style) {
    Navigator.of(context).push(smoothRoute<void>(StyleDetailScreen(style: style)));
  }

  void _openCategory(String category) {
    setState(() => _selectedCategory = category);
    Navigator.of(context).push(smoothRoute<void>(CollectionScreen(category: category)));
  }

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    final List<HijabStyle> featured =
        kFeaturedIds.map(styleById).toList(growable: false);

    return SingleChildScrollView(
      physics: const ClampingScrollPhysics(),
      padding: EdgeInsets.only(bottom: m(118)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: <Widget>[
          SizedBox(height: m(14)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: m(20)),
            child: _Header(
              onAvatarTap: () => Navigator.of(context).push(
                smoothRoute<void>(const ProfileScreen(standalone: true)),
              ),
              onBellTap: () => Navigator.of(context).push(
                smoothRoute<void>(const NotificationsScreen()),
              ),
              onBookmarkTap: () => Navigator.of(context).push(
                smoothRoute<void>(const SavedListScreen()),
              ),
            ),
          ),
          SizedBox(height: m(16)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: m(21)),
            child: _SearchBar(
              onTap: () => Navigator.of(context).push(
                smoothRoute<void>(const SearchScreen()),
              ),
              onFilterTap: () => Navigator.of(context).push(
                smoothRoute<void>(const CollectionScreen(category: 'الكل')),
              ),
            ),
          ),
          SizedBox(height: m(21)),
          _CategoryStrip(
            selected: _selectedCategory,
            onSelect: _openCategory,
          ),
          SizedBox(height: m(22)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: m(22)),
            child: _SectionHeader(
              title: 'أنماط لفات الحجاب',
              action: 'عرض الكل',
              onAction: () => _openCategory('الكل'),
            ),
          ),
          SizedBox(height: m(27)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: m(22)),
            child: GridView.builder(
              padding: EdgeInsets.zero,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: featured.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: m(17),
                mainAxisSpacing: m(29),
                childAspectRatio: 164.5 / 157.6,
              ),
              itemBuilder: (BuildContext context, int index) {
                final HijabStyle style = featured[index];
                return StyleCard(
                  style: style,
                  onTap: () => _openStyle(style),
                );
              },
            ),
          ),
          SizedBox(height: m(29)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: m(22)),
            child: _SectionHeader(
              title: 'أنماط النقاب',
              action: 'عرض الكل',
              onAction: () => _openCategory('نقاب'),
            ),
          ),
          SizedBox(height: m(16)),
          SizedBox(
            height: m(206),
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsets.symmetric(horizontal: m(22)),
              physics: const BouncingScrollPhysics(),
              itemCount: kNiqabIds.length,
              separatorBuilder: (BuildContext context, int index) =>
                  SizedBox(width: m(14)),
              itemBuilder: (BuildContext context, int index) {
                final HijabStyle style = styleById(kNiqabIds[index]);
                return SizedBox(
                  width: m(158),
                  child: StyleCard(
                    style: style,
                    imageHeight: 96,
                    onTap: () => _openStyle(style),
                  ),
                );
              },
            ),
          ),
          SizedBox(height: m(29)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: m(20)),
            child: _SectionHeader(title: 'تنسيقات ونمط الحياة'),
          ),
          SizedBox(height: m(14)),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: m(20)),
            child: Row(
              children: <Widget>[
                Expanded(
                  child: _LifeTile(
                    icon: 'tile_outfit',
                    label: 'تنسيق الأزياء',
                    onTap: () => Navigator.of(context).push(
                      smoothRoute<void>(const ToolDetailScreen(tool: LifestyleTool.outfit)),
                    ),
                  ),
                ),
                SizedBox(width: m(10.5)),
                Expanded(
                  child: _LifeTile(
                    icon: 'tile_palette',
                    label: 'لوحة الألوان',
                    onTap: () => Navigator.of(context).push(
                      smoothRoute<void>(const ToolDetailScreen(tool: LifestyleTool.palette)),
                    ),
                  ),
                ),
                SizedBox(width: m(10.5)),
                Expanded(
                  child: _LifeTile(
                    icon: 'tile_fabric',
                    label: 'العناية بالأقمشة',
                    onTap: () => Navigator.of(context).push(
                      smoothRoute<void>(const ToolDetailScreen(tool: LifestyleTool.fabric)),
                    ),
                  ),
                ),
                SizedBox(width: m(10.5)),
                Expanded(
                  child: _LifeTile(
                    icon: 'tile_skin',
                    label: 'العناية بالبشرة',
                    onTap: () => Navigator.of(context).push(
                      smoothRoute<void>(const ToolDetailScreen(tool: LifestyleTool.skin)),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.onAvatarTap,
    required this.onBellTap,
    required this.onBookmarkTap,
  });

  final VoidCallback onAvatarTap;
  final VoidCallback onBellTap;
  final VoidCallback onBookmarkTap;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: <Widget>[
        GestureDetector(
          onTap: onAvatarTap,
          child: Container(
            width: m(40),
            height: m(40),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(m(13)),
              border: Border.all(color: Colors.white, width: m(1.5)),
              boxShadow: <BoxShadow>[
                BoxShadow(
                  color: const Color(0xFF6B4A63).withValues(alpha: 0.12),
                  blurRadius: m(10),
                  offset: Offset(0, m(4)),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(m(11.5)),
              child: Image.asset(
                'assets/images/avatar.jpg',
                fit: BoxFit.cover,
                filterQuality: FilterQuality.high,
              ),
            ),
          ),
        ),
        SizedBox(width: m(10)),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Flexible(
                    child: Text(
                      'مرحبًا، سارة',
                      style: m.greeting,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                  SizedBox(width: m(7)),
                  FlowerMark(size: m(17)),
                ],
              ),
              SizedBox(height: m(2)),
              Text(
                'اكتشفي إطلالتك اليوم',
                style: m.headerSubtitle,
                textAlign: TextAlign.right,
              ),
            ],
          ),
        ),
        SizedBox(width: m(10)),
        SoftIconButton(icon: 'ic_bookmark', onTap: onBookmarkTap),
        SizedBox(width: m(10)),
        SoftIconButton(icon: 'ic_bell', onTap: onBellTap, showDot: true),
      ],
    );
  }
}

class _SearchBar extends StatelessWidget {
  const _SearchBar({required this.onTap, required this.onFilterTap});

  final VoidCallback onTap;
  final VoidCallback onFilterTap;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: m(44),
        padding: EdgeInsets.symmetric(horizontal: m(14)),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(m(14)),
          border: Border.all(color: AppColors.borderStrong, width: m(1)),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: const Color(0xFF6B4A63).withValues(alpha: 0.05),
              blurRadius: m(14),
              offset: Offset(0, m(5)),
            ),
          ],
        ),
        child: Row(
          children: <Widget>[
            AppIcon('ic_search', size: m(19), color: AppColors.inkSoft),
            SizedBox(width: m(9)),
            Expanded(
              child: Text(
                'ابحثي عن لفات، ألوان، أو أقمشة...',
                style: m.searchHint,
                textAlign: TextAlign.right,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
            ),
            SizedBox(width: m(9)),
            GestureDetector(
              onTap: onFilterTap,
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: EdgeInsets.all(m(2)),
                child: AppIcon('ic_tune', size: m(19), color: AppColors.ink),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _CategoryStrip extends StatelessWidget {
  const _CategoryStrip({required this.selected, required this.onSelect});

  final String selected;
  final ValueChanged<String> onSelect;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    return SizedBox(
      height: m(31),
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsets.symmetric(horizontal: m(21)),
        physics: const BouncingScrollPhysics(),
        itemCount: kCategories.length,
        separatorBuilder: (BuildContext context, int index) => SizedBox(width: m(9)),
        itemBuilder: (BuildContext context, int index) {
          final String category = kCategories[index];
          final bool active = category == selected;
          return GestureDetector(
            onTap: () => onSelect(category),
            behavior: HitTestBehavior.opaque,
            child: Container(
              height: m(31),
              alignment: Alignment.center,
              padding: EdgeInsets.symmetric(horizontal: m(14)),
              decoration: BoxDecoration(
                color: active ? AppColors.plum : AppColors.surface,
                borderRadius: BorderRadius.circular(m(16)),
                border: Border.all(
                  color: active ? AppColors.plum : AppColors.border,
                  width: m(1),
                ),
                boxShadow: active
                    ? <BoxShadow>[
                        BoxShadow(
                          color: AppColors.plum.withValues(alpha: 0.25),
                          blurRadius: m(10),
                          offset: Offset(0, m(4)),
                        ),
                      ]
                    : null,
              ),
              child: Text(
                category,
                style: active ? m.chipActive : m.chip,
              ),
            ),
          );
        },
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  const _SectionHeader({required this.title, this.action, this.onAction});

  final String title;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    return SizedBox(
      height: m(22),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: <Widget>[
          Flexible(
            child: Text(
              title,
              style: m.sectionTitle,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          SizedBox(width: m(8)),
          const Spacer(),
          if (action != null)
            GestureDetector(
              onTap: onAction,
              behavior: HitTestBehavior.opaque,
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: m(2)),
                child: Text(action!, style: m.sectionAction),
              ),
            ),
        ],
      ),
    );
  }
}

class _LifeTile extends StatelessWidget {
  const _LifeTile({required this.icon, required this.label, required this.onTap});

  final String icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        height: m(76),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(m(16)),
          border: Border.all(color: AppColors.border, width: m(1)),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: const Color(0xFF6B4A63).withValues(alpha: 0.06),
              blurRadius: m(14),
              offset: Offset(0, m(6)),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            SizedBox(
              height: m(34),
              width: m(34),
              child: Image.asset('assets/icons/$icon.png', fit: BoxFit.contain),
            ),
            SizedBox(height: m(4)),
            Text(
              label,
              style: m.tileLabel,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }
}
