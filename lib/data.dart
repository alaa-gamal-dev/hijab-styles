import 'package:flutter/material.dart';

class HijabStyle {
  const HijabStyle({
    required this.id,
    required this.name,
    required this.tag,
    required this.minutes,
    required this.category,
    required this.image,
    required this.dark,
    required this.description,
    required this.steps,
  });

  final String id;
  final String name;
  final String tag;
  final int minutes;
  final String category;
  final String image;
  final bool dark;
  final String description;
  final List<String> steps;

  String get minutesLabel => '$minutes ${minutes <= 2 ? 'دقيقة' : 'دقائق'}';
}

const List<String> kCategories = <String>[
  'الكل',
  'شيفون',
  'حيرير',
  'قطن',
  'توربان',
  'مناسبات',
];

const List<HijabStyle> kStyles = <HijabStyle>[
  HijabStyle(
    id: 'chiffon',
    name: 'شيفون منسدل',
    tag: 'سهل',
    minutes: 3,
    category: 'شيفون',
    image: 'assets/images/style_chiffon.jpg',
    dark: false,
    description:
        'لفة شيفون ناعمة تنسدل على الكتفين بطبقات خفيفة، اختيار مثالي للجامعة والخروجات النهارية لأنها لا تحتاج وقتًا ولا أدوات كثيرة.',
    steps: <String>[
      'افردي الطرحة على الرأس مع ترك مسافة متساوية على الجهتين.',
      'ثبّتيها بدبوس صغير عند الذقن من تحت.',
      'اجمعي الطرفين إلى الخلف وأدخليهما داخل اللفة.',
      'ارسمي طيّة واحدة على الكتف وثبّتيها بدبوس خفي.',
    ],
  ),
  HijabStyle(
    id: 'silk',
    name: 'حيرير تركي',
    tag: 'أنيق',
    minutes: 4,
    category: 'حيرير',
    image: 'assets/images/style_silk.jpg',
    dark: true,
    description:
        'لفة بقماش الحيرير التركي اللامع، تمنح إطلالة راقية للمناسبات والعزائم. الطيّات الكبيرة هي سرّ الفخامة في هذا النمط.',
    steps: <String>[
      'افردي الطرحة واسعة قليلًا حتى تظهر طيّات القماش.',
      'ثبّتي الطرف الأول على الكتف الأيسر بدبوسين.',
      'لوّي الطرف الثاني حول الرقبة مرة واحدة دون شدّ.',
      'أدخلي الطرف الزائد تحت اللفة وثبّتي الطيّة الأخيرة.',
    ],
  ),
  HijabStyle(
    id: 'turban',
    name: 'توربان عصري',
    tag: 'سريع',
    minutes: 2,
    category: 'توربان',
    image: 'assets/images/style_turban.jpg',
    dark: true,
    description:
        'توربان ملفوف بلمسة عصرية يترك مقدمة الشعر ظاهرة، يناسب الإطلالات الكاجوال ويُنجز في دقيقتين فقط.',
    steps: <String>[
      'اجمعي الطرحة خلف الرأس وارفعيها للأعلى.',
      'لوّيها مرتين بشكل متقاطع عند مقدمة الرأس.',
      'ثبّتي الطرفين من الخلف بدبوس.',
      'اسحبي القماش قليلًا من الجانبين لضبط الشكل.',
    ],
  ),
  HijabStyle(
    id: 'cotton',
    name: 'قطن يومي',
    tag: 'مريح',
    minutes: 3,
    category: 'قطن',
    image: 'assets/images/style_cotton.jpg',
    dark: false,
    description:
        'لفة قطن ناعمة مريحة للاستخدام اليومي، تثبت طوال اليوم وتحافظ على شكلها مع القطن المفضّل للبشرة.',
    steps: <String>[
      'اختاري طرحة قطن مكوّية قليلًا لتبقى ثابتة.',
      'افرديها على الرأس وثبّتيها عند الذقن.',
      'لفّي الطرف حول الرقبة ثم أعيدي الطرف إلى أعلى.',
      'ثبّتي اللفة بدبوس واحد على الكتف.',
    ],
  ),
  HijabStyle(
    id: 'chiffon_layers',
    name: 'شيفون بطبقات',
    tag: 'أنيق',
    minutes: 5,
    category: 'شيفون',
    image: 'assets/images/style_chiffon.jpg',
    dark: false,
    description:
        'طبقات شيفون متعددة تصنع حجمًا ناعمًا حول الوجه، مناسبة للسهرات والصور.',
    steps: <String>[
      'استخدمي طرحة طويلة لتحصلي على طبقات كافية.',
      'افردي الطبقة الأولى وثبّتيها عند الذقن.',
      'أضيفي طبقة ثانية على الكتف الأيمن.',
      'أكملي بطبقة ثالثة على الكتف الأيسر وثبّتي الأطراف.',
    ],
  ),
  HijabStyle(
    id: 'cotton_color',
    name: 'قطن ملوّن',
    tag: 'سهل',
    minutes: 4,
    category: 'قطن',
    image: 'assets/images/style_cotton.jpg',
    dark: false,
    description:
        'قطن بلون هادئ مع لفة بسيطة تناسب العمل والدراسة، وتُنسّق بسهولة مع أي طقم.',
    steps: <String>[
      'افردي الطرحة وثبّتيها تحت الذقن.',
      'لفّي الطرف الأيمن حول الرقبة.',
      'أدخلي الطرف الأيسر تحت اللفة.',
      'ثبّتي بدبوس واحد فقط حتى لا تتغيّر اللفة.',
    ],
  ),
  HijabStyle(
    id: 'turban_wrap',
    name: 'توربان ملفوف',
    tag: 'سريع',
    minutes: 3,
    category: 'توربان',
    image: 'assets/images/style_turban.jpg',
    dark: true,
    description:
        'توربان بلفّة عريضة تعطي حجمًا جميلًا للأعلى، سريع التنفيذ ومريح طول اليوم.',
    steps: <String>[
      'استخدمي طرحة مطاطية لتثبيت الشعر.',
      'ارفعي الطرحة ولفّيها على شكل عمامة.',
      'ثبّتي نهاية اللفة داخل الطيّة.',
      'اسحبي الحجم من الأمام قليلًا.',
    ],
  ),
  HijabStyle(
    id: 'silk_royal',
    name: 'حيرير ملكي',
    tag: 'مميز',
    minutes: 6,
    category: 'حيرير',
    image: 'assets/images/style_silk.jpg',
    dark: true,
    description:
        'لفة حيرير فاخرة بطيّات عريضة على الكتف، تليق بالأعراس والمناسبات الكبيرة.',
    steps: <String>[
      'اختاري حيرير ثقيل قليلًا ليثبت الشكل.',
      'افرديه ثم ثبّتي الجهتين أسفل الذقن.',
      'اصنعي طيّة عريضة على الكتف وثبّتيها بدبوسين.',
      'أضيفي بروش صغير عند اللفة لإطلالة فخمة.',
    ],
  ),
  HijabStyle(
    id: 'event_wrap',
    name: 'لفة مناسبات',
    tag: 'فخم',
    minutes: 7,
    category: 'مناسبات',
    image: 'assets/images/style_silk.jpg',
    dark: true,
    description:
        'لفة مرفوعة عن الرقبة مع طيّات مرتبة، تبرز الإكسسوارات وتناسب الحفلات.',
    steps: <String>[
      'استخدمي طرحة طويلة وعريضة.',
      'ارفعي اللفة عن الرقبة وثبّتيها بدبوسين خفيين.',
      'رتّبي الطيّات على الكتف ببطء.',
      'أضيفي الحلي أو البروش عند نهاية اللفة.',
    ],
  ),
  HijabStyle(
    id: 'chiffon_light',
    name: 'شيفون خفيف',
    tag: 'مريح',
    minutes: 2,
    category: 'شيفون',
    image: 'assets/images/style_chiffon.jpg',
    dark: false,
    description:
        'أبسط لفة شيفون، طرف واحد على الكتف وتثبيت خفيف، مناسبة للصيف والسفر.',
    steps: <String>[
      'افردي الشيفون على الرأس مباشرة.',
      'ثبّتي عند الذقن بدبوس.',
      'ارمي طرفًا واحدًا على الكتف.',
      'اتركي الطرف الآخر حرًا خلف الكتف.',
    ],
  ),
];

