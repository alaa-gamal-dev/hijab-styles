import 'package:flutter/material.dart';

import '../data.dart';
import '../theme.dart';
import '../widgets/common.dart';

class StyleDetailScreen extends StatelessWidget {
  const StyleDetailScreen({super.key, required this.style});

  final HijabStyle style;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    final SavedStore saved = SavedScope.of(context);
    final bool isSaved = saved.contains(style.id);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: <Widget>[
              PageHeader(
                title: 'تفاصيل النمط',
                trailing: SoftIconButton(
                  icon: 'ic_bookmark',
                  size: 40,
                  onTap: () => saved.toggle(style.id),
                  showDot: false,
                ),
              ),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.fromLTRB(m(20), m(8), m(20), m(120)),
                  children: <Widget>[
                    ClipRRect(
                      borderRadius: BorderRadius.circular(m(24)),
                      child: AspectRatio(
                        aspectRatio: 16 / 10,
                        child: Image.asset(
                          style.image,
                          fit: BoxFit.cover,
                          alignment: Alignment.topCenter,
                        ),
                      ),
                    ),
                    SizedBox(height: m(18)),
                    Row(
                      children: <Widget>[
                        Expanded(
                          child: Text(
                            style.name,
                            style: m.screenTitle.copyWith(fontSize: m(23)),
                            textAlign: TextAlign.right,
                          ),
                        ),
                        TagPill(
                          label: style.tag,
                          background: AppColors.cardLight,
                          foreground: AppColors.plum,
                        ),
                      ],
                    ),
                    SizedBox(height: m(10)),
                    Row(
                      children: <Widget>[
                        MetaRow(label: style.minutesLabel, color: AppColors.inkSoft),
                        SizedBox(width: m(16)),
                        AppIcon('ic_clock', size: m(13), color: AppColors.inkSoft),
                        SizedBox(width: m(5)),
                        Flexible(
                          child: Text(
                            style.category,
                            style: m.cardMeta.copyWith(color: AppColors.inkSoft),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: m(18)),
                    Text(style.description, style: m.body, textAlign: TextAlign.right),
                    SizedBox(height: m(22)),
                    Text('خطوات اللفة', style: m.sectionTitle, textAlign: TextAlign.right),
                    SizedBox(height: m(12)),
                    ...List<Widget>.generate(style.steps.length, (int index) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: m(10)),
                        child: SoftCard(
                          padding: EdgeInsets.symmetric(horizontal: m(14), vertical: m(12)),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: <Widget>[
                              Container(
                                width: m(24),
                                height: m(24),
                                alignment: Alignment.center,
                                decoration: const BoxDecoration(
                                  color: AppColors.pillActive,
                                  shape: BoxShape.circle,
                                ),
                                child: Text(
                                  '${index + 1}',
                                  style: m.tag.copyWith(fontWeight: FontWeight.w700),
                                ),
                              ),
                              SizedBox(width: m(10)),
                              Expanded(
                                child: Text(
                                  style.steps[index],
                                  style: m.body.copyWith(color: AppColors.ink, height: 1.6),
                                  textAlign: TextAlign.right,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    SizedBox(height: m(10)),
                    GestureDetector(
                      onTap: () => saved.toggle(style.id),
                      behavior: HitTestBehavior.opaque,
                      child: Container(
                        height: m(52),
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          color: isSaved ? AppColors.cardLight : AppColors.plum,
                          borderRadius: BorderRadius.circular(m(18)),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: <Widget>[
                            AppIcon(
                              'ic_bookmark',
                              size: m(17),
                              color: isSaved ? AppColors.plum : Colors.white,
                            ),
                            SizedBox(width: m(8)),
                            Text(
                              isSaved ? 'محفوظ في قائمتك' : 'احفظي هذا النمط',
                              style: m.listTitle.copyWith(
                                color: isSaved ? AppColors.plum : Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
