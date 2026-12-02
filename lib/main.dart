import 'dart:async';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:video_player/video_player.dart';

const ink = Color(0xFF071B18);
const deep = Color(0xFF0D2A24);
const emerald = Color(0xFF176B52);
const mint = Color(0xFFB9D8C8);
const gold = Color(0xFFD8B875);
const paper = Color(0xFFF5F2E9);

void main() => runApp(const AtharApp());

class AtharApp extends StatefulWidget {
  const AtharApp({super.key});
  @override
  State<AtharApp> createState() => _AtharAppState();
}

class _AtharAppState extends State<AtharApp> {
  bool dark = true;
  @override
  Widget build(BuildContext context) {
    final base = ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: emerald, brightness: dark ? Brightness.dark : Brightness.light), scaffoldBackgroundColor: dark ? ink : paper);
    return MaterialApp(debugShowCheckedModeBanner: false, title: 'أثر الذكر – ATHAR', theme: base.copyWith(textTheme: GoogleFonts.tajawalTextTheme(base.textTheme)), home: Splash(onDone: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => MainShell(dark: dark, onTheme: () => setState(() => dark = !dark))))));
  }
}

class Splash extends StatefulWidget {
  final VoidCallback onDone;
  const Splash({super.key, required this.onDone});
  @override
  State<Splash> createState() => _SplashState();
}
class _SplashState extends State<Splash> with SingleTickerProviderStateMixin {
  late final AnimationController c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1500))..forward();
  @override
  void initState() { super.initState(); Timer(const Duration(milliseconds: 2400), widget.onDone); }
  @override
  void dispose() { c.dispose(); super.dispose(); }
  @override
  Widget build(BuildContext context) => Scaffold(backgroundColor: ink, body: Stack(fit: StackFit.expand, children: [DecoratedBox(decoration: BoxDecoration(gradient: RadialGradient(colors: [const Color(0xFF245B47), ink], radius: 1.1))), Positioned(top: -80, left: -70, child: _orb(230)), Positioned(bottom: -110, right: -80, child: _orb(280)), Center(child: FadeTransition(opacity: c, child: Column(mainAxisSize: MainAxisSize.min, children: [Container(width: 104, height: 104, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: gold, width: 1.2), color: Colors.white.withOpacity(.04)), child: const Icon(Icons.spa_rounded, color: gold, size: 54)), const SizedBox(height: 24), Text('أَثَرُ الذِّكْر', style: GoogleFonts.amiri(fontSize: 38, color: paper, fontWeight: FontWeight.w700)), const SizedBox(height: 4), Text('ATHAR', style: GoogleFonts.cinzel(letterSpacing: 7, fontSize: 17, color: gold)), const SizedBox(height: 18), Text('واجعل لسانك رطباً بذكر الله', style: GoogleFonts.tajawal(color: mint, fontSize: 16))])))]));
  Widget _orb(double s) => Container(width: s, height: s, decoration: BoxDecoration(shape: BoxShape.circle, border: Border.all(color: gold.withOpacity(.12), width: 1)));
}

class MainShell extends StatefulWidget {
  final bool dark; final VoidCallback onTheme;
  const MainShell({super.key, required this.dark, required this.onTheme});
  @override
  State<MainShell> createState() => _MainShellState();
}
class _MainShellState extends State<MainShell> {
  int index = 0;
  @override
  Widget build(BuildContext context) {
    final pages = [HomePage(onOpen: (i) => setState(() => index = i)), const TasbeehPage(), const PrayerPage(), const QuranPage(), MorePage(onTheme: widget.onTheme, dark: widget.dark, onOpen: (i) => setState(() => index = i))];
    return Scaffold(body: SafeArea(child: IndexedStack(index: index, children: pages)), bottomNavigationBar: NavigationBar(selectedIndex: index, onDestinationSelected: (v) => setState(() => index = v), backgroundColor: deep, indicatorColor: gold.withOpacity(.18), destinations: const [NavigationDestination(icon: Icon(Icons.home_rounded), label: 'الرئيسية'), NavigationDestination(icon: Icon(Icons.fingerprint_rounded), label: 'التسبيح'), NavigationDestination(icon: Icon(Icons.mosque_rounded), label: 'الصلاة'), NavigationDestination(icon: Icon(Icons.menu_book_rounded), label: 'القرآن'), NavigationDestination(icon: Icon(Icons.grid_view_rounded), label: 'المزيد')]));
  }
}

