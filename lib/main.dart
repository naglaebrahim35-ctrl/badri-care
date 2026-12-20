// ============================================================
//  Badri Care v2 — تطبيق مستشفى الشيخ عبدالله البدري
//  مشروع تخرج • Flutter • Material 3 • عربي RTL • فاتح/داكن
//  ملف واحد، من غير مكتبات خارجية
// ============================================================
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() => runApp(const BadriCareApp());

// ============================================================
// 1) إعدادات قابلة للتعديل
// ============================================================
class HospitalInfo {
  static const appName = 'Badri Care';
  static const name = 'مستشفى الشيخ عبدالله البدري';
  static const tagline = 'رعايتك أمانة عندنا';
  static const about =
      'نقدّم رعاية صحية متكاملة بأيدي كوادر طبية متخصصة. (عدّلي هذا النص بتعريف المستشفى الحقيقي)';
  static const address = 'اكتبي عنوان المستشفى هنا';
  static const phone = '0000000000';
  static const emergency = '0000';
  static const email = 'info@example.com';
  static const beds = '100+';
  static const hours =
      'الطوارئ: 24 ساعة\nالعيادات الخارجية: 9 صباحًا – 9 مساءً';
  static const currency = 'جنيه';
}

class ProjectInfo {
  static const version = '2.0.0';
  static const student = 'اسم الطالبة';
  static const supervisor = 'اسم المشرف';
  static const university = 'اسم الجامعة / الكلية';
  static const year = '2026';
}

const brand = Color(0xff384b4a);
const brandLight = Color(0xFF14A39C);

// ============================================================
// 2) النماذج والبيانات (تجريبية — استبدليها بالحقيقية)
// ============================================================
class Department {
  final String name;
  final IconData icon;
  final Color color;
  const Department(this.name, this.icon, this.color);
}

class Doctor {
  final int id;
  final String name;
  final String dept;
  final String title;
  final int years;
  final double rating;
  final int patients;
  final int fee;
  final String bio;
  final List<int> days; // 1 = الاثنين ... 7 = الأحد
  const Doctor(
    this.id,
    this.name,
    this.dept,
    this.title,
    this.years,
    this.rating,
    this.patients,
    this.fee,
    this.bio,
    this.days,
  );
}

const departments = <Department>[
  Department('الباطنة', Icons.monitor_heart_outlined, Color(0xFFE53935)),
  Department('الأطفال', Icons.child_care, Color(0xffb0834c)),
  Department('النساء والتوليد', Icons.pregnant_woman, Color(0xff8c6070)),
  Department('العظام', Icons.accessibility_new, Color(0xff48539f)),
  Department('الجراحة العامة', Icons.healing, Color(0xFF00897B)),
  Department('الأسنان', Icons.medical_services_outlined, Color(0xFF039BE5)),
  Department('العيون', Icons.visibility_outlined, Color(0xff5c6b4c)),
  Department('الأنف والأذن', Icons.hearing, Color(0xffc490d2)),
];

Color deptColor(String name) => departments
    .firstWhere((d) => d.name == name, orElse: () => departments.first)
    .color;

const doctors = <Doctor>[
  Doctor(
    1,
    'د. أحمد محمود',
    'الباطنة',
    'استشاري الباطنة',
    15,
    4.8,
    1200,
    300,
    'استشاري باطنة وأمراض السكر والضغط، له خبرة واسعة في متابعة الحالات المزمنة.',
    [1, 3, 6],
  ),
  Doctor(
    2,
    'د. منى السيد',
    'الأطفال',
    'أخصائي أطفال وحديثي الولادة',
    10,
    4.9,
    2100,
    250,
    'أخصائية طب الأطفال وحديثي الولادة، تهتم بالتطعيمات والتغذية ومتابعة النمو.',
    [1, 2, 4, 6],
  ),
  Doctor(
    3,
    'د. هالة إبراهيم',
    'النساء والتوليد',
    'استشاري نساء وتوليد',
    18,
    4.7,
    1800,
    350,
    'استشارية نساء وتوليد، متخصصة في متابعة الحمل والولادة الآمنة.',
    [2, 4, 7],
  ),
  Doctor(
    4,
    'د. خالد عبدالرحمن',
    'العظام',
    'استشاري جراحة العظام',
    14,
    4.6,
    950,
    300,
    'استشاري عظام ومفاصل وإصابات الملاعب، يجري عمليات استبدال المفاصل.',
    [1, 3, 7],
  ),
  Doctor(
    5,
    'د. محمد فؤاد',
    'الجراحة العامة',
    'أخصائي جراحة عامة ومناظير',
    9,
    4.5,
    700,
    250,
    'أخصائي جراحة عامة وجراحات المناظير والفتق والمرارة.',
    [2, 3, 6],
  ),
  Doctor(
    6,
    'د. سارة علي',
    'الأسنان',
    'أخصائي تقويم وتجميل الأسنان',
    8,
    4.8,
    1500,
    200,
    'أخصائية تقويم وتجميل الأسنان وزراعة الأسنان.',
    [1, 2, 4, 7],
  ),
  Doctor(
    7,
    'د. يوسف حسن',
    'العيون',
    'استشاري طب وجراحة العيون',
    16,
    4.7,
    1300,
    300,
    'استشاري عيون، متخصص في المياه البيضاء وتصحيح النظر.',
    [3, 4, 6],
  ),
  Doctor(
    8,
    'د. ليلى كمال',
    'الأنف والأذن',
    'أخصائي أنف وأذن وحنجرة',
    11,
    4.6,
    880,
    250,
    'أخصائية أنف وأذن وحنجرة، تعالج الجيوب الأنفية واللوزتين.',
    [1, 4, 7],
  ),
  Doctor(
    9,
    'د. عمر الطيب',
    'الباطنة',
    'أخصائي باطنة وقلب',
    12,
    4.8,
    1100,
    280,
    'أخصائي باطنة وأمراض القلب، يقدم رسم القلب والسونار على القلب.',
    [2, 4, 7],
  ),
  Doctor(
    10,
    'د. نهى فتحي',
    'الأطفال',
    'استشاري أطفال',
    17,
    4.9,
    2600,
    300,
    'استشارية أطفال وأمراض الصدر والحساسية عند الأطفال.',
    [3, 6, 7],
  ),
];

const timeSlots = [
  '09:00 ص',
  '10:00 ص',
  '11:00 ص',
  '12:00 م',
  '05:00 م',
  '06:00 م',
  '07:00 م',
  '08:00 م',
];

const visitTypes = ['كشف جديد', 'متابعة', 'استشارة'];

const healthTips = <List<String>>[
  ['اشربي ٨ أكواب ماء يوميًا', 'الماء يحسّن التركيز والطاقة ويحمي الكلى.'],
  ['فحص دوري كل سنة', 'الكشف المبكر يوفّر علاج أسهل وأسرع.'],
  ['٣٠ دقيقة مشي يوميًا', 'تحمي القلب وتخفف التوتر وتحسّن النوم.'],
  ['نوم ٧–٨ ساعات', 'النوم الكافي يقوّي المناعة ويحسّن المزاج.'],
];

// آراء تجريبية — [الاسم، التقييم، التعليق]
const sampleReviews = <List<String>>[
  ['منى ع.', '5', 'دكتور ممتاز ومتعاون، شرح الحالة بوضوح.'],
  ['أحمد ك.', '5', 'تعامل راقٍ والانتظار كان قليل.'],
  ['سلمى ح.', '4', 'تجربة جيدة وأنصح بالزيارة.'],
];

class Service {
  final String name;
  final String desc;
  final IconData icon;
  final Color color;
  const Service(this.name, this.desc, this.icon, this.color);
}

// عدّلي الخدمات حسب خدمات المستشفى الفعلية
const services = <Service>[
  Service(
    'الطوارئ',
    'استقبال الحالات الطارئة على مدار 24 ساعة.',
    Icons.emergency,
    Color(0xFFE53935),
  ),
  Service(
    'المختبر',
    'تحاليل طبية دقيقة ونتائج سريعة.',
    Icons.biotech,
    Color(0xFF3949AB),
  ),
  Service(
    'الأشعة',
    'أشعة عادية وسونار وفحوصات تصويرية.',
    Icons.medical_information,
    Color(0xFF039BE5),
  ),
  Service(
    'الصيدلية',
    'أدوية ومستلزمات طبية داخل المستشفى.',
    Icons.local_pharmacy,
    Color(0xFF00897B),
  ),
  Service(
    'العناية المركزة',
    'رعاية متقدمة للحالات الحرجة.',
    Icons.bed,
    Color(0xFF8E24AA),
  ),
  Service(
    'بنك الدم',
    'توفير الدم ومشتقاته للحالات الطارئة.',
    Icons.bloodtype,
    Color(0xFFD81B60),
  ),
];

class IntroSlide {
  final IconData icon;
  final String title;
  final String body;
  const IntroSlide(this.icon, this.title, this.body);
}

