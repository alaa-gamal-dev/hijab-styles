import 'package:flutter/material.dart';

import '../theme.dart';
import '../widgets/common.dart';

enum LifestyleTool { skin, fabric, palette, outfit }

class ToolInfo {
  const ToolInfo({
    required this.tool,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.intro,
    required this.sections,
    this.swatches = const <List<String>>[],
  });

  final LifestyleTool tool;
  final String title;
  final String subtitle;
  final String icon;
  final String intro;
  final List<List<String>> sections;
  final List<List<String>> swatches;
}

const List<ToolInfo> kTools = <ToolInfo>[
  ToolInfo(
    tool: LifestyleTool.outfit,
    title: 'تنسيق الأزياء',
    subtitle: 'أطقم جاهزة تناسب كل لفة',
    icon: 'tile_outfit',
    intro: 'نسّقي لفة الحجاب مع الطقم حسب المناسبة، واختاري قطعة واحدة بارزة والباقي هادئ حتى تبقى الإطلالة مرتبة.',
    sections: <List<String>>[
      <String>[
        'إطلالة الجامعة',
        'بلوزة بيج واسعة + بنطال جينز مستقيم + حجاب شيفون بلون الكريم، وحقيبة صغيرة بلون الموف.',
      ],
      <String>[
        'إطلالة المناسبات',
        'فستان ساتان طويل بلون النبيتي + حيرير بلون قريب + حلي ذهبي بسيط.',
      ],
      <String>[
        'إطلالة الكاجوال',
        'تيشيرت أبيض + جاكيت كارديجان + قطن بلون الليلك + سنيكرز أبيض.',
      ],
    ],
  ),
  ToolInfo(
    tool: LifestyleTool.palette,
    title: 'لوحة الألوان',
    subtitle: 'ألوان تنسجم مع بشرتك',
    icon: 'tile_palette',
    intro: 'الألوان الهادئة تمنح إطلالة ناعمة، والألوان الدافئة تضيء الوجه. اختاري درجة قريبة من لون بشرتك بدرجة أو درجتين.',
    sections: <List<String>>[
      <String>[
        'للبشرة الفاتحة',
        'الموف الفاتح، الليلك، الكريمي، والوردي الباهت.',
      ],
      <String>[
        'للبشرة المتوسطة',
        'الموف الغامق، الزيتي، الترابي، والأزرق الكحلي.',
      ],
      <String>['للإطلالة المسائية', 'النبيتي، البنفسجي، والذهبي مع حجاب سادة.'],
    ],
    swatches: <List<String>>[
      <String>['#E7DEF1', 'ليلك'],
      <String>['#D2C4EC', 'بنفسجي فاتح'],
      <String>['#97738D', 'موف'],
      <String>['#6D4663', 'برقوقي'],
      <String>['#F3E4EF', 'وردي باهت'],
      <String>['#EFE3D6', 'كريمي'],
    ],
  ),
  ToolInfo(
    tool: LifestyleTool.fabric,
    title: 'العناية بالأقمشة',
    subtitle: 'اغسلي وكوي كل نوع صح',
    icon: 'tile_fabric',
    intro: 'كل قماش له طريقة عناية مختلفة. العناية الصحيحة تحافظ على لمعة الحيرير ونعومة الشيفون لسنوات.',
    sections: <List<String>>[
      <String>[
        'الحيرير',
        'غسيل يدوي بماء بارد وصابون لطيف، بدون عصر، وتجفيف في الظل بعيدًا عن الشمس.',
      ],
      <String>[
        'الشيفون',
        'غسيل يدوي سريع، ثم تعليق بدون عصر، وكي على حرارة منخفضة من الداخل.',
      ],
      <String>[
        'القطن',
        'غسيل في الغسالة على 30 درجة، وكي على حرارة متوسطة وهو رطب قليلًا.',
      ],
    ],
  ),
  ToolInfo(
    tool: LifestyleTool.skin,
    title: 'العناية بالبشرة',
    subtitle: 'روتين بسيط صباحًا ومساءً',
    icon: 'tile_skin',
    intro: 'روتين قصير ومنتظم أفضل من كثير من المنتجات. أربع خطوات فقط صباحًا وثلاث مساءً.',
    sections: <List<String>>[
      <String>[
        'صباحًا · تنظيف لطيف',
        'غسول مناسب لنوع بشرتك بماء فاتر، ثم تجفيف بمنشفة ناعمة.',
      ],
      <String>[
        'صباحًا · مرطب وواقي شمس',
        'مرطب خفيف ثم واقي شمس بمعامل 30 على الأقل قبل الخروج.',
      ],
      <String>[
        'مساءً · تنظيف وإزالة المكياج',
        'مزيل مكياج زيتي ثم غسول، لتجنّب انسداد المسام.',
      ],
      <String>[
        'مساءً · سيروم ومرطب',
        'سيروم فيتامين سي أو هيالورونيك، ثم كريم ليلي مغذي.',
      ],
    ],
  ),
];