class HomePage extends StatelessWidget {
  final ValueChanged<int> onOpen;
  const HomePage({super.key, required this.onOpen});
  @override
  Widget build(BuildContext context) => ListView(padding: const EdgeInsets.fromLTRB(20, 18, 20, 28), children: [Row(children: [Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('السلام عليكم ورحمة الله', style: TextStyle(color: mint.withOpacity(.85), fontSize: 14)), const SizedBox(height: 4), Text('أهلاً بك في أثر الذكر', style: GoogleFonts.amiri(fontSize: 27, color: paper, fontWeight: FontWeight.bold))]), const Spacer(), CircleAvatar(backgroundColor: gold.withOpacity(.15), child: const Icon(Icons.auto_awesome, color: gold))]), const SizedBox(height: 22), _HeroCard(onTap: () => onOpen(1)), const SizedBox(height: 22), Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text('رفيق يومك', style: _heading()), Text('كل ما تحتاجه في مكان واحد', style: TextStyle(color: mint.withOpacity(.7), fontSize: 12))]), const SizedBox(height: 12), GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.42, children: [_tile(context, 'القرآن الكريم', 'تلاوة وتدبر', Icons.menu_book_rounded, () => onOpen(3)), _tile(context, 'مواقيت الصلاة', 'صلاتك نور يومك', Icons.access_time_filled_rounded, () => onOpen(2)), _tile(context, 'القبلة', 'اتجاه القبلة', Icons.explore_rounded, () => onOpen(4)), _tile(context, 'حصن المسلم', 'أذكار وأدعية', Icons.shield_moon_rounded, () => onOpen(4)), _tile(context, 'صوتيات', 'تلاوات ومحاضرات', Icons.headphones_rounded, () => onOpen(4)), _tile(context, 'روايات دينية', 'قصص وعبر', Icons.auto_stories_rounded, () => onOpen(4))]), const SizedBox(height: 22), _sectionTitle('ذكر اليوم'), Container(padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: deep, borderRadius: BorderRadius.circular(22), border: Border.all(color: gold.withOpacity(.2))), child: Column(children: [Text('سُبْحَانَ اللَّهِ وَبِحَمْدِهِ', textDirection: TextDirection.rtl, style: GoogleFonts.amiri(color: gold, fontSize: 25)), const SizedBox(height: 8), Text('اجعلها رفيقة قلبك ولسانك', style: TextStyle(color: mint.withOpacity(.8))) ]))]);
  Widget _tile(BuildContext c, String t, String s, IconData i, VoidCallback f) => InkWell(onTap: f, borderRadius: BorderRadius.circular(20), child: Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: deep, borderRadius: BorderRadius.circular(20), border: Border.all(color: Colors.white.withOpacity(.06))), child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Icon(i, color: gold, size: 26), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(t, style: const TextStyle(color: paper, fontSize: 16, fontWeight: FontWeight.bold)), Text(s, style: TextStyle(color: mint.withOpacity(.65), fontSize: 11))])])));
}

class _HeroCard extends StatelessWidget { final VoidCallback onTap; const _HeroCard({required this.onTap}); @override Widget build(BuildContext context) => InkWell(onTap: onTap, borderRadius: BorderRadius.circular(26), child: Container(height: 190, padding: const EdgeInsets.all(22), decoration: BoxDecoration(borderRadius: BorderRadius.circular(26), gradient: const LinearGradient(begin: Alignment.topLeft, end: Alignment.bottomRight, colors: [Color(0xFF28664F), Color(0xFF102D25)]), border: Border.all(color: gold.withOpacity(.35))), child: Stack(children: [Positioned(right: -8, bottom: -24, child: Icon(Icons.spa_rounded, size: 160, color: Colors.white.withOpacity(.055))), Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('مساحة سكينة', style: TextStyle(color: mint, fontSize: 13)), const SizedBox(height: 9), Text('ابدأ أثرك\nبذكر الله', style: GoogleFonts.amiri(fontSize: 29, height: 1.2, color: paper, fontWeight: FontWeight.bold)), const Spacer(), Row(children: [const Text('ابدأ التسبيح', style: TextStyle(color: gold, fontWeight: FontWeight.bold)), const SizedBox(width: 8), const Icon(Icons.arrow_forward_rounded, color: gold, size: 18)])])]))); }

