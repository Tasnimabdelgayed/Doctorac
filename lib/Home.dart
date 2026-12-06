// 1. موديل المركز الطبي (فيه خط العرض lat وخط الطول lng للـ GPS)
class CenterData {
  final String name, specialties, area, logo, photo;
  final List<String> tags;
  final double lat, lng;
  const CenterData({ /* ... */ });
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int tab = 0; // رقم التبويب الحالي في الـ BottomNav
  final _centersCtrl = ScrollController(); // لمراقبة حركة الـ Scroll في المراكز
  final _centerProgress = ValueNotifier<double>(0); // لتحديث النقط تحت المراكز بدون setState للشاشة كلها

  // دالة مساعدة مختصرة للتنقل لأي شاشة
  void _go(Widget page) => Navigator.push(context, MaterialPageRoute(builder: (_) => page));

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // IndexedStack بيحافظ على حالة كل تبويب (ما بيعيدش تحميل الصفحة لما تبدّل بينهم)
      body: IndexedStack(
        index: tab,
        children: [
          _homeTab(), // الرئيسية: Header + Search + 6 Services Grid + Banner + Doctors + Centers
          _placeholder(Icons.calendar_month_outlined, 'مواعيدي'),
          _placeholder(Icons.account_balance_wallet_outlined, 'محفظتي'),
          const ProfileScreen(),
        ],
      ),
      bottomNavigationBar: _bottomNav(), // بيغير قيمة tab بـ setState
    );
  }
}

// 2. شاشة تفاصيل المركز + الـ GPS (في آخر ملف Home.dart)
class CenterDetailsScreen extends StatelessWidget {
  final CenterData center;
  const CenterDetailsScreen({super.key, required this.center});

  // فتح موقع المركز في تطبيق خرائط جوجل الخارجي باستخدام باكدج url_launcher
  Future<void> _openGoogleMaps(BuildContext context) async {
    final uri = Uri.parse('https://www.google.com/maps/search/?api=1&query=${center.lat},${center.lng}');
    await launchUrl(uri, mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final point = LatLng(center.lat, center.lng); // تحويل الإحداثيات لنقطة على الخريطة
    return Scaffold(
      body: ListView(
        children: [
          _topBar(context), _photo(), _infoCard(),
          // كارت الـ GPS: خريطة OpenStreetMap + دبوس أحمر + زرار فتح جوجل ماب
          FlutterMap(
            options: MapOptions(initialCenter: point, initialZoom: 15),
            children: [
              TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png'),
              MarkerLayer(markers: [Marker(point: point, child: const Icon(Icons.location_on, color: Colors.red))]),
            ],
          ),
          ElevatedButton(onPressed: () => _openGoogleMaps(context), child: const Text('افتح في خرائط جوجل')),
        ],
      ),
    );
  }
}