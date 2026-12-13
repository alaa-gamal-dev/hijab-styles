import 'package:flutter/material.dart';

/// One illustrated step of a wrap: the instruction plus its own illustration.
class StyleStep {
  const StyleStep({required this.text, required this.image});

  final String text;
  final String image;
}

class HijabStyle {
  const HijabStyle({
    required this.id,
    required this.name,
    required this.tag,
    required this.minutes,
    required this.category,
    required this.section,
    required this.image,
    required this.dark,
    required this.description,
    required this.sourceTitle,
    required this.sourceUrl,
    required this.steps,
  });

  final String id;
  final String name;
  final String tag;
  final int minutes;
  final String category;

  /// 'hijab' for head wraps, 'niqab' for face veils.
  final String section;
  final String image;
  final bool dark;
  final String description;
  final String sourceTitle;
  final String sourceUrl;
  final List<StyleStep> steps;

  bool get isNiqab => section == 'niqab';

  String get minutesLabel => '$minutes ${minutes <= 2 ? 'دقيقة' : 'دقائق'}';
}

const List<String> kCategories = <String>[
  'الكل',
  'نقاب',
  'حرير',
  'شيفون',
  'قطن',
  'توربان',
  'مناسبات',
];

const List<HijabStyle> kStyles = <HijabStyle>[
  HijabStyle(
    id: 'turkish',
    name: 'لفة تركية',
    tag: 'أنيق',
    minutes: 5,
    category: 'حرير',
    section: 'hijab',
    image: 'assets/images/styles/turkish_cover.jpg',
    dark: true,
    description: 'لفة مربعة ساتان فوق بندانة قطنية، تُثبَّت بدبابيس على الجانبين وتُعطي إطارًا ناعمًا للوجه مع حجم خفيف فوق الجبهة. الطريقة التركية المعتمدة على الإيشارب المربع.',
    sourceTitle: 'Wikipedia — Types of hijab (Türban) + Modefa/Armine square hijab tutorial',
    sourceUrl: 'https://en.wikipedia.org/wiki/Types_of_hijab',
    steps: <StyleStep>[
      StyleStep(
        text: 'ضعي البندانة القطنية على شعرك بالكامل، وأدخلي كل خصلة تحتها حتى لا يظهر أي شعر من الأمام أو الجانبين.',
        image: 'assets/images/styles/turkish_1.jpg',
      ),
      StyleStep(
        text: 'افتحي الإيشارب المربع على شكل مثلث كبير، وضعيه على الرأس بحيث يستقر الحرف العريض على مقدمة الجبهة ويتدلى الطرفان بالتساوي على الكتفين.',
        image: 'assets/images/styles/turkish_2.jpg',
      ),
      StyleStep(
        text: 'اضغطي الطرفين تحت الذقن وثبّتيهما بدبوس صغير، وافتحي فمك قليلًا أثناء التثبيت حتى تبقى مساحة لحركة الفك بعد اللف.',
        image: 'assets/images/styles/turkish_3.jpg',
      ),
      StyleStep(
        text: 'مرّري الطرف الأيمن إلى الخلف حول الرأس ثم أعيدي إلى الأمام فوق الكتف الأيسر، وثبّتيه بدبوس عند جانب الرأس.',
        image: 'assets/images/styles/turkish_4.jpg',
      ),
      StyleStep(
        text: 'اسحبي الطيّة الأمامية قليلًا لتصنعي حجمًا ناعمًا فوق الجبهة، وأدخلي الطرف المتبقي داخل اللفة على الكتف حتى لا يظهر طرف سائب.',
        image: 'assets/images/styles/turkish_5.jpg',
      ),
    ],
  ),
  HijabStyle(
    id: 'amira',
    name: 'أميرة (قطعتان)',
    tag: 'سهل',
    minutes: 2,
    category: 'قطن',
    section: 'hijab',
    image: 'assets/images/styles/amira_cover.jpg',
    dark: false,
    description: 'حجاب الأميرة قطعتان: قبعة مطاطية ضيقة وطرحة أنبوبية تُسحب فوقها. لا يحتاج دبابيس ولا لف، ويُعرف في المراجع الإنجليزية بـ al-Amira.',
    sourceTitle:
        'Wikipedia — Types of hijab (al-Amira) + wikiHow — Put On a Hijab',
    sourceUrl: 'https://en.wikipedia.org/wiki/Types_of_hijab',
    steps: <StyleStep>[
      StyleStep(
        text: 'اسحبي القبعة المطاطية على الرأس مثل عصابة عريضة، بحيث تغطي منحنى الجبهة وأعلى الأذنين وكل الشعر.',
        image: 'assets/images/styles/amira_1.jpg',
      ),
      StyleStep(
        text: 'تأكدي أن حافة القبعة الأمامية مستقيمة فوق الجبهة بمقدار إصبعين، وأن الأذنين مغطاة تمامًا.',
        image: 'assets/images/styles/amira_2.jpg',
      ),
      StyleStep(
        text: 'اجمعي الطرحة الأنبوبية بيديك من الحافة السفلية وافتحيها على شكل دائرة واسعة أمام وجهك.',
        image: 'assets/images/styles/amira_3.jpg',
      ),
      StyleStep(
        text: 'اسحبي الطرحة الأنبوبية من أعلى الرأس إلى الأسفل دفعة واحدة، حتى تستقر على القبعة وتحيط بالرقبة والكتفين.',
        image: 'assets/images/styles/amira_4.jpg',
      ),
      StyleStep(
        text: 'افردي الطرحة على الكتفين وثبّتي الطيّة الأمامية عند الذقن بأصابعك دون شدّ، حتى تأخذ شكلًا مستديرًا مرتبًا.',
        image: 'assets/images/styles/amira_5.jpg',
      ),
    ],
  ),
  HijabStyle(
    id: 'shayla',
    name: 'شيلة خليجية',
    tag: 'فخم',
    minutes: 3,
    category: 'شيفون',
    section: 'hijab',
    image: 'assets/images/styles/shayla_cover.jpg',
    dark: true,
    description: 'الشيلة شال مستطيل طويل يُلف حول الرأس ويُثبّت تثبيتًا خفيفًا، ثم يُسحب الطرف الأطول تحت الذقن إلى الكتف المقابل ليترك انسدالًا خليجيًا على الظهر. تنتشر في دول الخليج وتُلبس عادة مع العباية.',
    sourceTitle: 'Uluwia — How to Wear a Sheila (Shayla): Khaleeji styles + Wikipedia — Shayla',
    sourceUrl: 'https://uluwia.com/blog/how-to-wear-a-sheila',
    steps: <StyleStep>[
      StyleStep(
        text: 'البسي بندانة أو قبعة ضيقة أولًا، فهي تمنع الشيلة من الانزلاق وتحفظ الشعر تحت القماش.',
        image: 'assets/images/styles/shayla_1.jpg',
      ),
      StyleStep(
        text: 'افتحي الشيلة المستطيلة على رأسك مع ترك جانب أطول من الآخر بوضوح؛ الجانب الأطول هو الذي سيُلف.',
        image: 'assets/images/styles/shayla_2.jpg',
      ),
      StyleStep(
        text: 'ثبّتي الشيلة تثبيتًا خفيفًا تحت الذقن أو على الجانب بدبوس صغير حتى تستقر قبل اللف.',
        image: 'assets/images/styles/shayla_3.jpg',
      ),
      StyleStep(
        text: 'خذي الجانب الأطول ومرّريه تحت الذقن ثم فوق الكتف المقابل، واتركي الطرف ينزل على الظهر.',
        image: 'assets/images/styles/shayla_4.jpg',
      ),
      StyleStep(
        text: 'اضبطي المقدمة حتى تحيط بالوجه بالتساوي، ثم ثبّتي الطرف عند الكتف بدبوس صغير إن كان الجو عاصفًا.',
        image: 'assets/images/styles/shayla_5.jpg',
      ),
    ],
  ),
  HijabStyle(
    id: 'egyptian',
    name: 'لفة مصرية',
    tag: 'مريح',
    minutes: 4,
    category: 'قطن',
    section: 'hijab',
    image: 'assets/images/styles/egyptian_cover.jpg',
    dark: false,
    description: 'اللفة المصرية تعتمد على طرحة قطنية طويلة تُشد حول الوجه وتُلف حول الرأس بدون دبابيس، ثم يُدار الطرف الأقصر حول الرقبة ويُدخل الطرفان داخل السترة. من أشهر اللفات اليومية في مصر.',
    sourceTitle: 'Emma — أفضل 5 لفات حجاب مصرية (لفة الحجاب القطن)',
    sourceUrl: 'https://youremma.com/en-ma/blogs/news/%D8%A3%D9%81%D8%B6%D9%84-5-%D9%84%D9%81%D8%A7%D8%AA-%D8%AD%D8%AC%D8%A7%D8%A8-%D9%85%D8%B5%D8%B1%D9%8A%D8%A9',
    steps: <StyleStep>[
      StyleStep(
        text: 'ضعي الطرحة القطنية على رأسك بحيث يكون أحد الجانبين أطول بكثير من الآخر، والجانب القصير على الكتف الذي تفضّلينه.',
        image: 'assets/images/styles/egyptian_1.jpg',
      ),
      StyleStep(
        text: 'شدّي القماش حول الوجه وأمسكي الطرفين تحت الذقن بإحدى يديك بدلًا من الدبابيس.',
        image: 'assets/images/styles/egyptian_2.jpg',
      ),
      StyleStep(
        text: 'أثناء إمساك الطرفين، خذي الجانب الأطول ولفّيه حول رأسك من الخلف حتى يعود إلى أعلى الرأس.',
        image: 'assets/images/styles/egyptian_3.jpg',
      ),
      StyleStep(
        text: 'اطوي هذا الطرف من الخلف فوق الرأس حتى يلتقي بالحافة الأخرى عند القمة، كأنك تطوين الطرحة طوليًا.',
        image: 'assets/images/styles/egyptian_4.jpg',
      ),
      StyleStep(
        text: 'خذي الطرف الأقصر ولفّيه حول رقبتك مرة واحدة، ثم أدخلي الطرفين داخل السترة أو القميص حتى لا يظهر أي طرف سائب.',
        image: 'assets/images/styles/egyptian_5.jpg',
      ),
    ],
  ),
  HijabStyle(
    id: 'moroccan',
    name: 'لفة مغربية',
    tag: 'أنيق',
    minutes: 4,
    category: 'حرير',
    section: 'hijab',
    image: 'assets/images/styles/moroccan_cover.jpg',
    dark: true,
    description: 'الطريقة المغربية تعتمد على شالين: بندانه صغيرة تغطي منبت الشعر كعصابة، ثم شال كبير يُثبَّت تحت الذقن ويُرفع طرفه الأيمن إلى أعلى الرأس ويُثبَّت بدبوس مخفي. مظهر مرتب وواسع على الكتفين.',
    sourceTitle:
        'Princesse Foulard — Comment mettre, nouer le foulard marocain',
    sourceUrl:
        'https://www.princessefoulard.com/blog/hijab/nouer-foulard-marocain/',
    steps: <StyleStep>[
      StyleStep(
        text: 'ضعي البندانه الصغيرة على منبت الشعر مثل عصابة، بحيث تظهر قليلًا على الجبهة وتغطي كل الشعر الأمامي.',
        image: 'assets/images/styles/moroccan_1.jpg',
      ),
      StyleStep(
        text: 'خذي الشال المستطيل الكبير وغطّي به الرأس بالكامل، وأدخلي الأطراف تحت البندانه من الأمام والخلف.',
        image: 'assets/images/styles/moroccan_2.jpg',
      ),
      StyleStep(
        text: 'مرّري الطرفين تحت الذقن وامسكيهما بيد واحدة، ثم أدخلي الطرف الأيمن تحت الذقن وارفعيه إلى أعلى الرأس من الخلف.',
        image: 'assets/images/styles/moroccan_3.jpg',
      ),
      StyleStep(
        text: 'ثبّتي الطرف المرفوع بدبوس صغير مخفي داخل ثنايا القماش عند أعلى الرأس.',
        image: 'assets/images/styles/moroccan_4.jpg',
      ),
      StyleStep(
        text: 'أعيدي الطرف الأيسر إلى الأمام واسحبيه على الكتف بشكل واسع، ثم اضبطي الطيّات حتى تأخذ اللفة شكلًا متموجًا مرتبًا.',
        image: 'assets/images/styles/moroccan_5.jpg',
      ),
    ],
  ),
  HijabStyle(
    id: 'turban',
    name: 'توربان',
    tag: 'سريع',
    minutes: 3,
    category: 'توربان',
    section: 'hijab',
    image: 'assets/images/styles/turban_cover.jpg',
    dark: true,
    description: 'التوربان يُلف على شكل عمامة بعقدة عند أعلى الرأس، ويترك الرقبة والأذنين مكشوفتين، ويمكن تغطية الرقبة بشال ثانٍ. يُعرف في التركية بـ«توربان» وهو نمط عصري سريع.',
    sourceTitle: 'Muskajahan — Quick and simple turban hijab tutorial + Wikipedia — Türban',
    sourceUrl: 'https://muskajahan.com/2015/06/quick-and-simple-turban-hijab-tutorial-hijab-fashion-blog/',
    steps: <StyleStep>[
      StyleStep(
        text: 'ضعي الشال الأول على رأسك بشكل غير متساوٍ: ثلاثة أرباع القماش على جانب وربعه على الجانب الآخر، وثبّتيه بدبوس.',
        image: 'assets/images/styles/turban_1.jpg',
      ),
      StyleStep(
        text: 'خذي الشال الثاني وضعيه بالتساوي على الرأس فوق الأول، واعقدي طرفيه عقدة صغيرة عند أعلى الرأس أو عند مؤخرة الرقبة.',
        image: 'assets/images/styles/turban_2.jpg',
      ),
      StyleStep(
        text: 'برمي الطرف الأقصر من العقدة ولفّيه على شكل حبل، ثم أدخليه في الجزء الخلفي من التوربان.',
        image: 'assets/images/styles/turban_3.jpg',
      ),
      StyleStep(
        text: 'برمي الطرف الأطول ولفّيه خلف الرأس، ثم أدخليه في جانب التوربان حتى تختفي نهايته.',
        image: 'assets/images/styles/turban_4.jpg',
      ),
      StyleStep(
        text: 'اضبطي الطيّات فوق الجبهة، ثم لفّي الشال الأول حول الرقبة إذا رغبت في تغطيتها.',
        image: 'assets/images/styles/turban_5.jpg',
      ),
    ],
  ),
  HijabStyle(
    id: 'square',
    name: 'مربع مطوي',
    tag: 'كلاسيكي',
    minutes: 3,
    category: 'قطن',
    section: 'hijab',
    image: 'assets/images/styles/square_cover.jpg',
    dark: false,
    description: 'الطريقة الكلاسيكية للإيشارب المربع: يُطوى قطرًا ليصبح مثلثًا، يُوضع على الرأس بحيث يقع الحرف العريض على الجبهة، ثم يُثبَّت تحت الذقن وتُعبر الأطراف حول الرقبة وتُدبَّس خلف الرأس.',
    sourceTitle: 'wikiHow — Put On a Hijab (square scarf) + Um Anas — How to tie square hijab',
    sourceUrl: 'https://www.wikihow.com/Put-On-a-Hijab',
    steps: <StyleStep>[
      StyleStep(
        text: 'اختاري إيشاربًا مربعًا من 90 إلى 110 سم، واكويه على سطح مستوٍ حتى تختفي التجاعيد قبل الطي.',
        image: 'assets/images/styles/square_1.jpg',
      ),
      StyleStep(
        text: 'اطوي الزاوية العليا اليمنى إلى الزاوية السفلى اليسرى، فيصبح الإيشارب مثلثًا متساوي الضلعين.',
        image: 'assets/images/styles/square_2.jpg',
      ),
      StyleStep(
        text: 'ضعي المثلث على رأسك بحيث يقع الحرف العريض على مقدمة الجبهة والزاويتان تنسدلان على الكتفين، والزاوية الثالثة خلف الرأس.',
        image: 'assets/images/styles/square_3.jpg',
      ),
      StyleStep(
        text: 'اضغطي حافتي القماش تحت الذقن وثبّتيهما بدبوس، مع فتح الفم قليلًا حتى يبقى مكان لحركة الفك.',
        image: 'assets/images/styles/square_4.jpg',
      ),
      StyleStep(
        text: 'اعقدي الزاويتين أمام الرقبة واحدة فوق الأخرى، ثم دبّسي أطرافهما خلف الرأس وأسدلي الزاوية الخلفية فوق مكان الدبابيس.',
        image: 'assets/images/styles/square_5.jpg',
      ),
    ],
  ),
  HijabStyle(
    id: 'jersey',
    name: 'جيرسي بلا دبابيس',
    tag: 'سريع',
    minutes: 2,
    category: 'قطن',
    section: 'hijab',
    image: 'assets/images/styles/jersey_cover.jpg',
    dark: false,
    description: 'لفة الجيرسي المرنة التي لا تحتاج دبابيس: تُشد الطرحة حول الوجه، يُدار جانب فوق الرأس، ويُدخل الطرف الأخير داخل السترة. من أسرع اللفات وأكثرها ثباتًا في الحركة.',
    sourceTitle: 'Haute Hijab — 3 Hijab Styles Guide (Jersey wrap)',
    sourceUrl: 'https://blog.hautehijab.com/post/3-hijab-styles-guide-step-by-step-with-pictures',
    steps: <StyleStep>[
      StyleStep(
        text: 'البسي طرحة جيرسي مرنة طويلة، وضعيها على الرأس بحيث تحيط بالوجه من الجانبين وتترك طرفًا أطول على كتف واحد.',
        image: 'assets/images/styles/jersey_1.jpg',
      ),
      StyleStep(
        text: 'شدّي القماش برفق حول الرقبة وأمسكيه عند الذقن بيدك، فالجيرسي يثبت نفسه بدون دبوس.',
        image: 'assets/images/styles/jersey_2.jpg',
      ),
      StyleStep(
        text: 'خذي الجانب الأطول ومرّريه فوق الرأس إلى الجهة المقابلة، بحيث يغطي أعلى الرأس بالكامل.',
        image: 'assets/images/styles/jersey_3.jpg',
      ),
      StyleStep(
        text: 'اسحبي الطرف الذي مرّرته إلى الأسفل، ثم لفّي الجانب المتبقي حول الجهة المقابلة من الرقبة.',
        image: 'assets/images/styles/jersey_4.jpg',
      ),
      StyleStep(
        text: 'أدخلي الطرف الأخير داخل السترة أو تحت حافة اللفة، ثم اضبطي الوجه حتى يحيط بالتساوي.',
        image: 'assets/images/styles/jersey_5.jpg',
      ),
    ],
  ),
  HijabStyle(
    id: 'pashmina',
    name: 'بشمينا',
    tag: 'مريح',
    minutes: 4,
    category: 'حرير',
    section: 'hijab',
    image: 'assets/images/styles/pashmina_cover.jpg',
    dark: false,
    description: 'لفة البشمينا الواسعة تعتمد على ثلاث نقاط: بندانة مناسبة، نقطة تثبيت تحت الذقن، وموازنة طول الجانبين قبل اللف. النتيجة انسدال ناعم يغطي الصدر والكتفين.',
    sourceTitle: 'Harraku — Neat and Easy Pashmina Hijab Tutorial in 5 Steps',
    sourceUrl: 'https://harraku.com/en/blogs/news/tutorial-hijab-pashmina',
    steps: <StyleStep>[
      StyleStep(
        text: 'البسي بندانة قطنية تغطي الشعر والأذنين وتصل إلى الرقبة؛ البندانة القطنية تمنع البشمينا الناعمة من الانزلاق.',
        image: 'assets/images/styles/pashmina_1.jpg',
      ),
      StyleStep(
        text: 'افتحي البشمينا على رأسك مع جعل جانب أطول من الآخر بوضوح، فهذا الجانب هو الذي سيُلف أو يُسدل.',
        image: 'assets/images/styles/pashmina_2.jpg',
      ),
      StyleStep(
        text: 'اجمعي الطرفين تحت الذقن وثبّتيهما بدبوس أو مغناطيس حجاب، فالمغناطيس لا يترك ثقوبًا في القماش.',
        image: 'assets/images/styles/pashmina_3.jpg',
      ),
      StyleStep(
        text: 'اسحبي نقطة التثبيت قليلًا لتضبطيها، ثم مرّري الجانب الأطول على الكتف المقابل وأسدليه على الصدر.',
        image: 'assets/images/styles/pashmina_4.jpg',
      ),
      StyleStep(
        text: 'افردي الثنايا بأصابعك حتى تنسدل البشمينا بشكل ناعم، ثم ثبّتي أي طيّة زائدة بدبوس خفي عند الكتف.',
        image: 'assets/images/styles/pashmina_5.jpg',
      ),
    ],
  ),
  HijabStyle(
    id: 'bridal',
    name: 'حجاب عروس',
    tag: 'مناسبات',
    minutes: 8,
    category: 'مناسبات',
    section: 'hijab',
    image: 'assets/images/styles/bridal_cover.jpg',
    dark: true,
    description: 'حجاب العروس يبدأ من لفة يومية مألوفة، ثم يُرفع بالحجم والطيّات ويُزيَّن بعقد أو بروش صغير. الطريقة المعتمدة: بندانة، إطار للوجه، ثم تثبيت العقد بحيث تظهر تفاصيله من الأمام.',
    sourceTitle: 'Silq Rose — How to Style Your Bridal Hijab (necklace method)',
    sourceUrl: 'https://silqrose.com/how-to-style-your-bridal-hijab/',
    steps: <StyleStep>[
      StyleStep(
        text: 'ابدئي ببندانة أو حجاب داخلي يغطي الشعر تمامًا، ثم افتحي طرحة الساتان أو الشيفون المطرزة حول وجهك.',
        image: 'assets/images/styles/bridal_1.jpg',
      ),
      StyleStep(
        text: 'ثبّتي الطرفين تحت الذقن بدبوس صغير، واحرصي على أن يكون الإطار حول الوجه متساويًا من الجانبين.',
        image: 'assets/images/styles/bridal_2.jpg',
      ),
      StyleStep(
        text: 'ارفعي الطرف الأطول إلى أعلى الرأس وثبّتيه بدبوسين، ثم اسحبي القماش لتصنعي حجمًا مرتفعًا فوق الجبهة.',
        image: 'assets/images/styles/bridal_3.jpg',
      ),
      StyleStep(
        text: 'رتّبي الطيّات على الكتف الأيسر واحدة فوق الأخرى، وثبّتيها بدبابيس خفية حتى تبدو كالموجة.',
        image: 'assets/images/styles/bridal_4.jpg',
      ),
      StyleStep(
        text: 'ضعي عقدًا رفيعًا أو بروشًا صغيرًا على اللفة الأمامية وثبّتيه بدبوسين، ثم اضبطي الطرحه حتى تنسدل على الكتف بحرية.',
        image: 'assets/images/styles/bridal_5.jpg',
      ),
    ],
  ),
  HijabStyle(
    id: 'niqab_half',
    name: 'نقاب نصفي',
    tag: 'سهل',
    minutes: 2,
    category: 'نقاب',
    section: 'niqab',
    image: 'assets/images/styles/niqab_half_cover.jpg',
    dark: true,
    description: 'النقاب النصفي قطعة واحدة تغطي من جسر الأنف إلى أسفل، برباطين يُعقدان خلف الرأس، ويُلبس فوق الحجاب أو تحته. أخف أنواع النقاب وأسهلها في الارتداع والرفع.',
    sourceTitle:
        'Veil & Virtue — The Niqab Guide (half niqab) + Wikipedia — Niqab',
    sourceUrl: 'https://veilandvirtue.com/blogs/blog/the-niqab-guide',
    steps: <StyleStep>[
      StyleStep(
        text: 'البسي الحجاب أو الشيلة أولًا وأحكمي تثبيتها، فالنقاب النصفي يُبنى فوقها ويستند إليها.',
        image: 'assets/images/styles/niqab_half_1.jpg',
      ),
      StyleStep(
        text: 'ضعي النقاب النصفي على وجهك بحيث تستقر حافته العليا على جسر الأنف تحت العينين مباشرة.',
        image: 'assets/images/styles/niqab_half_2.jpg',
      ),
      StyleStep(
        text: 'مرّري الرباطين إلى خلف الرأس واعقديهما عقدة صغيرة عند مؤخرة الرأس فوق الحجاب.',
        image: 'assets/images/styles/niqab_half_3.jpg',
      ),
      StyleStep(
        text: 'اسحبي الحافة السفلية للنقاب حتى تنسدل على الصدر بانسيابية، واضبطي العرض على جانبي الوجه.',
        image: 'assets/images/styles/niqab_half_4.jpg',
      ),
      StyleStep(
        text: 'تأكدي أن النقاب ثابت مع الحجاب ولا يتحرك مع الكلام، ويمكن رفعه بسهولة عند الأكل أو الشرب.',
        image: 'assets/images/styles/niqab_half_5.jpg',
      ),
    ],
  ),
  HijabStyle(
    id: 'niqab_gulf',
    name: 'نقاب خليجي',
    tag: 'مرتب',
    minutes: 3,
    category: 'نقاب',
    section: 'niqab',
    image: 'assets/images/styles/niqab_gulf_cover.jpg',
    dark: true,
    description: 'النقاب الخليجي طبقة واحدة: شريط على الجبهة بأربطة عريضة على الجانبين، يتصل به قماش شيفون رقيق ينسدل من الأنف إلى الصدر، مع فتحة عينين واسعة. شائع في دول الخليج لثباته.',
    sourceTitle: 'Veil & Virtue — The Niqab Guide (single layer niqab)',
    sourceUrl: 'https://veilandvirtue.com/blogs/blog/the-niqab-guide',
    steps: <StyleStep>[
      StyleStep(
        text:
            'البسي الحجاب أو الخمار أولًا، فالنقاب الخليجي يُلبس فوقه دائمًا.',
        image: 'assets/images/styles/niqab_gulf_1.jpg',
      ),
      StyleStep(
        text: 'ضعي شريط الجبهة فوق حاجبيك مباشرة، بحيث يغطي الشريط الحاجبين ويترك الجبهة مغطاة.',
        image: 'assets/images/styles/niqab_gulf_2.jpg',
      ),
      StyleStep(
        text: 'خذي الأربطة العريضة إلى خلف الرأس واربطيها عقدة مسطحة، مع شدّ معتدل لا يضغط على الرأس.',
        image: 'assets/images/styles/niqab_gulf_3.jpg',
      ),
      StyleStep(
        text: 'اضبطي فتحة العينين حتى تصبح واسعة بما يكفي للرؤية المريحة، وأزيلي أي طيّة فوق العين.',
        image: 'assets/images/styles/niqab_gulf_4.jpg',
      ),
      StyleStep(
        text: 'اسحبي طبقة الشيفون من أعلى الأنف حتى تنسدل على الفم والصدر بشكل مستقيم.',
        image: 'assets/images/styles/niqab_gulf_5.jpg',
      ),
    ],
  ),
  HijabStyle(
    id: 'niqab_saudi',
    name: 'نقاب سعودي',
    tag: 'كلاسيكي',
    minutes: 3,
    category: 'نقاب',
    section: 'niqab',
    image: 'assets/images/styles/niqab_saudi_cover.jpg',
    dark: true,
    description: 'النقاب السعودي يتميز بشريط جبهة مقوّى (بكلة) يمنح شكلًا حادًا ومرتبًا، وفتحة عينين طولية يشدّها خيط أو شريط رفيع. الطريقة الأشهر في السعودية.',
    sourceTitle: 'Uluwia — Types of Niqab Explained (Saudi niqab) + Wikipedia — Niqab (Saudi style)',
    sourceUrl: 'https://uluwia.com/blog/niqab-types-explained',
    steps: <StyleStep>[
      StyleStep(
        text: 'البسي طاقية أو حجابًا محكمًا أولًا، فالشريط المقوّى يحتاج قاعدة ثابتة حتى لا ينزلق.',
        image: 'assets/images/styles/niqab_saudi_1.jpg',
      ),
      StyleStep(
        text: 'ضعي الشريط المقوّى (البكلة) على الجبهة فوق الحاجبين، واضغطيه حتى يستقر بشكل أفقي تمامًا.',
        image: 'assets/images/styles/niqab_saudi_2.jpg',
      ),
      StyleStep(
        text: 'مرّري الخيط أو الرباط الرفيع إلى خلف الرأس واربطيه، ثم أعيدي الشريط إلى وضعه الأفقي إن تحرك.',
        image: 'assets/images/styles/niqab_saudi_3.jpg',
      ),
      StyleStep(
        text: 'اسحبي الفتحة الطولية للعينين حتى تأخذ شكل الشق الواسع، واضبطي شدّ الخيط حتى تبقى مفتوحة.',
        image: 'assets/images/styles/niqab_saudi_4.jpg',
      ),
      StyleStep(
        text: 'اسحبي القماش على الأنف والفم حتى ينسدل على الصدر، وتأكدي أن الحافة السفلية مستقيمة.',
        image: 'assets/images/styles/niqab_saudi_5.jpg',
      ),
    ],
  ),
  HijabStyle(
    id: 'niqab_double',
    name: 'نقاب بطبقتين',
    tag: 'مناسبات',
    minutes: 4,
    category: 'نقاب',
    section: 'niqab',
    image: 'assets/images/styles/niqab_double_cover.jpg',
    dark: true,
    description: 'النقاب بطبقتين يضيف طبقة شيفون ثانية فوق الأولى: يمكن إنزالها لتغطية العينين بالكامل أو رفعها فوق الرأس. مرن للمناسبات ويُستخدم كثيرًا عند وضع المكياج.',
    sourceTitle: 'Veil & Virtue — The Niqab Guide (double layer niqab)',
    sourceUrl: 'https://veilandvirtue.com/blogs/blog/the-niqab-guide',
    steps: <StyleStep>[
      StyleStep(
        text: 'البسي الحجاب أولًا وأحكميه، ثم ضعي الطبقة الأولى من النقاب على الجبهة واربطي أربطتها خلف الرأس.',
        image: 'assets/images/styles/niqab_double_1.jpg',
      ),
      StyleStep(
        text: 'اضبطي فتحة العينين في الطبقة الأولى حتى ترين بوضوح، فهي القاعدة التي ستُبنى عليها الطبقة الثانية.',
        image: 'assets/images/styles/niqab_double_2.jpg',
      ),
      StyleStep(
        text: 'افردي الطبقة الثانية من الشيفون فوق الأولى وتأكدي أن طرفها العلوي مثبت عند نفس الشريط.',
        image: 'assets/images/styles/niqab_double_3.jpg',
      ),
      StyleStep(
        text: 'أنزلي الطبقة الثانية على العينين لتغطيتهما بالكامل، وافرديها حتى لا تبقى أي طيّة أمام العين.',
        image: 'assets/images/styles/niqab_double_4.jpg',
      ),
      StyleStep(
        text: 'عند الحاجة ارفعي الطبقة الثانية إلى أعلى الرأس وثبّتيها بدبوس صغير، فيظهر النقاب بطبقة واحدة.',
        image: 'assets/images/styles/niqab_double_5.jpg',
      ),
    ],
  ),
  HijabStyle(
    id: 'niqab_butterfly',
    name: 'نقاب فراشة',
    tag: 'صيفي',
    minutes: 3,
    category: 'نقاب',
    section: 'niqab',
    image: 'assets/images/styles/niqab_butterfly_cover.jpg',
    dark: true,
    description: 'النقاب الفراشة (الواسع) بلوح أمامي يمتد خارج الوجنتين، فيترك مسافة هواء بين القماش والوجه تجعله أبرد وأسهل في التنفس، ويثبت بمطاط على شكل طاقية.',
    sourceTitle: 'Miraal Abayas — Niqab Styles For Women (butterfly niqab)',
    sourceUrl: 'https://miraalabayas.com/blogs/miraal-fashion-journal-abaya-hijab-trends/niqab-styles-for-women',
    steps: <StyleStep>[
      StyleStep(
        text: 'البسي طاقية أو بندانة قطنية تغطي الشعر بالكامل، فالنقاب الفراشة يعتمد على مطاط ثابت حول الرأس.',
        image: 'assets/images/styles/niqab_butterfly_1.jpg',
      ),
      StyleStep(
        text: 'ضعي النقاب بحيث يمتد لوحه الأمامي العريض خارج الوجنتين من الجانبين، لا ملتصقًا بالوجه.',
        image: 'assets/images/styles/niqab_butterfly_2.jpg',
      ),
      StyleStep(
        text: 'اسحبي المطاط أو الرباط إلى خلف الرأس وأحكميه حتى يستقر النقاب دون ضغط على الأنف.',
        image: 'assets/images/styles/niqab_butterfly_3.jpg',
      ),
      StyleStep(
        text: 'افتحي فتحة العينين واضبطي المسافة بين القماش والوجه حتى تبقى مفتوحة عند الحركة.',
        image: 'assets/images/styles/niqab_butterfly_4.jpg',
      ),
      StyleStep(
        text: 'اسحبي الطرف السفلي حتى ينسدل على الصدر بشكل مستقيم، ثم اضبطي العرض من الجانبين.',
        image: 'assets/images/styles/niqab_butterfly_5.jpg',
      ),
    ],
  ),
  HijabStyle(
    id: 'niqab_flap',
    name: 'نقاب بفلاب',
    tag: 'عملي',
    minutes: 3,
    category: 'نقاب',
    section: 'niqab',
    image: 'assets/images/styles/niqab_flap_cover.jpg',
    dark: true,
    description: 'النقاب بالفلاب له طبقة علوية تُرفع عند الحاجة وتُنزل عند الظهور أمام الناس، دون خلع النقاب أو إعادة تثبيت الدبابيس. مناسب للعمل والدراسة.',
    sourceTitle:
        'Miraal Abayas — Niqab Styles (flip niqab) + Uluwia — flap niqab',
    sourceUrl: 'https://miraalabayas.com/blogs/miraal-fashion-journal-abaya-hijab-trends/niqab-styles-for-women',
    steps: <StyleStep>[
      StyleStep(
        text: 'البسي الحجاب أولًا، ثم ضعي شريط النقاب على الجبهة فوق الحاجبين واربطي أطرافه خلف الرأس.',
        image: 'assets/images/styles/niqab_flap_1.jpg',
      ),
      StyleStep(
        text: 'اضبطي فتحة العينين في الطبقة الأساسية حتى ترين بوضوح من خلالها.',
        image: 'assets/images/styles/niqab_flap_2.jpg',
      ),
      StyleStep(
        text: 'ارفعي الفلاب (الطبقة العلوية) إلى أعلى الرأس وثبّتيه مؤقتًا بدبوس صغير عند القمة.',
        image: 'assets/images/styles/niqab_flap_3.jpg',
      ),
      StyleStep(
        text: 'عند الحاجة إلى التغطية الكاملة، فكّي الدبوس وأنزلي الفلاب ببطء حتى يستقر فوق فتحة العينين.',
        image: 'assets/images/styles/niqab_flap_4.jpg',
      ),
      StyleStep(
        text: 'اسحبي حافة الفلاب حتى تتساوى مع باقي القماش، وتأكدي أن التنفس مريح وأن القماش لا يلتصق بالأنف.',
        image: 'assets/images/styles/niqab_flap_5.jpg',
      ),
    ],
  ),
  HijabStyle(
    id: 'niqab_one_eye',
    name: 'نقاب عين واحدة',
    tag: 'محتشم',
    minutes: 4,
    category: 'نقاب',
    section: 'niqab',
    image: 'assets/images/styles/niqab_one_eye_cover.jpg',
    dark: true,
    description: 'نقاب بفتحة أفقية واحدة ضيقة على مستوى العينين، يغطي الوجه كله تقريبًا ويترك رؤية محدودة من شق واحد. أكثر الأنواع سترًا وينتشر في البيئات المحافظة.',
    sourceTitle:
        'Wikipedia — Niqab (Saudi one-eye style) + Adwa — أنواع النقاب',
    sourceUrl: 'https://en.wikipedia.org/wiki/Niqab',
    steps: <StyleStep>[
      StyleStep(
        text: 'البسي الحجاب أو الخمار أولًا وأحكمي تغطية الشعر والرقبة، فالنقاب هنا يغطي الوجه كله.',
        image: 'assets/images/styles/niqab_one_eye_1.jpg',
      ),
      StyleStep(
        text: 'ضعي النقاب على الوجه بحيث يغطي الجبهة والوجنتين والذقن، والفتحة الضيقة في مستوى العينين.',
        image: 'assets/images/styles/niqab_one_eye_2.jpg',
      ),
      StyleStep(
        text: 'مرّري الرباط إلى خلف الرأس واربطيه عقدة مسطحة، مع شدّ معتدل حتى لا ينزلق القماش.',
        image: 'assets/images/styles/niqab_one_eye_3.jpg',
      ),
      StyleStep(
        text: 'اضبطي الفتحة الضيقة حتى تصبح أفقية تمامًا وعلى مستوى نظرك، واسحبي القماش بعيدًا عن العين.',
        image: 'assets/images/styles/niqab_one_eye_4.jpg',
      ),
      StyleStep(
        text: 'اسحبي الحافة السفلية لتنسدل على الصدر، ثم اضبطي الطيّات عند جانبي الوجه حتى يستقر النقاب.',
        image: 'assets/images/styles/niqab_one_eye_5.jpg',
      ),
    ],
  ),
  HijabStyle(
    id: 'niqab_triangle',
    name: 'نقاب مثلث',
    tag: 'خفيف',
    minutes: 3,
    category: 'نقاب',
    section: 'niqab',
    image: 'assets/images/styles/niqab_triangle_cover.jpg',
    dark: true,
    description: 'النقاب المثلث قطعة على شكل مثلث تُوضع زاويته عند جسر الأنف وينسدل باقي القماش على الصدر، ويُربط طرفاه خلف الرأس. خفيف على الوجه ويناسب الأجواء الحارة.',
    sourceTitle: 'Adwa — أنواع النقاب (النقاب المثلث)',
    sourceUrl: 'https://adawbrand.com/blog/%D8%A3%D9%86%D9%88%D8%A7%D8%B9-%D8%A7%D9%84%D9%86%D9%82%D8%A7%D8%A8/a-1034646863',
    steps: <StyleStep>[
      StyleStep(
        text: 'البسي الحجاب أولًا وأحكميه، ثم افتحي النقاب المثلث أمامك وحدّدي زاويته العليا.',
        image: 'assets/images/styles/niqab_triangle_1.jpg',
      ),
      StyleStep(
        text: 'ضعي الزاوية العليا عند جسر الأنف تحت العينين مباشرة، واتركي القاعدة العريضة تنسدل على الصدر.',
        image: 'assets/images/styles/niqab_triangle_2.jpg',
      ),
      StyleStep(
        text: 'مرّري الطرفين الجانبيين إلى خلف الرأس واربطيهما عقدة صغيرة فوق الحجاب.',
        image: 'assets/images/styles/niqab_triangle_3.jpg',
      ),
      StyleStep(
        text: 'اضبطي الحافة العلوية حتى تستقر أسفل العينين بخط مستقيم، واسحبي القماش بعيدًا عن الأنف.',
        image: 'assets/images/styles/niqab_triangle_4.jpg',
      ),
      StyleStep(
        text: 'اسحبي الطرف السفلي على الصدر وافردي الطيّات، ثم تأكدي أن الأطراف مخفية تحت الحجاب.',
        image: 'assets/images/styles/niqab_triangle_5.jpg',
      ),
    ],
  ),
];