class TasbeehPage extends StatefulWidget { const TasbeehPage({super.key}); @override State<TasbeehPage> createState() => _TasbeehPageState(); }
class _TasbeehPageState extends State<TasbeehPage> {
  int count = 0, goal = 33, scene = 0; bool listening = false; String phrase = 'سبحان الله';
  final speech = stt.SpeechToText(); DateTime last = DateTime.fromMillisecondsSinceEpoch(0); bool ready = false;
  final videos = List.generate(6, (i) => 'assets/videos/scene_0${i+1}.mp4');
  @override void initState() { super.initState(); _load(); }
  Future<void> _load() async { final p = await SharedPreferences.getInstance(); setState(() { count = p.getInt('athar_count') ?? 0; }); }
  Future<void> _save() async { final p = await SharedPreferences.getInstance(); await p.setInt('athar_count', count); }
  Future<void> _start() async { ready = await speech.initialize(); if (!ready) { if (mounted) ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تعذر تشغيل التعرف على الصوت. تحقق من إذن الميكروفون واللغة المدعومة.'))); return; } setState(() => listening = true); speech.listen(localeId: 'ar', listenFor: const Duration(minutes: 2), pauseFor: const Duration(seconds: 3), onResult: (r) { final words = r.recognizedWords.replaceAll('أ', 'ا').replaceAll('إ', 'ا').replaceAll('آ', 'ا'); if (words.contains('سبحان الله') && DateTime.now().difference(last).inMilliseconds > 1300) { last = DateTime.now(); _increment(); } }); }
  void _increment() { setState(() { count++; scene = (count ~/ 10).clamp(0, 5); }); _save(); }
  void _stop() { speech.stop(); setState(() => listening = false); }
  @override void dispose() { speech.stop(); super.dispose(); }
  @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [Row(children: [Text('مساحة التسبيح', style: _heading()), const Spacer(), IconButton(onPressed: () { setState(() { count = 0; }); _save(); }, icon: const Icon(Icons.restart_alt_rounded, color: gold))]), const SizedBox(height: 14), VideoScene(asset: videos[scene]), const SizedBox(height: 16), Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: deep, borderRadius: BorderRadius.circular(24), border: Border.all(color: gold.withOpacity(.22))), child: Column(children: [Text(phrase, style: GoogleFonts.amiri(fontSize: 27, color: gold)), const SizedBox(height: 8), Text('$count', style: GoogleFonts.cinzel(fontSize: 54, color: paper)), Text('من $goal تسبيحة', style: TextStyle(color: mint.withOpacity(.75))), const SizedBox(height: 14), ClipRRect(borderRadius: BorderRadius.circular(8), child: LinearProgressIndicator(value: (count % goal) / goal, minHeight: 7, backgroundColor: Colors.white10, color: gold)), const SizedBox(height: 16), Wrap(spacing: 8, children: [for (final g in [33, 100, 300]) ChoiceChip(label: Text('$g'), selected: goal == g, onSelected: (_) => setState(() => goal = g))])])), const SizedBox(height: 18), Row(children: [Expanded(child: FilledButton.icon(onPressed: listening ? _stop : _start, icon: Icon(listening ? Icons.stop_rounded : Icons.mic_rounded), label: Text(listening ? 'إيقاف الاستماع' : 'ابدأ الذكر بصوتك'), style: FilledButton.styleFrom(backgroundColor: listening ? const Color(0xFF9D5145) : emerald, foregroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 16)))), const SizedBox(width: 10), IconButton.filledTonal(onPressed: _increment, icon: const Icon(Icons.add), tooltip: 'زيادة يدوية')]), const SizedBox(height: 8), Text('يُحتسب الذكر عند تعرف الجهاز على عبارة «سبحان الله». دقة التعرف تختلف حسب الجهاز واللغة والضوضاء المحيطة.', textAlign: TextAlign.center, style: TextStyle(color: mint.withOpacity(.55), fontSize: 11))]);
}