const introSlides = <IntroSlide>[
  IntroSlide(
    Icons.event_available,
    'احجزي موعدك بسهولة',
    'اختاري الطبيب واليوم والوقت المناسب في ثلاث خطوات بسيطة.',
  ),
  IntroSlide(
    Icons.science,
    'نتائجك في جيبك',
    'اطّلعي على نتائج التحاليل والأشعة فور جاهزيتها.',
  ),
  IntroSlide(
    Icons.favorite,
    'رعايتك أمانة عندنا',
    'فريق طبي متكامل وخدمات طوارئ على مدار الساعة.',
  ),
];

enum Status { upcoming, cancelled }

class Appointment {
  final String id;
  final Doctor doctor;
  final DateTime date;
  final String time;
  final String patient;
  final String phone;
  final String note;
  final String type;
  Status status = Status.upcoming;
  Appointment(
    this.id,
    this.doctor,
    this.date,
    this.time,
    this.patient,
    this.phone,
    this.note,
    this.type,
  );
}

class AppNote {
  final IconData icon;
  final String title;
  final String body;
  const AppNote(this.icon, this.title, this.body);
}

class ResultItem {
  final String title;
  final String type;
  final String date;
  final bool ready;
  final List<List<String>> rows;
  final String report;
  const ResultItem(
    this.title,
    this.type,
    this.date,
    this.ready, {
    this.rows = const [],
    this.report = '',
  });
}

// نتائج تجريبية — الحقيقية لازم تتجاب من سيرفر المستشفى
const sampleResults = <ResultItem>[
  ResultItem(
    'صورة دم كاملة CBC',
    'تحاليل',
    '10 ديسمبر',
    true,
    rows: [
      ['الهيموجلوبين', '13.5 g/dL', '12 – 16'],
      ['كرات الدم البيضاء', '7.2 ×10³', '4 – 11'],
      ['الصفائح الدموية', '250 ×10³', '150 – 400'],
    ],
  ),
  ResultItem(
    'وظائف كبد',
    'تحاليل',
    '10 ديسمبر',
    true,
    rows: [
      ['ALT', '28 U/L', '7 – 56'],
      ['AST', '24 U/L', '10 – 40'],
      ['البيليروبين', '0.8 mg/dL', '0.1 – 1.2'],
    ],
  ),
  ResultItem(
    'أشعة على الصدر',
    'أشعة',
    '12 ديسمبر',
    true,
    report:
        'الرئتان سليمتان ولا توجد علامات التهاب أو تجمع سوائل. حجم القلب طبيعي.',
  ),
  ResultItem('سونار على البطن', 'أشعة', '15 ديسمبر', false),
];

// ============================================================
// 3) الحالة العامة
// ============================================================
final darkMode = ValueNotifier<bool>(false);
final tipsController = PageController(viewportFraction: 0.92);

class Store extends ChangeNotifier {
  final List<Appointment> appointments = [];
  final Set<int> favorites = {};
  bool loggedIn = false;
  int tab = 0;
  String? deptFilter;
  String patientName = 'زائر';
  String phone = '';
  String age = '';
  String blood = '';
  String allergies = '';
  int seenCount = 0;
  int _counter = 1000;

  bool get named => patientName != 'زائر';

  void setTab(int i) {
    if (i != tab) HapticFeedback.selectionClick();
    tab = i;
    notifyListeners();
  }

  void openDept(String? d) {
    deptFilter = d;
    tab = 1;
    notifyListeners();
  }

  Appointment book(
    Doctor d,
    DateTime date,
    String time,
    String patient,
    String phoneNo,
    String note,
    String type,
  ) {
    _counter++;
    final a = Appointment(
      'BC-$_counter',
      d,
      date,
      time,
      patient,
      phoneNo,
      note,
      type,
    );
    appointments.add(a);
    patientName = patient;
    if (phone.isEmpty) phone = phoneNo;
    notifyListeners();
    return a;
  }

  void cancel(Appointment a) {
    a.status = Status.cancelled;
    notifyListeners();
  }

  void login() {
    loggedIn = true;
    notifyListeners();
  }

  void logout() {
    loggedIn = false;
    notifyListeners();
  }

  bool isFav(int id) => favorites.contains(id);

  void toggleFav(int id) {
    if (!favorites.remove(id)) favorites.add(id);
    notifyListeners();
  }

  void saveProfile(
    String name,
    String phoneNo,
    String ageText,
    String bloodType,
    String allergy,
  ) {
    patientName = name.isEmpty ? 'زائر' : name;
    phone = phoneNo;
    age = ageText;
    blood = bloodType;
    allergies = allergy;
    notifyListeners();
  }

  List<Appointment> get upcoming =>
      appointments.where((a) => a.status == Status.upcoming).toList()
        ..sort((a, b) => a.date.compareTo(b.date));
  List<Appointment> get cancelled =>
      appointments.where((a) => a.status == Status.cancelled).toList();

  List<AppNote> get notes {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final out = <AppNote>[];
    for (final a in upcoming) {
      final d = DateTime(
        a.date.year,
        a.date.month,
        a.date.day,
      ).difference(today).inDays;
      final when = d <= 1 ? 'غدًا' : 'بعد $d أيام';
      out.add(
        AppNote(
          Icons.event_available,
          'تذكير بموعدك',
          'موعدك مع ${a.doctor.name} $when الساعة ${a.time}.',
        ),
      );
    }
    for (final a in cancelled) {
      out.add(
        AppNote(
          Icons.event_busy,
          'تم إلغاء الموعد',
          'تم إلغاء موعدك مع ${a.doctor.name} (${a.id}).',
        ),
      );
    }
    if (loggedIn) {
      out.add(
        const AppNote(
          Icons.science,
          'نتائج جاهزة',
          'لديكِ نتائج جاهزة للعرض في صفحة النتائج.',
        ),
      );
    }
    out.add(
      const AppNote(
        Icons.info_outline,
        'أهلًا بك في Badri Care',
        'احجزي موعدك واطّلعي على نتائجك بسهولة.',
      ),
    );
    return out;
  }

  int get unread {
    final n = notes.length - seenCount;
    return n < 0 ? 0 : n;
  }

  void markNotesSeen() {
    seenCount = notes.length;
    notifyListeners();
  }
}

final store = Store();

// ============================================================
// 4) أدوات مساعدة
// ============================================================
const _days = [
  'الاثنين',
  'الثلاثاء',
  'الأربعاء',
  'الخميس',
  'الجمعة',
  'السبت',
  'الأحد',
];
const _months = [
  'يناير',
  'فبراير',
  'مارس',
  'أبريل',
  'مايو',
  'يونيو',
  'يوليو',
  'أغسطس',
  'سبتمبر',
  'أكتوبر',
  'نوفمبر',
  'ديسمبر',
];
String dayName(DateTime d) => _days[d.weekday - 1];
String fullDate(DateTime d) => '${dayName(d)} ${d.day} ${_months[d.month - 1]}';
bool sameDay(DateTime a, DateTime b) =>
    a.year == b.year && a.month == b.month && a.day == b.day;

String summary(Appointment a) =>
    'حجز ${a.id}\n${a.doctor.name} — ${a.doctor.dept}\n${fullDate(a.date)} • ${a.time}\nالمريض: ${a.patient}\n${HospitalInfo.appName}';

List<DateTime> availableDates(Doctor d) {
  final now = DateTime.now();
  final out = <DateTime>[];
  for (var i = 1; i <= 28 && out.length < 7; i++) {
    final day = DateTime(now.year, now.month, now.day + i);
    if (d.days.contains(day.weekday)) out.add(day);
  }
  return out;
}

bool isTaken(Doctor d, DateTime date, String slot) {
  final h = (d.id * 31 + date.day * 7 + timeSlots.indexOf(slot) * 13) % 5;
  if (h == 0) return true;
  return store.appointments.any(
    (a) =>
        a.status == Status.upcoming &&
        a.doctor.id == d.id &&
        sameDay(a.date, date) &&
        a.time == slot,
  );
}

void copyText(BuildContext context, String v) {
  Clipboard.setData(ClipboardData(text: v));
  ScaffoldMessenger.of(
    context,
  ).showSnackBar(const SnackBar(content: Text('تم النسخ')));
}

void fadeTo(BuildContext context, Widget page) {
  Navigator.pushReplacement(
    context,
    PageRouteBuilder(
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, a, __, child) =>
          FadeTransition(opacity: a, child: child),
    ),
  );
}

void showEmergency(BuildContext context) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      icon: const Icon(Icons.emergency, color: Colors.red, size: 36),
      title: const Text('الطوارئ — 24 ساعة'),
      content: Text(
        HospitalInfo.emergency,
        textAlign: TextAlign.center,
        style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('إغلاق'),
        ),
        FilledButton.icon(
          onPressed: () {
            copyText(context, HospitalInfo.emergency);
            Navigator.pop(ctx);
          },
          icon: const Icon(Icons.copy),
          label: const Text('نسخ الرقم'),
        ),
      ],
    ),
  );
}