/// The four hijab styles shown on the home grid, in RTL grid order.
const List<String> kFeaturedIds = <String>[
  'turkish',
  'shayla',
  'turban',
  'egyptian',
];

/// The niqab styles shown in the home niqab row.
const List<String> kNiqabIds = <String>[
  'niqab_half',
  'niqab_gulf',
  'niqab_saudi',
  'niqab_double',
  'niqab_butterfly',
  'niqab_flap',
  'niqab_one_eye',
  'niqab_triangle',
];

HijabStyle styleById(String id) => kStyles.firstWhere((s) => s.id == id);

List<HijabStyle> hijabStyles() =>
    kStyles.where((HijabStyle s) => !s.isNiqab).toList();

List<HijabStyle> niqabStyles() =>
    kStyles.where((HijabStyle s) => s.isNiqab).toList();

List<HijabStyle> stylesForCategory(String category) {
  if (category == 'الكل') return kStyles;
  if (category == 'نقاب') return niqabStyles();
  return kStyles
      .where((HijabStyle s) => !s.isNiqab && s.category == category)
      .toList();
}

List<HijabStyle> searchStyles(String query) {
  final String q = query.trim();
  if (q.isEmpty) return const <HijabStyle>[];
  return kStyles
      .where(
        (HijabStyle s) =>
            s.name.contains(q) ||
            s.category.contains(q) ||
            s.tag.contains(q) ||
            s.description.contains(q) ||
            s.sourceTitle.contains(q),
      )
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