class VideoScene extends StatefulWidget { final String asset; const VideoScene({super.key, required this.asset}); @override State<VideoScene> createState() => _VideoSceneState(); }
class _VideoSceneState extends State<VideoScene> { late VideoPlayerController c; @override void initState() { super.initState(); c = VideoPlayerController.asset(widget.asset)..initialize().then((_) { if (mounted) setState(() {}); c.setLooping(true); c.setVolume(0); c.play(); }); } @override void didUpdateWidget(covariant VideoScene old) { super.didUpdateWidget(old); if (old.asset != widget.asset) { c.dispose(); c = VideoPlayerController.asset(widget.asset)..initialize().then((_) { if (mounted) setState(() {}); c.setLooping(true); c.setVolume(0); c.play(); }); } } @override void dispose() { c.dispose(); super.dispose(); } @override Widget build(BuildContext context) => ClipRRect(borderRadius: BorderRadius.circular(22), child: SizedBox(height: 180, width: double.infinity, child: c.value.isInitialized ? VideoPlayer(c) : Container(color: deep, child: const Center(child: CircularProgressIndicator(color: gold))))); }

class PrayerPage extends StatelessWidget { const PrayerPage({super.key}); @override Widget build(BuildContext context) { final items = [('الفجر','05:18'),('الشروق','06:48'),('الظهر','12:42'),('العصر','15:55'),('المغرب','18:21'),('العشاء','19:45')]; return ListView(padding: const EdgeInsets.all(20), children: [Text('الصلاة والقبلة', style: _heading()), const SizedBox(height: 16), Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFF245B47), deep]), borderRadius: BorderRadius.circular(24)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('الصلاة القادمة', style: TextStyle(color: mint)), const SizedBox(height: 6), Text('المغرب', style: GoogleFonts.amiri(color: paper, fontSize: 32)), Text('18:21', style: GoogleFonts.cinzel(color: gold, fontSize: 34)), const Text('أوران، الجزائر • أوقات تجريبية للمعاينة', style: TextStyle(color: mint, fontSize: 11))])), const SizedBox(height: 18), _sectionTitle('مواقيت الصلاة'), ...items.map((e) => Container(margin: const EdgeInsets.only(bottom: 8), padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13), decoration: BoxDecoration(color: deep, borderRadius: BorderRadius.circular(15)), child: Row(children: [const Icon(Icons.access_time_rounded, color: gold, size: 19), const SizedBox(width: 12), Text(e.$1, style: const TextStyle(color: paper, fontSize: 16)), const Spacer(), Text(e.$2, style: const TextStyle(color: mint, fontWeight: FontWeight.bold))])), const SizedBox(height: 14), _ActionCard(icon: Icons.explore_rounded, title: 'اتجاه القبلة', subtitle: 'تحديد الاتجاه بالبوصلة بعد تفعيل الموقع ومستشعر الجهاز', onTap: () => _info(context, 'القبلة', 'واجهة القبلة جاهزة للتصميم، ويلزم ربطها بموقع الجهاز ومستشعر البوصلة لضبط الاتجاه الحقيقي.')), _ActionCard(icon: Icons.notifications_active_rounded, title: 'إعداد الأذان والتنبيهات', subtitle: 'اختيار صوت المؤذن والتنبيه قبل الصلاة', onTap: () => _info(context, 'الأذان', 'يلزم ربط محرك مواقيت الصلاة وإعدادات التنبيه والإشعارات قبل اعتماد الأوقات الفعلية.'))]); } }

class QuranPage extends StatelessWidget { const QuranPage({super.key}); final surahs = const ['الفاتحة','البقرة','آل عمران','النساء','المائدة','الأنعام','الأعراف','الأنفال','التوبة','يونس','هود','يوسف','الرعد','إبراهيم','الحجر','النحل']; @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [Text('القرآن الكريم', style: _heading()), const SizedBox(height: 8), Text('نورٌ تتلوه القلوب', style: TextStyle(color: mint.withOpacity(.7))), const SizedBox(height: 18), Container(padding: const EdgeInsets.all(18), decoration: BoxDecoration(color: deep, borderRadius: BorderRadius.circular(20)), child: Row(children: [const Icon(Icons.bookmark_added_rounded, color: gold, size: 30), const SizedBox(width: 12), const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('متابعة القراءة', style: TextStyle(color: paper, fontWeight: FontWeight.bold)), Text('ابدأ من سورة الفاتحة', style: TextStyle(color: mint, fontSize: 12))])), const Icon(Icons.chevron_left, color: gold)])), const SizedBox(height: 18), ...surahs.asMap().entries.map((e) => ListTile(contentPadding: const EdgeInsets.symmetric(horizontal: 12), leading: CircleAvatar(backgroundColor: emerald.withOpacity(.25), child: Text('${e.key + 1}', style: const TextStyle(color: gold))), title: Text('سورة ${e.value}', style: const TextStyle(color: paper)), trailing: const Icon(Icons.play_circle_outline_rounded, color: gold), onTap: () => _info(context, 'سورة ${e.value}', 'تُضاف هنا التلاوة والنص القرآني المعتمد مع اختيار القارئ وحفظ موضع القراءة.')))]); }