ThemeData buildTheme(Brightness b) {
  final scheme = ColorScheme.fromSeed(seedColor: brand, brightness: b);
  final light = b == Brightness.light;
  return ThemeData(
    useMaterial3: true,
    colorScheme: scheme,
    scaffoldBackgroundColor: light ? const Color(0xFFF3F7F7) : scheme.surface,
    appBarTheme: AppBarTheme(
      centerTitle: true,
      elevation: 0,
      scrolledUnderElevation: 0,
      backgroundColor: light ? const Color(0xFFF3F7F7) : scheme.surface,
    ),
    snackBarTheme: const SnackBarThemeData(behavior: SnackBarBehavior.floating),
    inputDecorationTheme: InputDecorationTheme(
      filled: true,
      fillColor: scheme.surface,
      border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
    ),
    filledButtonTheme: FilledButtonThemeData(
      style: FilledButton.styleFrom(
        minimumSize: const Size(0, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
    outlinedButtonTheme: OutlinedButtonThemeData(
      style: OutlinedButton.styleFrom(
        minimumSize: const Size(0, 50),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
      ),
    ),
  );
}

// ============================================================
// 5) مكوّنات مشتركة
// ============================================================
class AppCard extends StatelessWidget {
  final Widget child;
  final EdgeInsets padding;
  final VoidCallback? onTap;
  final Color? color;
  const AppCard({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(14),
    this.onTap,
    this.color,
  });

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: color ?? cs.surface,
        clipBehavior: Clip.antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: BorderSide(color: cs.outlineVariant),
        ),
        child: InkWell(
          onTap: onTap,
          child: Padding(padding: padding, child: child),
        ),
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String text;
  final String? action;
  final VoidCallback? onAction;
  const SectionTitle(this.text, {super.key, this.action, this.onAction});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(4, 8, 4, 10),
      child: Row(
        children: [
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 17, fontWeight: FontWeight.bold),
            ),
          ),
          if (action != null)
            TextButton(onPressed: onAction, child: Text(action!)),
        ],
      ),
    );
  }
}

class DoctorAvatar extends StatelessWidget {
  final Doctor doctor;
  final double radius;
  const DoctorAvatar(this.doctor, {super.key, this.radius = 28});

  @override
  Widget build(BuildContext context) {
    final c = deptColor(doctor.dept);
    return CircleAvatar(
      radius: radius,
      backgroundColor: c.withAlpha(38),
      child: Icon(Icons.person_rounded, size: radius * 1.1, color: c),
    );
  }
}

class RatingBadge extends StatelessWidget {
  final double rating;
  const RatingBadge(this.rating, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        const Icon(Icons.star_rounded, color: Colors.amber, size: 18),
        const SizedBox(width: 2),
        Text('$rating', style: const TextStyle(fontWeight: FontWeight.w600)),
      ],
    );
  }
}

class Stars extends StatelessWidget {
  final int count;
  const Stars(this.count, {super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < 5; i++)
          Icon(
            i < count ? Icons.star_rounded : Icons.star_outline_rounded,
            size: 16,
            color: Colors.amber,
          ),
      ],
    );
  }
}

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  const InfoRow(this.icon, this.label, this.value, {super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Icon(icon, size: 20, color: cs.primary),
          const SizedBox(width: 10),
          Text(label, style: TextStyle(color: cs.onSurfaceVariant)),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
        ],
      ),
    );
  }
}

class StatTile extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  const StatTile(this.icon, this.value, this.label, {super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Expanded(
      child: Column(
        children: [
          Icon(icon, color: cs.primary),
          const SizedBox(height: 4),
          Text(
            value,
            style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
          ),
          Text(
            label,
            style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
          ),
        ],
      ),
    );
  }
}

class StatusChip extends StatelessWidget {
  final Status status;
  const StatusChip(this.status, {super.key});

  @override
  Widget build(BuildContext context) {
    final ok = status == Status.upcoming;
    final c = ok ? Colors.green : Colors.red;
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: c.withAlpha(30),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        ok ? 'قادم' : 'ملغي',
        style: TextStyle(color: c, fontWeight: FontWeight.w600, fontSize: 12),
      ),
    );
  }
}

class DoctorMiniCard extends StatelessWidget {
  final Doctor d;
  const DoctorMiniCard(this.d, {super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return SizedBox(
      width: 150,
      child: AppCard(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => DoctorPage(d)),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            DoctorAvatar(d, radius: 30),
            const SizedBox(height: 8),
            Text(
              d.name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(
              d.dept,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
            ),
            const SizedBox(height: 6),
            RatingBadge(d.rating),
          ],
        ),
      ),
    );
  }
}

// رمز الحجز (رسم تزييني — استبدليه بـ qr_flutter لو عايزة QR حقيقي)
class FakeQrPainter extends CustomPainter {
  final String data;
  final Color color;
  FakeQrPainter(this.data, this.color);

  @override
  void paint(Canvas canvas, Size size) {
    const n = 25;
    final cell = size.width / n;
    final p = Paint()..color = color;
    var seed = 7;
    for (final c in data.codeUnits) {
      seed = (seed * 31 + c) & 0x7fffffff;
    }
    for (var y = 0; y < n; y++) {
      for (var x = 0; x < n; x++) {
        seed = (seed * 1103515245 + 12345) & 0x7fffffff;
        final isFinder =
            (x < 7 && y < 7) || (x >= n - 7 && y < 7) || (x < 7 && y >= n - 7);
        bool on;
        if (isFinder) {
          final lx = x < 7 ? x : x - (n - 7);
          final ly = y < 7 ? y : y - (n - 7);
          on =
              lx == 0 ||
              lx == 6 ||
              ly == 0 ||
              ly == 6 ||
              (lx >= 2 && lx <= 4 && ly >= 2 && ly <= 4);
        } else {
          on = ((seed >> 16) & 1) == 1;
        }
        if (on) {
          canvas.drawRect(
            Rect.fromLTWH(x * cell, y * cell, cell + 0.5, cell + 0.5),
            p,
          );
        }
      }
    }
  }

  @override
  bool shouldRepaint(covariant FakeQrPainter old) => old.data != data;
}

// ============================================================
// 6) التطبيق + شاشة البداية + التعريف
// ============================================================
class BadriCareApp extends StatelessWidget {
  const BadriCareApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: darkMode,
      builder: (context, dark, _) => MaterialApp(
        title: HospitalInfo.appName,
        debugShowCheckedModeBanner: false,
        theme: buildTheme(Brightness.light),
        darkTheme: buildTheme(Brightness.dark),
        themeMode: dark ? ThemeMode.dark : ThemeMode.light,
        builder: (context, child) =>
            Directionality(textDirection: TextDirection.rtl, child: child!),
        home: const SplashPage(),
      ),
    );
  }
}

class SplashPage extends StatefulWidget {
  const SplashPage({super.key});
  @override
  State<SplashPage> createState() => _SplashPageState();
}

