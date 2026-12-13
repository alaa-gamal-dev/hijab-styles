import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';
import '../widgets/common.dart';
import 'style_detail.dart';

/// Category / "see all" collection page.
class CollectionScreen extends StatelessWidget {
  const CollectionScreen({
    super.key,
    required this.category,
    this.embedded = false,
  });

  final String category;
  final bool embedded;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    final List<HijabStyle> styles = stylesForCategory(category);

    final Widget body = Column(
      children: <Widget>[
        if (embedded)
          Padding(
            padding: EdgeInsets.fromLTRB(m(20), m(20), m(20), m(12)),
            child: Align(
              alignment: Alignment.centerRight,
              child: Text('استكشاف', style: m.screenTitle),
            ),
          )
        else
          PageHeader(
            title: category == 'الكل' ? 'كل الأنماط' : 'أنماط $category',
          ),
        SizedBox(height: m(4)),
        Expanded(
          child: GridView.builder(
            padding: EdgeInsets.fromLTRB(m(22), m(6), m(22), m(120)),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: m(17),
              mainAxisSpacing: m(24),
              childAspectRatio: 164.5 / 157.6,
            ),
            itemCount: styles.length,
            itemBuilder: (BuildContext context, int index) {
              final HijabStyle style = styles[index];
              return StyleCard(
                style: style,
                onTap: () => Navigator.of(context)
                    .push(smoothRoute<void>(StyleDetailScreen(style: style))),
              );
            },
          ),
        ),
      ],
    );

    if (embedded) return body;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackground(child: SafeArea(bottom: false, child: body)),
    );
  }
}

/// Saved styles, shown inside the bottom-navigation shell.
class SavedTab extends StatelessWidget {
  const SavedTab({super.key});

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    final SavedStore store = SavedScope.of(context);
    final List<HijabStyle> styles = store.styles;