class MorePage extends StatelessWidget { final VoidCallback onTheme; final bool dark; final ValueChanged<int> onOpen; const MorePage({super.key, required this.onTheme, required this.dark, required this.onOpen}); @override Widget build(BuildContext context) => ListView(padding: const EdgeInsets.all(20), children: [Text('المزيد من أثر', style: _heading()), const SizedBox(height: 16), _ActionCard(icon: Icons.shield_moon_rounded, title: 'حصن المسلم', subtitle: 'أذكار الصباح والمساء والنوم وغيرها', onTap: () => _info(context, 'حصن المسلم', 'قسم للأذكار اليومية مصنفة حسب الوقت والمناسبة، مع النص والتكرار ومصدر الذكر.')), _ActionCard(icon: Icons.auto_stories_rounded, title: 'روايات وقصص دينية', subtitle: 'قصص الأنبياء والسيرة والعبر', onTap: () => _info(context, 'الروايات الدينية', 'مكتبة قصص موثقة مع بيان المصادر ودرجة الروايات عند الحاجة.')), _ActionCard(icon: Icons.headphones_rounded, title: 'صوتيات المشايخ', subtitle: 'تلاوات ودروس ومحاضرات', onTap: () => _info(context, 'الصوتيات', 'قائمة صوتية قابلة للتوسعة لإضافة القراء والمشايخ والملفات الصوتية المرخصة.')), _ActionCard(icon: Icons.nightlight_round, title: 'الوضع الليلي', subtitle: dark ? 'مفعّل حالياً' : 'غير مفعّل', onTap: onTheme), const SizedBox(height: 18), Container(padding: const EdgeInsets.all(22), decoration: BoxDecoration(color: deep, borderRadius: BorderRadius.circular(22), border: Border.all(color: gold.withOpacity(.2))), child: Column(children: [const Icon(Icons.spa_rounded, color: gold, size: 34), const SizedBox(height: 10), Text('أثر الذكر – ATHAR', style: GoogleFonts.amiri(color: paper, fontSize: 25)), const SizedBox(height: 4), const Text('إعداد وتطوير', style: TextStyle(color: mint)), const SizedBox(height: 4), Text('صالحي حسام', style: TextStyle(color: gold, fontWeight: FontWeight.bold, fontSize: 17)), const SizedBox(height: 12), Text('نسأل الله أن يجعله عملاً نافعاً وأثراً طيباً', textAlign: TextAlign.center, style: TextStyle(color: mint.withOpacity(.7), fontSize: 12))]))]); }
}

class _ActionCard extends StatelessWidget { final IconData icon; final String title, subtitle; final VoidCallback onTap; const _ActionCard({required this.icon, required this.title, required this.subtitle, required this.onTap}); @override Widget build(BuildContext context) => Card(color: deep, margin: const EdgeInsets.only(bottom: 10), child: ListTile(onTap: onTap, leading: Icon(icon, color: gold, size: 27), title: Text(title, style: const TextStyle(color: paper, fontWeight: FontWeight.bold)), subtitle: Text(subtitle, style: TextStyle(color: mint.withOpacity(.65), fontSize: 11)), trailing: const Icon(Icons.chevron_left, color: gold))); }

TextStyle _heading() => GoogleFonts.amiri(fontSize: 26, fontWeight: FontWeight.bold, color: paper);
Widget _sectionTitle(String s) => Padding(padding: const EdgeInsets.only(bottom: 10), child: Text(s, style: GoogleFonts.amiri(fontSize: 21, color: gold, fontWeight: FontWeight.bold)));
void _info(BuildContext c, String title, String msg) => showDialog(context: c, builder: (_) => AlertDialog(backgroundColor: deep, title: Text(title, style: const TextStyle(color: gold)), content: Text(msg, style: const TextStyle(color: paper)), actions: [TextButton(onPressed: () => Navigator.pop(c), child: const Text('حسناً'))]));