class _SplashPageState extends State<SplashPage>
    with SingleTickerProviderStateMixin {
  late final AnimationController ctrl = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1200),
  )..forward();

  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 2400), () {
      if (!mounted) return;
      fadeTo(context, const OnboardingPage());
    });
  }

  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final anim = CurvedAnimation(parent: ctrl, curve: Curves.easeOutBack);
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [brand, brandLight],
            begin: Alignment.topRight,
            end: Alignment.bottomLeft,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            ScaleTransition(
              scale: anim,
              child: FadeTransition(
                opacity: ctrl,
                child: Container(
                  padding: const EdgeInsets.all(24),
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.local_hospital_rounded,
                    size: 64,
                    color: brand,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 24),
            FadeTransition(
              opacity: ctrl,
              child: const Column(
                children: [
                  Text(
                    HospitalInfo.appName,
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 34,
                      fontWeight: FontWeight.bold,
                      letterSpacing: 1,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text(
                    HospitalInfo.name,
                    style: TextStyle(color: Colors.white, fontSize: 16),
                  ),
                  SizedBox(height: 4),
                  Text(
                    HospitalInfo.tagline,
                    style: TextStyle(color: Colors.white70, fontSize: 13),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 48),
            const SizedBox(
              width: 28,
              height: 28,
              child: CircularProgressIndicator(
                color: Colors.white,
                strokeWidth: 3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});
  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  final ctrl = PageController();
  int index = 0;

  @override
  void dispose() {
    ctrl.dispose();
    super.dispose();
  }

  void finish() => fadeTo(context, const HomeShell());

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final last = index == introSlides.length - 1;
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(onPressed: finish, child: const Text('تخطي')),
            ),
            Expanded(
              child: PageView.builder(
                controller: ctrl,
                itemCount: introSlides.length,
                onPageChanged: (i) => setState(() => index = i),
                itemBuilder: (context, i) {
                  final s = introSlides[i];
                  return Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 32),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(40),
                          decoration: BoxDecoration(
                            color: cs.primaryContainer,
                            shape: BoxShape.circle,
                          ),
                          child: Icon(
                            s.icon,
                            size: 80,
                            color: cs.onPrimaryContainer,
                          ),
                        ),
                        const SizedBox(height: 36),
                        Text(
                          s.title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(height: 12),
                        Text(
                          s.body,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            height: 1.6,
                            color: cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                for (var i = 0; i < introSlides.length; i++)
                  AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    margin: const EdgeInsets.all(4),
                    width: i == index ? 24 : 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: i == index ? cs.primary : cs.outlineVariant,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(24),
              child: SizedBox(
                width: double.infinity,
                child: FilledButton(
                  onPressed: () {
                    if (last) {
                      finish();
                    } else {
                      ctrl.nextPage(
                        duration: const Duration(milliseconds: 300),
                        curve: Curves.easeOut,
                      );
                    }
                  },
                  child: Text(last ? 'ابدأ الآن' : 'التالي'),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================
// 7) الهيكل الرئيسي
// ============================================================
class HomeShell extends StatelessWidget {
  const HomeShell({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        const titles = ['', 'الأطباء والأقسام', 'مواعيدي', 'النتائج', 'المزيد'];
        const pages = [
          HomePage(),
          DirectoryPage(),
          AppointmentsPage(),
          ResultsPage(),
          MorePage(),
        ];
        return Scaffold(
          appBar: store.tab == 0
              ? null
              : AppBar(title: Text(titles[store.tab])),
          body: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: KeyedSubtree(
              key: ValueKey(store.tab),
              child: pages[store.tab],
            ),
          ),
          bottomNavigationBar: NavigationBar(
            selectedIndex: store.tab,
            onDestinationSelected: store.setTab,
            destinations: [
              const NavigationDestination(
                icon: Icon(Icons.home_outlined),
                selectedIcon: Icon(Icons.home),
                label: 'الرئيسية',
              ),
              const NavigationDestination(
                icon: Icon(Icons.medical_services_outlined),
                selectedIcon: Icon(Icons.medical_services),
                label: 'الأطباء',
              ),
              NavigationDestination(
                icon: Badge(
                  isLabelVisible: store.upcoming.isNotEmpty,
                  label: Text('${store.upcoming.length}'),
                  child: const Icon(Icons.event_outlined),
                ),
                selectedIcon: const Icon(Icons.event),
                label: 'مواعيدي',
              ),
              const NavigationDestination(
                icon: Icon(Icons.science_outlined),
                selectedIcon: Icon(Icons.science),
                label: 'النتائج',
              ),
              const NavigationDestination(
                icon: Icon(Icons.menu),
                selectedIcon: Icon(Icons.menu_open),
                label: 'المزيد',
              ),
            ],
          ),
        );
      },
    );
  }
}

// ============================================================
// 8) الرئيسية
// ============================================================
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Widget _quick(IconData icon, String label, Color color, VoidCallback onTap) {
    return Expanded(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(16),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 16),
          decoration: BoxDecoration(
            color: color.withAlpha(28),
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              Icon(icon, color: color, size: 30),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(color: color, fontWeight: FontWeight.bold),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _doctorsRow(List<Doctor> list) {
    return SizedBox(
      height: 178,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: list.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) => DoctorMiniCard(list[i]),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final top = [...doctors]..sort((a, b) => b.rating.compareTo(a.rating));

    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final next = store.upcoming.isEmpty ? null : store.upcoming.first;
        final favs = doctors.where((d) => store.isFav(d.id)).toList();
        return ListView(
          padding: EdgeInsets.zero,
          children: [
            Container(
              padding: EdgeInsets.fromLTRB(
                20,
                MediaQuery.of(context).padding.top + 16,
                20,
                24,
              ),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [brand, brandLight],
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                ),
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(28),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),
                        child: const Icon(
                          Icons.local_hospital_rounded,
                          color: brand,
                        ),
                      ),
                      const SizedBox(width: 12),
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              HospitalInfo.appName,
                              style: TextStyle(
                                color: Colors.white,
                                fontSize: 20,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              HospitalInfo.name,
                              style: TextStyle(
                                color: Colors.white70,
                                fontSize: 12,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: 'الإشعارات',
                        onPressed: () {
                          store.markNotesSeen();
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => const NotificationsPage(),
                            ),
                          );
                        },
                        icon: Badge(
                          isLabelVisible: store.unread > 0,
                          label: Text('${store.unread}'),
                          child: const Icon(
                            Icons.notifications_outlined,
                            color: Colors.white,
                          ),
                        ),
                      ),
                      IconButton(
                        tooltip: 'الطوارئ',
                        onPressed: () => showEmergency(context),
                        icon: const Icon(Icons.emergency, color: Colors.white),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'أهلًا ${store.patientName} 👋',
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'كيف نقدر نساعدك اليوم؟',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 16),
                  InkWell(
                    onTap: () => store.openDept(null),
                    borderRadius: BorderRadius.circular(14),
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 14,
                        vertical: 14,
                      ),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.search, color: Colors.grey),
                          SizedBox(width: 10),
                          Text(
                            'ابحث عن طبيب أو تخصص',
                            style: TextStyle(color: Colors.grey),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      _quick(
                        Icons.event_available,
                        'احجز موعد',
                        cs.primary,
                        () => store.openDept(null),
                      ),
                      const SizedBox(width: 10),
                      _quick(
                        Icons.science,
                        'نتائجي',
                        Colors.indigo,
                        () => store.setTab(3),
                      ),
                      const SizedBox(width: 10),
                      _quick(
                        Icons.emergency,
                        'الطوارئ',
                        Colors.red,
                        () => showEmergency(context),
                      ),
                    ],
                  ),
                  const SectionTitle('موعدك القادم'),
                  if (next == null)
                    AppCard(
                      child: Row(
                        children: [
                          Icon(Icons.event_busy, size: 36, color: cs.outline),
                          const SizedBox(width: 12),
                          const Expanded(
                            child: Text(
                              'لا توجد مواعيد قادمة. احجزي موعدك الآن بخطوات بسيطة.',
                            ),
                          ),
                          TextButton(
                            onPressed: () => store.openDept(null),
                            child: const Text('احجز'),
                          ),
                        ],
                      ),
                    )
                  else
                    AppCard(
                      onTap: () => Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => ConfirmationPage(next, isNew: false),
                        ),
                      ),
                      child: Row(
                        children: [
                          DoctorAvatar(next.doctor),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  next.doctor.name,
                                  style: const TextStyle(
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                Text(
                                  next.doctor.dept,
                                  style: TextStyle(color: cs.onSurfaceVariant),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${fullDate(next.date)} • ${next.time}',
                                  style: TextStyle(
                                    color: cs.primary,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_left),
                        ],
                      ),
                    ),
                  SectionTitle(
                    'التخصصات',
                    action: 'عرض الكل',
                    onAction: () => store.openDept(null),
                  ),
                  GridView.count(
                    crossAxisCount: 4,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    childAspectRatio: 0.82,
                    mainAxisSpacing: 8,
                    crossAxisSpacing: 8,
                    children: [
                      for (final d in departments)
                        InkWell(
                          borderRadius: BorderRadius.circular(14),
                          onTap: () => store.openDept(d.name),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(14),
                                decoration: BoxDecoration(
                                  color: d.color.withAlpha(30),
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(d.icon, color: d.color, size: 26),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                d.name,
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                style: const TextStyle(
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                  if (favs.isNotEmpty) ...[
                    const SectionTitle('أطبائي المفضلون'),
                    _doctorsRow(favs),
                  ],
                  const SectionTitle('أطباء مميزون'),
                  _doctorsRow(top.take(5).toList()),
                  const SectionTitle('نصائح صحية'),
                  SizedBox(
                    height: 112,
                    child: PageView(
                      controller: tipsController,
                      children: [
                        for (final t in healthTips)
                          Padding(
                            padding: const EdgeInsetsDirectional.only(end: 8),
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: cs.primaryContainer,
                                borderRadius: BorderRadius.circular(18),
                              ),
                              child: Row(
                                children: [
                                  Icon(
                                    Icons.tips_and_updates,
                                    size: 34,
                                    color: cs.onPrimaryContainer,
                                  ),
                                  const SizedBox(width: 14),
                                  Expanded(
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      crossAxisAlignment:
                                          CrossAxisAlignment.start,
                                      children: [
                                        Text(
                                          t[0],
                                          style: TextStyle(
                                            fontWeight: FontWeight.bold,
                                            fontSize: 16,
                                            color: cs.onPrimaryContainer,
                                          ),
                                        ),
                                        const SizedBox(height: 4),
                                        Text(
                                          t[1],
                                          style: TextStyle(
                                            color: cs.onPrimaryContainer,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('الإشعارات')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          for (final n in store.notes)
            AppCard(
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: cs.primaryContainer,
                    child: Icon(n.icon, color: cs.onPrimaryContainer),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          n.title,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          n.body,
                          style: TextStyle(color: cs.onSurfaceVariant),
                        ),
                      ],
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

// ============================================================
// 9) الأطباء والأقسام
// ============================================================
class DirectoryPage extends StatefulWidget {
  const DirectoryPage({super.key});
  @override
  State<DirectoryPage> createState() => _DirectoryPageState();
}

class _DirectoryPageState extends State<DirectoryPage> {
  String query = '';
  int sort = 0;
  bool favOnly = false;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final dept = store.deptFilter;
        final list = doctors
            .where(
              (d) =>
                  (dept == null || d.dept == dept) &&
                  (!favOnly || store.isFav(d.id)) &&
                  (query.isEmpty ||
                      d.name.contains(query) ||
                      d.dept.contains(query) ||
                      d.title.contains(query)),
            )
            .toList();
        list.sort((a, b) {
          if (sort == 1) return b.years.compareTo(a.years);
          if (sort == 2) return a.name.compareTo(b.name);
          return b.rating.compareTo(a.rating);
        });
        return Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 4, 8, 4),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: const InputDecoration(
                        prefixIcon: Icon(Icons.search),
                        hintText: 'ابحث عن طبيب أو تخصص',
                      ),
                      onChanged: (v) => setState(() => query = v.trim()),
                    ),
                  ),
                  PopupMenuButton<int>(
                    tooltip: 'ترتيب',
                    icon: const Icon(Icons.sort),
                    onSelected: (v) => setState(() => sort = v),
                    itemBuilder: (_) => const [
                      PopupMenuItem(value: 0, child: Text('الأعلى تقييمًا')),
                      PopupMenuItem(value: 1, child: Text('الأكثر خبرة')),
                      PopupMenuItem(value: 2, child: Text('الاسم')),
                    ],
                  ),
                ],
              ),
            ),
            SizedBox(
              height: 54,
              child: ListView(
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.symmetric(horizontal: 12),
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 8,
                    ),
                    child: ChoiceChip(
                      label: const Text('الكل'),
                      selected: dept == null,
                      onSelected: (_) => store.openDept(null),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 8,
                    ),
                    child: FilterChip(
                      avatar: const Icon(
                        Icons.favorite,
                        size: 18,
                        color: Colors.red,
                      ),
                      label: const Text('المفضلة'),
                      selected: favOnly,
                      onSelected: (v) => setState(() => favOnly = v),
                    ),
                  ),
                  for (final d in departments)
                    Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 8,
                      ),
                      child: ChoiceChip(
                        avatar: Icon(d.icon, size: 18, color: d.color),
                        label: Text(d.name),
                        selected: dept == d.name,
                        onSelected: (_) => store.openDept(d.name),
                      ),
                    ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 4),
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  '${list.length} طبيب',
                  style: TextStyle(color: cs.onSurfaceVariant),
                ),
              ),
            ),
            Expanded(
              child: list.isEmpty
                  ? Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.search_off, size: 64, color: cs.outline),
                          const SizedBox(height: 8),
                          const Text('لا توجد نتائج مطابقة'),
                        ],
                      ),
                    )
                  : ListView.builder(
                      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
                      itemCount: list.length,
                      itemBuilder: (context, i) {
                        final d = list[i];
                        final fav = store.isFav(d.id);
                        return AppCard(
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => DoctorPage(d)),
                          ),
                          child: Row(
                            children: [
                              DoctorAvatar(d),
                              const SizedBox(width: 12),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      d.name,
                                      style: const TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                    Text(
                                      d.title,
                                      style: TextStyle(
                                        color: cs.onSurfaceVariant,
                                        fontSize: 13,
                                      ),
                                    ),
                                    const SizedBox(height: 6),
                                    Row(
                                      children: [
                                        RatingBadge(d.rating),
                                        const SizedBox(width: 12),
                                        Icon(
                                          Icons.workspace_premium_outlined,
                                          size: 16,
                                          color: cs.outline,
                                        ),
                                        const SizedBox(width: 2),
                                        Text(
                                          '${d.years} سنة',
                                          style: const TextStyle(fontSize: 12),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              IconButton(
                                tooltip: 'المفضلة',
                                icon: Icon(
                                  fav ? Icons.favorite : Icons.favorite_border,
                                  color: fav ? Colors.red : cs.outline,
                                ),
                                onPressed: () => store.toggleFav(d.id),
                              ),
                            ],
                          ),
                        );
                      },
                    ),
            ),
          ],
        );
      },
    );
  }
}

// ============================================================
// 10) ملف الطبيب
// ============================================================
class DoctorPage extends StatelessWidget {
  final Doctor doctor;
  const DoctorPage(this.doctor, {super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final d = doctor;
    final dates = availableDates(d);
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final fav = store.isFav(d.id);
        return Scaffold(
          appBar: AppBar(
            title: const Text('ملف الطبيب'),
            actions: [
              IconButton(
                tooltip: 'المفضلة',
                icon: Icon(
                  fav ? Icons.favorite : Icons.favorite_border,
                  color: fav ? Colors.red : null,
                ),
                onPressed: () => store.toggleFav(d.id),
              ),
            ],
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AppCard(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    DoctorAvatar(d, radius: 44),
                    const SizedBox(height: 12),
                    Text(
                      d.name,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(d.title, style: TextStyle(color: cs.onSurfaceVariant)),
                    const SizedBox(height: 8),
                    Chip(
                      label: Text(d.dept),
                      avatar: Icon(
                        Icons.local_hospital,
                        size: 16,
                        color: deptColor(d.dept),
                      ),
                    ),
                    const Divider(height: 28),
                    Row(
                      children: [
                        StatTile(
                          Icons.workspace_premium_outlined,
                          '${d.years}',
                          'سنة خبرة',
                        ),
                        StatTile(Icons.star_rounded, '${d.rating}', 'التقييم'),
                        StatTile(
                          Icons.groups_outlined,
                          '${d.patients}+',
                          'مريض',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              AppCard(
                child: Row(
                  children: [
                    Icon(Icons.event_available, color: cs.primary),
                    const SizedBox(width: 10),
                    const Text('أقرب موعد متاح'),
                    const Spacer(),
                    Text(
                      dates.isEmpty ? '—' : fullDate(dates.first),
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
              ),
              const SectionTitle('نبذة'),
              AppCard(child: Text(d.bio, style: const TextStyle(height: 1.6))),
              const SectionTitle('أيام العمل'),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final w in d.days) Chip(label: Text(_days[w - 1])),
                ],
              ),
              const SizedBox(height: 16),
              AppCard(
                child: Row(
                  children: [
                    Icon(Icons.payments_outlined, color: cs.primary),
                    const SizedBox(width: 10),
                    const Text('سعر الكشف'),
                    const Spacer(),
                    Text(
                      '${d.fee} ${HospitalInfo.currency}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
              const SectionTitle('آراء المرضى (تجريبية)'),
              for (final r in sampleReviews)
                AppCard(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            radius: 16,
                            backgroundColor: cs.primaryContainer,
                            child: Text(
                              r[0][0],
                              style: TextStyle(color: cs.onPrimaryContainer),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              r[0],
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                          Stars(int.parse(r[1])),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        r[2],
                        style: TextStyle(
                          color: cs.onSurfaceVariant,
                          height: 1.5,
                        ),
                      ),
                    ],
                  ),
                ),
            ],
          ),
          bottomNavigationBar: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: FilledButton.icon(
                onPressed: () => Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => BookingPage(d)),
                ),
                icon: const Icon(Icons.event_available),
                label: const Text('احجز موعد'),
              ),
            ),
          ),
        );
      },
    );
  }
}

// ============================================================
// 11) حجز موعد (3 خطوات)
// ============================================================
class BookingPage extends StatefulWidget {
  final Doctor doctor;
  const BookingPage(this.doctor, {super.key});
  @override
  State<BookingPage> createState() => _BookingPageState();
}

class _BookingPageState extends State<BookingPage> {
  final formKey = GlobalKey<FormState>();
  late final nameCtrl = TextEditingController(
    text: store.named ? store.patientName : '',
  );
  late final phoneCtrl = TextEditingController(text: store.phone);
  final noteCtrl = TextEditingController();
  late final List<DateTime> dates = availableDates(widget.doctor);
  int step = 0;
  int dateIndex = 0;
  String? time;
  String type = visitTypes[0];

  @override
  void dispose() {
    nameCtrl.dispose();
    phoneCtrl.dispose();
    noteCtrl.dispose();
    super.dispose();
  }

  void next() {
    if (step == 0) {
      if (time == null) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('اختاري وقت الموعد أولًا')),
        );
        return;
      }
      setState(() => step = 1);
    } else if (step == 1) {
      if (!formKey.currentState!.validate()) return;
      setState(() => step = 2);
    } else {
      HapticFeedback.mediumImpact();
      final a = store.book(
        widget.doctor,
        dates[dateIndex],
        time!,
        nameCtrl.text.trim(),
        phoneCtrl.text.trim(),
        noteCtrl.text.trim(),
        type,
      );
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => ConfirmationPage(a, isNew: true)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final d = widget.doctor;
    Widget body;
    if (step == 0) {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle('اختاري اليوم'),
          SizedBox(
            height: 78,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: dates.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, i) {
                final sel = dateIndex == i;
                return InkWell(
                  borderRadius: BorderRadius.circular(14),
                  onTap: () => setState(() {
                    dateIndex = i;
                    time = null;
                  }),
                  child: Container(
                    width: 70,
                    decoration: BoxDecoration(
                      color: sel ? cs.primary : cs.surface,
                      borderRadius: BorderRadius.circular(14),
                      border: Border.all(
                        color: sel ? cs.primary : cs.outlineVariant,
                      ),
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          dayName(dates[i]),
                          style: TextStyle(
                            fontSize: 12,
                            color: sel ? cs.onPrimary : cs.onSurfaceVariant,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '${dates[i].day}',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.bold,
                            color: sel ? cs.onPrimary : cs.onSurface,
                          ),
                        ),
                        Text(
                          _months[dates[i].month - 1],
                          style: TextStyle(
                            fontSize: 11,
                            color: sel ? cs.onPrimary : cs.onSurfaceVariant,
                          ),
                        ),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
          const SectionTitle('اختاري الوقت'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final t in timeSlots)
                ChoiceChip(
                  label: Text(t),
                  selected: time == t,
                  onSelected: isTaken(d, dates[dateIndex], t)
                      ? null
                      : (_) => setState(() => time = t),
                ),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            'الأوقات الباهتة محجوزة بالفعل.',
            style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
          ),
        ],
      );
    } else if (step == 1) {
      body = Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionTitle('نوع الزيارة'),
            Wrap(
              spacing: 8,
              children: [
                for (final v in visitTypes)
                  ChoiceChip(
                    label: Text(v),
                    selected: type == v,
                    onSelected: (_) => setState(() => type = v),
                  ),
              ],
            ),
            const SectionTitle('بيانات المريض'),
            TextFormField(
              controller: nameCtrl,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'اسم المريض',
                prefixIcon: Icon(Icons.person_outline),
              ),
              validator: (v) =>
                  (v == null || v.trim().length < 3) ? 'اكتبي الاسم' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: phoneCtrl,
              keyboardType: TextInputType.phone,
              textInputAction: TextInputAction.next,
              decoration: const InputDecoration(
                labelText: 'رقم الموبايل',
                prefixIcon: Icon(Icons.phone_outlined),
              ),
              validator: (v) =>
                  (v == null || v.trim().length < 8) ? 'اكتبي رقم صحيح' : null,
            ),
            const SizedBox(height: 12),
            TextFormField(
              controller: noteCtrl,
              maxLines: 3,
              decoration: const InputDecoration(
                labelText: 'ملاحظات للطبيب (اختياري)',
                prefixIcon: Icon(Icons.notes),
              ),
            ),
          ],
        ),
      );
    } else {
      body = Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionTitle('مراجعة الحجز'),
          AppCard(
            child: Column(
              children: [
                InfoRow(Icons.person, 'الطبيب', d.name),
                InfoRow(Icons.local_hospital, 'القسم', d.dept),
                InfoRow(
                  Icons.calendar_today,
                  'اليوم',
                  fullDate(dates[dateIndex]),
                ),
                InfoRow(Icons.access_time, 'الوقت', time ?? ''),
                InfoRow(Icons.assignment_outlined, 'نوع الزيارة', type),
                const Divider(),
                InfoRow(Icons.badge_outlined, 'المريض', nameCtrl.text.trim()),
                InfoRow(Icons.phone, 'الموبايل', phoneCtrl.text.trim()),
                InfoRow(
                  Icons.payments_outlined,
                  'سعر الكشف',
                  '${d.fee} ${HospitalInfo.currency}',
                ),
              ],
            ),
          ),
          Text(
            'الدفع يتم في المستشفى عند الحضور.',
            style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
          ),
        ],
      );
    }

    return Scaffold(
      appBar: AppBar(title: Text('حجز مع ${d.name}')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _StepHeader(step),
          const SizedBox(height: 8),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: KeyedSubtree(key: ValueKey(step), child: body),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              if (step > 0) ...[
                Expanded(
                  child: OutlinedButton(
                    onPressed: () => setState(() => step--),
                    child: const Text('رجوع'),
                  ),
                ),
                const SizedBox(width: 12),
              ],
              Expanded(
                flex: 2,
                child: FilledButton(
                  onPressed: next,
                  child: Text(step == 2 ? 'تأكيد الحجز' : 'التالي'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _StepHeader extends StatelessWidget {
  final int current;
  const _StepHeader(this.current);
  static const labels = ['الموعد', 'البيانات', 'المراجعة'];

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Row(
      children: [
        for (var i = 0; i < 3; i++) ...[
          if (i > 0)
            Expanded(
              child: Padding(
                padding: const EdgeInsets.only(bottom: 20),
                child: Container(
                  height: 2,
                  color: i <= current ? cs.primary : cs.outlineVariant,
                ),
              ),
            ),
          Column(
            children: [
              CircleAvatar(
                radius: 15,
                backgroundColor: i <= current ? cs.primary : cs.outlineVariant,
                child: i < current
                    ? Icon(Icons.check, size: 16, color: cs.onPrimary)
                    : Text(
                        '${i + 1}',
                        style: TextStyle(
                          fontSize: 13,
                          color: i <= current ? cs.onPrimary : cs.onSurface,
                        ),
                      ),
              ),
              const SizedBox(height: 4),
              Text(labels[i], style: const TextStyle(fontSize: 12)),
            ],
          ),
        ],
      ],
    );
  }
}

// ============================================================
// 12) تأكيد الحجز / تفاصيل الموعد
// ============================================================
class ConfirmationPage extends StatelessWidget {
  final Appointment appt;
  final bool isNew;
  const ConfirmationPage(this.appt, {super.key, required this.isNew});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final a = appt;
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final cancelled = a.status == Status.cancelled;
        return Scaffold(
          appBar: AppBar(
            title: Text(isNew ? 'تم الحجز' : 'تفاصيل الموعد'),
            automaticallyImplyLeading: !isNew,
          ),
          body: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              if (isNew) ...[
                const SizedBox(height: 8),
                const Icon(Icons.check_circle, color: Colors.green, size: 72),
                const SizedBox(height: 8),
                const Text(
                  'تم تأكيد حجزك بنجاح',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  'برجاء الحضور قبل الموعد بـ 15 دقيقة',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: cs.onSurfaceVariant),
                ),
                const SizedBox(height: 16),
              ],
              AppCard(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Text(
                          'كود الحجز',
                          style: TextStyle(fontWeight: FontWeight.w600),
                        ),
                        const Spacer(),
                        StatusChip(a.status),
                      ],
                    ),
                    const SizedBox(height: 14),
                    Container(
                      padding: const EdgeInsets.all(10),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: cs.outlineVariant),
                      ),
                      child: CustomPaint(
                        size: const Size(150, 150),
                        painter: FakeQrPainter(a.id, Colors.black87),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      a.id,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        letterSpacing: 2,
                      ),
                    ),
                  ],
                ),
              ),
              AppCard(
                child: Column(
                  children: [
                    InfoRow(Icons.person, 'الطبيب', a.doctor.name),
                    InfoRow(Icons.local_hospital, 'القسم', a.doctor.dept),
                    InfoRow(Icons.calendar_today, 'اليوم', fullDate(a.date)),
                    InfoRow(Icons.access_time, 'الوقت', a.time),
                    InfoRow(Icons.assignment_outlined, 'نوع الزيارة', a.type),
                    const Divider(),
                    InfoRow(Icons.badge_outlined, 'المريض', a.patient),
                    InfoRow(Icons.phone, 'الموبايل', a.phone),
                    if (a.note.isNotEmpty)
                      InfoRow(Icons.notes, 'ملاحظات', a.note),
                  ],
                ),
              ),
              const SizedBox(height: 4),
              OutlinedButton.icon(
                onPressed: () => copyText(context, summary(a)),
                icon: const Icon(Icons.copy),
                label: const Text('نسخ تفاصيل الحجز'),
              ),
              const SizedBox(height: 10),
              if (isNew) ...[
                FilledButton(
                  onPressed: () {
                    Navigator.popUntil(context, (r) => r.isFirst);
                    store.setTab(2);
                  },
                  child: const Text('عرض مواعيدي'),
                ),
                const SizedBox(height: 10),
                OutlinedButton(
                  onPressed: () {
                    Navigator.popUntil(context, (r) => r.isFirst);
                    store.setTab(0);
                  },
                  child: const Text('الرئيسية'),
                ),
              ] else if (!cancelled)
                OutlinedButton.icon(
                  style: OutlinedButton.styleFrom(foregroundColor: Colors.red),
                  onPressed: () => confirmCancel(context, a),
                  icon: const Icon(Icons.cancel_outlined),
                  label: const Text('إلغاء الموعد'),
                ),
            ],
          ),
        );
      },
    );
  }
}