    return Column(
      children: <Widget>[
        Padding(
          padding: EdgeInsets.fromLTRB(m(20), m(20), m(20), m(12)),
          child: Align(
            alignment: Alignment.centerRight,
            child: Text('الأنماط المحفوظة', style: m.screenTitle),
          ),
        ),
        Expanded(
          child: styles.isEmpty
              ? const _EmptyState(
                  title: 'لا يوجد أنماط محفوظة بعد',
                  subtitle: 'اضغطي على أي نمط ثم «احفظي هذا النمط» ليظهر هنا',
                )
              : ListView.separated(
                  padding: EdgeInsets.fromLTRB(m(20), m(4), m(20), m(120)),
                  itemCount: styles.length,
                  separatorBuilder: (BuildContext context, int index) =>
                      SizedBox(height: m(10)),
                  itemBuilder: (BuildContext context, int index) {
                    final HijabStyle style = styles[index];
                    return _ResultRow(
                      style: style,
                      onTap: () => Navigator.of(context).push(
                        smoothRoute<void>(StyleDetailScreen(style: style)),
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final TextEditingController _controller = TextEditingController();
  String _query = '';

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    final List<HijabStyle> results = searchStyles(_query);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: <Widget>[
              PageHeader(title: 'البحث'),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: m(20)),
                child: Container(
                  height: m(46),
                  padding: EdgeInsets.symmetric(horizontal: m(14)),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(m(14)),
                    border: Border.all(
                      color: AppColors.borderStrong,
                      width: m(1),
                    ),
                  ),
                  child: Row(
                    children: <Widget>[
                      AppIcon(
                        'ic_search',
                        size: m(19),
                        color: AppColors.inkSoft,
                      ),
                      SizedBox(width: m(9)),
                      Expanded(
                        child: TextField(
                          controller: _controller,
                          autofocus: true,
                          textAlign: TextAlign.right,
                          textDirection: TextDirection.rtl,
                          style: m.body.copyWith(color: AppColors.ink),
                          cursorColor: AppColors.plum,
                          onChanged: (String value) =>
                              setState(() => _query = value),
                          decoration: InputDecoration(
                            isDense: true,
                            border: InputBorder.none,
                            hintText: 'ابحثي عن لفات، ألوان، أو أقمشة...',
                            hintStyle: m.searchHint,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: m(16)),
              Expanded(
                child: results.isEmpty
                    ? _EmptyState(
                        title: _query.isEmpty
                            ? 'ابدئي الكتابة للبحث'
                            : 'لا توجد نتائج',
                        subtitle: _query.isEmpty
                            ? 'جرّبي كلمة مثل: شيفون، حيرير، توربان'
                            : 'جرّبي كلمة أخرى أو تصفّحي كل الأنماط',
                      )
                    : ListView.separated(
                        padding: EdgeInsets.fromLTRB(m(20), 0, m(20), m(120)),
                        itemCount: results.length,
                        separatorBuilder: (BuildContext context, int index) =>
                            SizedBox(height: m(10)),
                        itemBuilder: (BuildContext context, int index) {
                          final HijabStyle style = results[index];
                          return _ResultRow(
                            style: style,
                            onTap: () => Navigator.of(context).push(
                              smoothRoute<void>(
                                StyleDetailScreen(style: style),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _ResultRow extends StatelessWidget {
  const _ResultRow({required this.style, required this.onTap});

  final HijabStyle style;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    return SoftCard(
      onTap: onTap,
      padding: EdgeInsets.all(m(10)),
      child: Row(
        children: <Widget>[
          ClipRRect(
            borderRadius: BorderRadius.circular(m(14)),
            child: SizedBox(
              width: m(64),
              height: m(64),
              child: Image.asset(
                style.image,
                fit: BoxFit.cover,
                alignment: Alignment.topCenter,
              ),
            ),
          ),
          SizedBox(width: m(12)),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: <Widget>[
                Text(
                  style.name,
                  style: m.listTitle,
                  textAlign: TextAlign.right,
                ),
                SizedBox(height: m(4)),
                Text(
                  '${style.category} • ${style.minutesLabel}',
                  style: m.listSub,
                  textAlign: TextAlign.right,
                ),
              ],
            ),
          ),
          SizedBox(width: m(8)),
          TagPill(
            label: style.tag,
            background: AppColors.cardLight,
            foreground: AppColors.plum,
          ),
        ],
      ),
    );
  }
}

class SavedListScreen extends StatelessWidget {
  const SavedListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    final SavedStore store = SavedScope.of(context);
    final List<HijabStyle> styles = store.styles;

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: <Widget>[
              PageHeader(title: 'الأنماط المحفوظة'),
              Expanded(
                child: styles.isEmpty
                    ? const _EmptyState(
                        title: 'لا يوجد أنماط محفوظة بعد',
                        subtitle:
                            'اضغطي على أي نمط ثم «احفظي هذا النمط» ليظهر هنا',
                      )
                    : ListView.separated(
                        padding: EdgeInsets.fromLTRB(
                          m(20),
                          m(8),
                          m(20),
                          m(120),
                        ),
                        itemCount: styles.length,
                        separatorBuilder: (BuildContext context, int index) =>
                            SizedBox(height: m(10)),
                        itemBuilder: (BuildContext context, int index) {
                          final HijabStyle style = styles[index];
                          return _ResultRow(
                            style: style,
                            onTap: () => Navigator.of(context).push(
                              smoothRoute<void>(
                                StyleDetailScreen(style: style),
                              ),
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NotificationsScreen extends StatelessWidget {
  const NotificationsScreen({super.key});

  static const List<List<String>> _items = <List<String>>[
    <String>[
      'نمط جديد يناسبك',
      'أضفنا «شيفون بطبقات» إلى قسم الشيفون.',
      'الآن',
    ],
    <String>[
      'تذكير العناية',
      'لا تنسي روتين العناية بالبشرة الليلة.',
      'قبل ساعتين',
    ],
    <String>['لوحة الألوان', 'ألوان الموسم: الموف والكريمي.', 'أمس'],
    <String>['تم حفظ نمط', 'حفظتِ «حيرير تركي» في قائمتك.', 'أمس'],
  ];

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: <Widget>[
              const PageHeader(title: 'الإشعارات'),
              Expanded(
                child: ListView.separated(
                  padding: EdgeInsets.fromLTRB(m(20), m(8), m(20), m(120)),
                  itemCount: _items.length,
                  separatorBuilder: (BuildContext context, int index) =>
                      SizedBox(height: m(10)),
                  itemBuilder: (BuildContext context, int index) {
                    final List<String> item = _items[index];
                    return SoftCard(
                      padding: EdgeInsets.all(m(14)),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: <Widget>[
                          Container(
                            width: m(38),
                            height: m(38),
                            alignment: Alignment.center,
                            decoration: const BoxDecoration(
                              color: AppColors.pillActive,
                              shape: BoxShape.circle,
                            ),
                            child: const FlowerMark(size: 18),
                          ),
                          SizedBox(width: m(12)),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: <Widget>[
                                Text(
                                  item[0],
                                  style: m.listTitle,
                                  textAlign: TextAlign.right,
                                ),
                                SizedBox(height: m(3)),
                                Text(
                                  item[1],
                                  style: m.listSub,
                                  textAlign: TextAlign.right,
                                ),
                                SizedBox(height: m(5)),
                                Text(
                                  item[2],
                                  style: m.listSub.copyWith(fontSize: m(10.5)),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmptyState extends StatelessWidget {
  const _EmptyState({required this.title, required this.subtitle});

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: m(40)),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            const FlowerMark(size: 44),
            SizedBox(height: m(16)),
            Text(title, style: m.screenTitle, textAlign: TextAlign.center),
            SizedBox(height: m(8)),
            Text(subtitle, style: m.body, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
