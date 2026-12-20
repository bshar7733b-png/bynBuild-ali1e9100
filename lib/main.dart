// ignore_for_file: deprecated_member_use
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() => runApp(const BestNetApp());

const forest = Color(0xFF183B29);
const leaf = Color(0xFF78B64A);
const routerUrl = 'http://172.20.0.1';
const adminPhone = '967777003452';
const developerPhone = '967773332124';
const instagramUrl = 'https://www.instagram.com/sjn5t?gwpx=OTA0N2N1c250dGU3';

class BestNetApp extends StatelessWidget {
  const BestNetApp({super.key});
  @override
  Widget build(BuildContext context) => MaterialApp(
    debugShowCheckedModeBanner: false,
    title: 'شبكة الأفضل نت',
    theme: ThemeData(useMaterial3: true, colorScheme: ColorScheme.fromSeed(seedColor: forest), scaffoldBackgroundColor: const Color(0xFFF7F7F7)),
    home: const HomePage(),
  );
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  final cardController = TextEditingController();
  @override
  void dispose() { cardController.dispose(); super.dispose(); }

  Future<void> openUrl(String value) async {
    try {
      final ok = await launchUrl(Uri.parse(value), mode: LaunchMode.externalApplication);
      if (!ok && mounted) _message('تعذر فتح الرابط على هذا الجهاز');
    } catch (_) { if (mounted) _message('تعذر فتح الرابط'); }
  }
  void _message(String text) => ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(text)));
  Future<void> whatsapp(String phone) => openUrl('https://wa.me/$phone');
  void showSection(String title, Widget child) {
    showModalBottomSheet(context: context, isScrollControlled: true, backgroundColor: Colors.transparent,
      builder: (_) => Directionality(textDirection: TextDirection.rtl, child: Container(
        constraints: BoxConstraints(maxHeight: MediaQuery.of(context).size.height * .78),
        decoration: const BoxDecoration(color: Colors.white, borderRadius: BorderRadius.vertical(top: Radius.circular(26))),
        child: Column(mainAxisSize: MainAxisSize.min, children: [
          const SizedBox(height: 12), Container(width: 42, height: 5, decoration: BoxDecoration(color: Colors.black12, borderRadius: BorderRadius.circular(8))),
          Padding(padding: const EdgeInsets.all(18), child: Text(title, style: const TextStyle(color: forest, fontSize: 22, fontWeight: FontWeight.bold))),
          Flexible(child: SingleChildScrollView(padding: const EdgeInsets.fromLTRB(16, 0, 16, 24), child: child)),
        ]),
      )));
  }

  Widget circle(String label, IconData icon, VoidCallback action) => InkWell(
    onTap: action, borderRadius: BorderRadius.circular(100),
    child: Container(width: 92, height: 92, decoration: BoxDecoration(color: Colors.white, shape: BoxShape.circle, border: Border.all(color: leaf, width: 1.6), boxShadow: const [BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 3))]),
      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(icon, color: forest, size: 23), const SizedBox(height: 5), Text(label, textAlign: TextAlign.center, style: const TextStyle(color: forest, fontSize: 13, fontWeight: FontWeight.bold))])));

  Widget prices() {
    const data = <List<String>>[
      ['الفئة', 'الوقت', 'الرصيد', 'الصلاحية'],
      ['200', 'مفتوح', '650 ميجا', '1 يوم'],
      ['300', 'مفتوح', '1 جيجا', '2 أيام'],
      ['500', 'مفتوح', '1900 ميجا', '5 أيام'],
      ['1000', 'مفتوح', '3.5 جيجا', '10 أيام'],
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.black,
        borderRadius: BorderRadius.circular(17),
      ),
      child: Column(
        children: [
          for (var rowIndex = 0; rowIndex < data.length; rowIndex++)
            Container(
              padding: const EdgeInsets.symmetric(
                vertical: 15,
                horizontal: 3,
              ),
              decoration: BoxDecoration(
                color: rowIndex == 0
                    ? const Color(0xFF292929)
                    : Colors.black,
                border: const Border(
                  bottom: BorderSide(color: Colors.white, width: 1),
                ),
              ),
              child: Row(
                children: [
                  for (var columnIndex = 0;
                      columnIndex < data[rowIndex].length;
                      columnIndex++)
                    Expanded(
                      child: Text(
                        data[rowIndex][columnIndex],
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: rowIndex == 0 ? 12 : 13,
                          fontWeight: rowIndex == 0 || columnIndex == 0
                              ? FontWeight.bold
                              : FontWeight.normal,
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

  Widget outlineButton(String label, IconData icon, VoidCallback action) => OutlinedButton.icon(onPressed: action, icon: Icon(icon, color: forest), label: Text(label, style: const TextStyle(color: forest, fontWeight: FontWeight.bold, fontSize: 13)), style: OutlinedButton.styleFrom(side: const BorderSide(color: leaf), padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 5), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(13))));
  Widget developerButton(String label, IconData icon, VoidCallback action) => Expanded(child: ElevatedButton.icon(onPressed: action, icon: Icon(icon, size: 17), label: Text(label, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 12)), style: ElevatedButton.styleFrom(foregroundColor: forest, backgroundColor: Colors.white, padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 4), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)))));

  @override
  Widget build(BuildContext context) => Directionality(textDirection: TextDirection.rtl, child: Scaffold(body: SafeArea(child: Container(
    margin: const EdgeInsets.all(9), decoration: BoxDecoration(color: Colors.white, border: Border.all(color: const Color(0xFF222222), width: 4), boxShadow: const [BoxShadow(color: Colors.black26, blurRadius: 14, offset: Offset(0, 4))]),
    child: Stack(children: [Positioned.fill(child: CustomPaint(painter: RibbonPainter())), SingleChildScrollView(padding: const EdgeInsets.fromLTRB(17, 23, 17, 20), child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
      const Text('شبكة', textAlign: TextAlign.right, style: TextStyle(color: forest, fontSize: 48, fontWeight: FontWeight.w900, height: 1.05)),
      const Text('الأفضل نت', textAlign: TextAlign.right, style: TextStyle(color: Colors.black, fontSize: 34, fontWeight: FontWeight.w800)),
      const SizedBox(height: 9), const Text('مرحباً بك في شبكة الأفضل نت', textAlign: TextAlign.right, style: TextStyle(color: forest, fontSize: 16, fontWeight: FontWeight.w600)),
      const SizedBox(height: 22), Container(padding: const EdgeInsets.symmetric(vertical: 13), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFBFC8C1), forest]), borderRadius: BorderRadius.circular(22)), child: const Text('اختر خدماتك من هنا', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold))),
      const SizedBox(height: 24), TextField(controller: cardController, textAlign: TextAlign.right, keyboardType: TextInputType.number, decoration: const InputDecoration(hintText: 'ادخل رمز البطاقة هنا', prefixIcon: Icon(Icons.person, color: Colors.black), enabledBorder: UnderlineInputBorder(borderSide: BorderSide(color: forest, width: 2)), focusedBorder: UnderlineInputBorder(borderSide: BorderSide(color: leaf, width: 2)))),
      const SizedBox(height: 20), SizedBox(height: 60, child: OutlinedButton.icon(onPressed: () => openUrl(routerUrl), icon: const Icon(Icons.chevron_left, size: 31, color: forest), label: const Text('تسجيل الدخول', style: TextStyle(color: forest, fontSize: 21, fontWeight: FontWeight.bold)), style: OutlinedButton.styleFrom(backgroundColor: Colors.white, side: const BorderSide(color: leaf, width: 2), shape: const StadiumBorder(), elevation: 3))),
      const SizedBox(height: 26), Container(padding: const EdgeInsets.all(13), decoration: BoxDecoration(color: Colors.white.withOpacity(.94), borderRadius: BorderRadius.circular(21), border: Border.all(color: Colors.white, width: 3)), child: Column(children: [
        Container(width: double.infinity, padding: const EdgeInsets.symmetric(vertical: 13), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFB9C3BC), forest]), borderRadius: BorderRadius.circular(21)), child: const Text('خدمات الشبكة', textAlign: TextAlign.center, style: TextStyle(color: Colors.white, fontSize: 19, fontWeight: FontWeight.bold))),
        const SizedBox(height: 17), Wrap(alignment: WrapAlignment.spaceEvenly, spacing: 9, runSpacing: 12, children: [
          circle('الأسعار', Icons.price_change, () => showSection('أسعار البطاقات', prices())),
          circle('نقاط البيع', Icons.storefront, () => showSection('نقاط البيع', const Padding(padding: EdgeInsets.all(12), child: Text('للاستفسار عن أقرب نقطة بيع، تواصل مع إدارة الشبكة.', textAlign: TextAlign.center, style: TextStyle(fontSize: 16, height: 1.8))))),
          circle('خطوط', Icons.router, () => showSection('خدمات الخطوط', const Padding(padding: EdgeInsets.all(12), child: Text('للاستفسار عن خدمات الخطوط وتفعيلها، تواصل مع الإدارة.', textAlign: TextAlign.center, style: TextStyle(fontSize: 16, height: 1.8))))),
          circle('الاشتراك', Icons.wifi, () => openUrl(routerUrl)),
        ]), const SizedBox(height: 16), const Divider(color: forest), const Text('رقم التواصل مع الإدارة', style: TextStyle(color: forest, fontWeight: FontWeight.bold)), const SizedBox(height: 5), const Text(adminPhone, textDirection: TextDirection.ltr, style: TextStyle(color: Colors.black, fontSize: 19, fontWeight: FontWeight.bold)), const SizedBox(height: 9), Row(children: [Expanded(child: outlineButton('واتساب الإدارة', Icons.chat, () => whatsapp(adminPhone))), const SizedBox(width: 8), Expanded(child: outlineButton('اتصال بالإدارة', Icons.call, () => openUrl('tel:$adminPhone')))]),
      ])),
      const SizedBox(height: 20), Container(padding: const EdgeInsets.all(15), decoration: BoxDecoration(color: const Color(0xFF101010), borderRadius: BorderRadius.circular(19), border: Border.all(color: Colors.grey, width: 2)), child: Column(children: [const Text('تواصل مع المطور', style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)), const SizedBox(height: 4), const Text('BASHAR', style: TextStyle(color: Colors.white, fontSize: 25, letterSpacing: 2, fontWeight: FontWeight.w900)), const SizedBox(height: 11), Row(children: [developerButton('عبر واتساب', Icons.chat, () => whatsapp(developerPhone)), const SizedBox(width: 9), developerButton('انستغرام', Icons.camera_alt, () => openUrl(instagramUrl))])])),
      const SizedBox(height: 12), const Text('© شبكة الأفضل نت', textAlign: TextAlign.center, style: TextStyle(color: forest, fontSize: 12)),
    ]))]))))));
}

class RibbonPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..style = PaintingStyle.fill;
    final top = Path()..moveTo(0, 0)..lineTo(size.width * .58, 0)..lineTo(size.width * .19, size.height * .32)..lineTo(0, size.height * .5)..close();
    paint.color = const Color(0xFF151515); canvas.drawPath(top, paint);
    final band = Path()..moveTo(0, size.height * .35)..lineTo(size.width * .12, size.height * .46)..lineTo(size.width, size.height * .98)..lineTo(size.width, size.height * .90)..lineTo(size.width * .16, size.height * .39)..close();
    paint.color = const Color(0xFFBDBDBD).withOpacity(.62); canvas.drawPath(band, paint);
    final bottom = Path()..moveTo(0, size.height * .89)..quadraticBezierTo(size.width * .2, size.height * .78, size.width * .4, size.height * .91)..lineTo(size.width * .52, size.height)..lineTo(0, size.height)..close();
    paint.color = const Color(0xFF171717); canvas.drawPath(bottom, paint);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