class ToolsScreen extends StatelessWidget {
  const ToolsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    return ListView(
      padding: EdgeInsets.fromLTRB(m(20), m(18), m(20), m(120)),
      children: <Widget>[
        Text(
          'تنسيقات ونمط الحياة',
          style: m.screenTitle,
          textAlign: TextAlign.right,
        ),
        SizedBox(height: m(6)),
        Text(
          'أدوات صغيرة تساعدك على تنسيق إطلالتك والعناية بحجابك.',
          style: m.body,
          textAlign: TextAlign.right,
        ),
        SizedBox(height: m(18)),
        ...kTools.map((ToolInfo tool) {
          return Padding(
            padding: EdgeInsets.only(bottom: m(12)),
            child: SoftCard(
              onTap: () => Navigator.of(context)
                  .push(smoothRoute<void>(ToolDetailScreen(tool: tool.tool))),
              padding: EdgeInsets.all(m(14)),
              child: Row(
                children: <Widget>[
                  Container(
                    width: m(52),
                    height: m(52),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColors.pillActive.withValues(alpha: 0.55),
                      borderRadius: BorderRadius.circular(m(16)),
                    ),
                    child: SizedBox(
                      width: m(34),
                      height: m(34),
                      child: Image.asset(
                        'assets/icons/${tool.icon}.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                  SizedBox(width: m(14)),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.end,
                      children: <Widget>[
                        Text(
                          tool.title,
                          style: m.listTitle,
                          textAlign: TextAlign.right,
                        ),
                        SizedBox(height: m(3)),
                        Text(
                          tool.subtitle,
                          style: m.listSub,
                          textAlign: TextAlign.right,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(width: m(8)),
                  Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: m(14),
                    color: AppColors.inkMuted,
                  ),
                ],
              ),
            ),
          );
        }),
      ],
    );
  }
}

class ToolDetailScreen extends StatelessWidget {
  const ToolDetailScreen({super.key, required this.tool});

  final LifestyleTool tool;

  @override
  Widget build(BuildContext context) {
    final m = MetricsScope.of(context);
    final ToolInfo info = kTools.firstWhere((ToolInfo t) => t.tool == tool);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppBackground(
        child: SafeArea(
          bottom: false,
          child: Column(
            children: <Widget>[
              PageHeader(title: info.title),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.fromLTRB(m(20), m(6), m(20), m(120)),
                  children: <Widget>[
                    SoftCard(
                      padding: EdgeInsets.all(m(18)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: <Widget>[
                          SizedBox(
                            width: m(46),
                            height: m(46),
                            child: Image.asset(
                              'assets/icons/${info.icon}.png',
                              fit: BoxFit.contain,
                            ),
                          ),
                          SizedBox(height: m(12)),
                          Text(
                            info.subtitle,
                            style: m.listTitle,
                            textAlign: TextAlign.right,
                          ),
                          SizedBox(height: m(8)),
                          Text(
                            info.intro,
                            style: m.body,
                            textAlign: TextAlign.right,
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: m(18)),
                    ...info.sections.map((List<String> section) {
                      return Padding(
                        padding: EdgeInsets.only(bottom: m(10)),
                        child: SoftCard(
                          padding: EdgeInsets.all(m(14)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: <Widget>[
                              Text(
                                section[0],
                                style: m.bodyStrong,
                                textAlign: TextAlign.right,
                              ),
                              SizedBox(height: m(6)),
                              Text(
                                section[1],
                                style: m.body.copyWith(fontSize: m(12.5)),
                                textAlign: TextAlign.right,
                              ),
                            ],
                          ),
                        ),
                      );
                    }),
                    if (info.swatches.isNotEmpty) ...<Widget>[
                      SizedBox(height: m(6)),
                      Text(
                        'ألوان مقترحة',
                        style: m.sectionTitle,
                        textAlign: TextAlign.right,
                      ),
                      SizedBox(height: m(12)),
                      Wrap(
                        spacing: m(10),
                        runSpacing: m(10),
                        alignment: WrapAlignment.end,
                        children: info.swatches.map((List<String> swatch) {
                          final Color color = Color(
                            int.parse('FF${swatch[0].substring(1)}', radix: 16),
                          );
                          return Column(
                            children: <Widget>[
                              Container(
                                width: m(46),
                                height: m(46),
                                decoration: BoxDecoration(
                                  color: color,
                                  borderRadius: BorderRadius.circular(m(14)),
                                  border: Border.all(
                                    color: AppColors.border,
                                    width: m(1),
                                  ),
                                ),
                              ),
                              SizedBox(height: m(5)),
                              Text(
                                swatch[1],
                                style: m.listSub.copyWith(fontSize: m(10)),
                              ),
                            ],
                          );
                        }).toList(),
                      ),
                    ],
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