/// The four styles shown on the home grid, in RTL grid order.
const List<String> kFeaturedIds = <String>['chiffon', 'silk', 'turban', 'cotton'];

HijabStyle styleById(String id) => kStyles.firstWhere((s) => s.id == id);

List<HijabStyle> stylesForCategory(String category) {
  if (category == 'الكل') return kStyles;
  return kStyles.where((s) => s.category == category).toList();
}

List<HijabStyle> searchStyles(String query) {
  final q = query.trim();
  if (q.isEmpty) return const <HijabStyle>[];
  return kStyles
      .where((s) =>
          s.name.contains(q) ||
          s.category.contains(q) ||
          s.tag.contains(q) ||
          s.description.contains(q))
      .toList();
}

/// Simple in-memory store for the saved styles and the notification badge.
class SavedStore extends ChangeNotifier {
  final Set<String> _ids = <String>{};

  Set<String> get ids => _ids;

  bool contains(String id) => _ids.contains(id);

  void toggle(String id) {
    if (!_ids.remove(id)) _ids.add(id);
    notifyListeners();
  }

  List<HijabStyle> get styles =>
      kStyles.where((s) => _ids.contains(s.id)).toList();
}

class SavedScope extends InheritedNotifier<SavedStore> {
  const SavedScope({super.key, required SavedStore store, required super.child})
      : super(notifier: store);

  static SavedStore of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<SavedScope>();
    return scope!.notifier!;
  }
}