void confirmCancel(BuildContext context, Appointment a) {
  showDialog(
    context: context,
    builder: (ctx) => AlertDialog(
      title: const Text('إلغاء الموعد؟'),
      content: Text(
        'هيتم إلغاء موعدك مع ${a.doctor.name} يوم ${fullDate(a.date)}.',
      ),
      actions: [
        TextButton(
          onPressed: () => Navigator.pop(ctx),
          child: const Text('رجوع'),
        ),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: Colors.red),
          onPressed: () {
            store.cancel(a);
            Navigator.pop(ctx);
          },
          child: const Text('إلغاء الموعد'),
        ),
      ],
    ),
  );
}

// ============================================================
// 13) مواعيدي
// ============================================================
class AppointmentsPage extends StatelessWidget {
  const AppointmentsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        return DefaultTabController(
          length: 2,
          child: Column(
            children: [
              TabBar(
                tabs: [
                  Tab(text: 'القادمة (${store.upcoming.length})'),
                  Tab(text: 'الملغاة (${store.cancelled.length})'),
                ],
              ),
              Expanded(
                child: TabBarView(
                  children: [
                    _list(
                      context,
                      store.upcoming,
                      'لا توجد مواعيد قادمة.\nاحجزي من صفحة الأطباء.',
                    ),
                    _list(context, store.cancelled, 'لا توجد مواعيد ملغاة.'),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _list(BuildContext context, List<Appointment> items, String empty) {
    final cs = Theme.of(context).colorScheme;
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.event_busy, size: 64, color: cs.outline),
            const SizedBox(height: 12),
            Text(
              empty,
              textAlign: TextAlign.center,
              style: TextStyle(color: cs.onSurfaceVariant),
            ),
          ],
        ),
      );
    }
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        for (final a in items)
          AppCard(
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => ConfirmationPage(a, isNew: false),
              ),
            ),
            child: Column(
              children: [
                Row(
                  children: [
                    DoctorAvatar(a.doctor, radius: 24),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            a.doctor.name,
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                          Text(
                            '${a.doctor.dept} • ${a.type}',
                            style: TextStyle(
                              color: cs.onSurfaceVariant,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                    StatusChip(a.status),
                  ],
                ),
                const Divider(height: 22),
                Row(
                  children: [
                    Icon(Icons.calendar_today, size: 16, color: cs.primary),
                    const SizedBox(width: 6),
                    Text(fullDate(a.date)),
                    const SizedBox(width: 16),
                    Icon(Icons.access_time, size: 16, color: cs.primary),
                    const SizedBox(width: 6),
                    Text(a.time),
                    const Spacer(),
                    Text(
                      a.id,
                      style: TextStyle(
                        color: cs.onSurfaceVariant,
                        fontSize: 12,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                Align(
                  alignment: AlignmentDirectional.centerEnd,
                  child: a.status == Status.upcoming
                      ? TextButton.icon(
                          style: TextButton.styleFrom(
                            foregroundColor: Colors.red,
                          ),
                          onPressed: () => confirmCancel(context, a),
                          icon: const Icon(Icons.close, size: 18),
                          label: const Text('إلغاء'),
                        )
                      : TextButton.icon(
                          onPressed: () => Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (_) => BookingPage(a.doctor),
                            ),
                          ),
                          icon: const Icon(Icons.refresh, size: 18),
                          label: const Text('احجز مرة أخرى'),
                        ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

// ============================================================
// 14) النتائج
// ============================================================
class ResultsPage extends StatefulWidget {
  const ResultsPage({super.key});
  @override
  State<ResultsPage> createState() => _ResultsPageState();
}

class _ResultsPageState extends State<ResultsPage> {
  final formKey = GlobalKey<FormState>();
  final idCtrl = TextEditingController();
  final passCtrl = TextEditingController();
  bool hide = true;
  bool busy = false;
  String filter = 'الكل';

  @override
  void dispose() {
    idCtrl.dispose();
    passCtrl.dispose();
    super.dispose();
  }

  void submit() {
    if (!formKey.currentState!.validate()) return;
    setState(() => busy = true);
    Future.delayed(const Duration(milliseconds: 900), () {
      if (!mounted) return;
      setState(() => busy = false);
      store.login();
    });
  }

  void showResult(ResultItem r) {
    final cs = Theme.of(context).colorScheme;
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      showDragHandle: true,
      builder: (_) => Directionality(
        textDirection: TextDirection.rtl,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 0, 20, 28),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                r.title,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                '${r.type} • ${r.date}',
                style: TextStyle(color: cs.onSurfaceVariant),
              ),
              const SizedBox(height: 16),
              if (r.rows.isNotEmpty) ...[
                Row(
                  children: [
                    Expanded(
                      flex: 3,
                      child: Text(
                        'الفحص',
                        style: TextStyle(
                          color: cs.onSurfaceVariant,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        'النتيجة',
                        style: TextStyle(
                          color: cs.onSurfaceVariant,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Text(
                        'الطبيعي',
                        style: TextStyle(
                          color: cs.onSurfaceVariant,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                ),
                const Divider(),
                for (final row in r.rows)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 6),
                    child: Row(
                      children: [
                        Expanded(flex: 3, child: Text(row[0])),
                        Expanded(
                          flex: 2,
                          child: Text(
                            row[1],
                            style: const TextStyle(fontWeight: FontWeight.bold),
                          ),
                        ),
                        Expanded(flex: 2, child: Text(row[2])),
                      ],
                    ),
                  ),
              ] else
                Text(r.report, style: const TextStyle(height: 1.6)),
              const SizedBox(height: 16),
              Text(
                'بيانات تجريبية للعرض فقط.',
                style: TextStyle(fontSize: 12, color: cs.outline),
              ),
            ],
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        if (!store.loggedIn) {
          return ListView(
            padding: const EdgeInsets.all(20),
            children: [
              const SizedBox(height: 12),
              Icon(Icons.lock_outline_rounded, size: 64, color: cs.primary),
              const SizedBox(height: 12),
              const Text(
                'سجّلي الدخول لعرض نتائجك',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 6),
              Text(
                'نتائجك الطبية محمية وتظهر لك أنتِ فقط.',
                textAlign: TextAlign.center,
                style: TextStyle(color: cs.onSurfaceVariant),
              ),
              const SizedBox(height: 24),
              Form(
                key: formKey,
                child: Column(
                  children: [
                    TextFormField(
                      controller: idCtrl,
                      keyboardType: TextInputType.number,
                      decoration: const InputDecoration(
                        labelText: 'رقم الملف أو الرقم القومي',
                        prefixIcon: Icon(Icons.badge_outlined),
                      ),
                      validator: (v) => (v == null || v.trim().length < 4)
                          ? 'اكتبي رقم صحيح'
                          : null,
                    ),
                    const SizedBox(height: 12),
                    TextFormField(
                      controller: passCtrl,
                      obscureText: hide,
                      decoration: InputDecoration(
                        labelText: 'كلمة السر',
                        prefixIcon: const Icon(Icons.lock_outline),
                        suffixIcon: IconButton(
                          icon: Icon(
                            hide ? Icons.visibility_off : Icons.visibility,
                          ),
                          onPressed: () => setState(() => hide = !hide),
                        ),
                      ),
                      validator: (v) =>
                          (v == null || v.isEmpty) ? 'اكتبي كلمة السر' : null,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              FilledButton(
                onPressed: busy ? null : submit,
                child: busy
                    ? const SizedBox(
                        width: 22,
                        height: 22,
                        child: CircularProgressIndicator(strokeWidth: 2.5),
                      )
                    : const Text('دخول'),
              ),
              const SizedBox(height: 10),
              Text(
                'نسخة تجريبية: أي بيانات صحيحة الشكل هتفتح نتائج تجريبية.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: cs.outline),
              ),
            ],
          );
        }
        final items = sampleResults
            .where((r) => filter == 'الكل' || r.type == filter)
            .toList();
        return RefreshIndicator(
          onRefresh: () => Future.delayed(const Duration(milliseconds: 800)),
          child: ListView(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: const EdgeInsets.all(16),
            children: [
              Row(
                children: [
                  for (final f in ['الكل', 'تحاليل', 'أشعة'])
                    Padding(
                      padding: const EdgeInsetsDirectional.only(end: 8),
                      child: ChoiceChip(
                        label: Text(f),
                        selected: filter == f,
                        onSelected: (_) => setState(() => filter = f),
                      ),
                    ),
                  const Spacer(),
                  TextButton.icon(
                    onPressed: store.logout,
                    icon: const Icon(Icons.logout, size: 18),
                    label: const Text('خروج'),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              for (final r in items)
                AppCard(
                  onTap: r.ready ? () => showResult(r) : null,
                  child: Row(
                    children: [
                      CircleAvatar(
                        backgroundColor: cs.primaryContainer,
                        child: Icon(
                          r.type == 'تحاليل'
                              ? Icons.science
                              : Icons.medical_information,
                          color: cs.onPrimaryContainer,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              r.title,
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            Text(
                              '${r.type} • ${r.date}',
                              style: TextStyle(
                                color: cs.onSurfaceVariant,
                                fontSize: 13,
                              ),
                            ),
                          ],
                        ),
                      ),
                      r.ready
                          ? const Chip(
                              label: Text('جاهزة'),
                              avatar: Icon(
                                Icons.check_circle,
                                color: Colors.green,
                                size: 18,
                              ),
                            )
                          : const Chip(label: Text('قيد التجهيز')),
                    ],
                  ),
                ),
              Text(
                'بيانات تجريبية — لازم تتربط بنظام المستشفى لعرض نتائج حقيقية.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, color: cs.outline),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ============================================================
// 15) المزيد + بياناتي + عن المستشفى
// ============================================================
class MorePage extends StatelessWidget {
  const MorePage({super.key});

  Widget contact(
    BuildContext context,
    IconData icon,
    String title,
    String value, {
    bool copyable = true,
    Color? color,
  }) {
    final cs = Theme.of(context).colorScheme;
    return AppCard(
      child: Row(
        children: [
          Icon(icon, color: color ?? cs.primary),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 12, color: cs.onSurfaceVariant),
                ),
                Text(
                  value,
                  style: const TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
          if (copyable)
            IconButton(
              icon: const Icon(Icons.copy, size: 20),
              onPressed: () => copyText(context, value),
            ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return ListenableBuilder(
      listenable: store,
      builder: (context, _) {
        final sub = [
          if (store.phone.isNotEmpty) store.phone,
          if (store.blood.isNotEmpty) 'فصيلة ${store.blood}',
        ].join(' • ');
        return ListView(
          padding: const EdgeInsets.all(16),
          children: [
            AppCard(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const EditProfilePage()),
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    radius: 28,
                    backgroundColor: cs.primaryContainer,
                    child: Icon(
                      Icons.person,
                      size: 30,
                      color: cs.onPrimaryContainer,
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          store.patientName,
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                            fontSize: 18,
                          ),
                        ),
                        Text(
                          sub.isEmpty ? 'اضغطي لتعديل بياناتك' : sub,
                          style: TextStyle(color: cs.onSurfaceVariant),
                        ),
                      ],
                    ),
                  ),
                  const Icon(Icons.edit_outlined),
                ],
              ),
            ),
            AppCard(
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const HospitalPage()),
              ),
              child: Row(
                children: [
                  Icon(Icons.local_hospital_outlined, color: cs.primary),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Text(
                      'عن المستشفى وخدماتنا',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  const Icon(Icons.chevron_left),
                ],
              ),
            ),
            ValueListenableBuilder<bool>(
              valueListenable: darkMode,
              builder: (context, dark, _) => AppCard(
                padding: const EdgeInsets.symmetric(
                  horizontal: 14,
                  vertical: 4,
                ),
                child: SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  secondary: Icon(
                    dark ? Icons.dark_mode : Icons.light_mode,
                    color: cs.primary,
                  ),
                  title: const Text('الوضع الداكن'),
                  value: dark,
                  onChanged: (v) => darkMode.value = v,
                ),
              ),
            ),
            const SectionTitle('تواصل معنا'),
            contact(
              context,
              Icons.emergency,
              'الطوارئ (24 ساعة)',
              HospitalInfo.emergency,
              color: Colors.red,
            ),
            contact(context, Icons.phone, 'الهاتف', HospitalInfo.phone),
            contact(
              context,
              Icons.email_outlined,
              'البريد الإلكتروني',
              HospitalInfo.email,
            ),
            contact(
              context,
              Icons.location_on_outlined,
              'العنوان',
              HospitalInfo.address,
              copyable: false,
            ),
            contact(
              context,
              Icons.access_time,
              'مواعيد العمل',
              HospitalInfo.hours,
              copyable: false,
            ),
            const SectionTitle('عن التطبيق'),
            const AppCard(
              child: Column(
                children: [
                  InfoRow(
                    Icons.apps,
                    'التطبيق',
                    '${HospitalInfo.appName} v${ProjectInfo.version}',
                  ),
                  InfoRow(
                    Icons.school_outlined,
                    'الجامعة',
                    ProjectInfo.university,
                  ),
                  InfoRow(Icons.person_outline, 'إعداد', ProjectInfo.student),
                  InfoRow(
                    Icons.supervisor_account_outlined,
                    'إشراف',
                    ProjectInfo.supervisor,
                  ),
                  InfoRow(Icons.calendar_month, 'العام', ProjectInfo.year),
                ],
              ),
            ),
            const SizedBox(height: 8),
            Text(
              '© ${ProjectInfo.year} ${HospitalInfo.name}',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 12, color: cs.outline),
            ),
          ],
        );
      },
    );
  }
}

class EditProfilePage extends StatefulWidget {
  const EditProfilePage({super.key});
  @override
  State<EditProfilePage> createState() => _EditProfilePageState();
}

class _EditProfilePageState extends State<EditProfilePage> {
  late final nameCtrl = TextEditingController(
    text: store.named ? store.patientName : '',
  );
  late final phoneCtrl = TextEditingController(text: store.phone);
  late final ageCtrl = TextEditingController(text: store.age);
  late final allergyCtrl = TextEditingController(text: store.allergies);
  late String blood = store.blood;
  static const bloodTypes = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];

  @override
  void dispose() {
    nameCtrl.dispose();
    phoneCtrl.dispose();
    ageCtrl.dispose();
    allergyCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('بياناتي')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const Text('نستخدم بياناتك لتعبئة نموذج الحجز تلقائيًا.'),
          const SizedBox(height: 16),
          TextField(
            controller: nameCtrl,
            decoration: const InputDecoration(
              labelText: 'الاسم',
              prefixIcon: Icon(Icons.person_outline),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: phoneCtrl,
            keyboardType: TextInputType.phone,
            decoration: const InputDecoration(
              labelText: 'رقم الموبايل',
              prefixIcon: Icon(Icons.phone_outlined),
            ),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: ageCtrl,
            keyboardType: TextInputType.number,
            decoration: const InputDecoration(
              labelText: 'العمر',
              prefixIcon: Icon(Icons.cake_outlined),
            ),
          ),
          const SectionTitle('فصيلة الدم'),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final b in bloodTypes)
                ChoiceChip(
                  label: Text(b),
                  selected: blood == b,
                  onSelected: (_) =>
                      setState(() => blood = blood == b ? '' : b),
                ),
            ],
          ),
          const SizedBox(height: 16),
          TextField(
            controller: allergyCtrl,
            maxLines: 2,
            decoration: const InputDecoration(
              labelText: 'الحساسية أو أمراض مزمنة (اختياري)',
              prefixIcon: Icon(Icons.warning_amber_outlined),
            ),
          ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: () {
              store.saveProfile(
                nameCtrl.text.trim(),
                phoneCtrl.text.trim(),
                ageCtrl.text.trim(),
                blood,
                allergyCtrl.text.trim(),
              );
              Navigator.pop(context);
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(const SnackBar(content: Text('تم حفظ بياناتك')));
            },
            child: const Text('حفظ'),
          ),
        ),
      ),
    );
  }
}

class HospitalPage extends StatelessWidget {
  const HospitalPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(title: const Text('عن المستشفى')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [brand, brandLight],
                begin: Alignment.topRight,
                end: Alignment.bottomLeft,
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Row(
              children: [
                Icon(
                  Icons.local_hospital_rounded,
                  size: 44,
                  color: Colors.white,
                ),
                SizedBox(width: 14),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        HospitalInfo.name,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 4),
                      Text(
                        HospitalInfo.tagline,
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          AppCard(
            child: Row(
              children: [
                StatTile(Icons.groups_outlined, '${doctors.length}', 'طبيب'),
                StatTile(
                  Icons.apartment_outlined,
                  '${departments.length}',
                  'قسم',
                ),
                const StatTile(Icons.bed_outlined, HospitalInfo.beds, 'سرير'),
              ],
            ),
          ),
          const SectionTitle('نبذة'),
          const AppCard(
            child: Text(HospitalInfo.about, style: TextStyle(height: 1.6)),
          ),
          const SectionTitle('خدماتنا'),
          for (final s in services)
            AppCard(
              child: Row(
                children: [
                  Container(
                    padding: const EdgeInsets.all(10),
                    decoration: BoxDecoration(
                      color: s.color.withAlpha(30),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(s.icon, color: s.color),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          s.name,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          s.desc,
                          style: TextStyle(
                            color: cs.onSurfaceVariant,
                            fontSize: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          const SectionTitle('مواعيد العمل'),
          const AppCard(
            child: InfoRow(Icons.access_time, 'الدوام', HospitalInfo.hours),
          ),
        ],
      ),
    );
  }
}
