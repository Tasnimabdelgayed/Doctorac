// موديل الدكتور (بيحتوي على LatLng coordinates للخريطة)
class Doctor {
  final String id, name, title, specialty, location, imagePath, about;
  final double rating;
  final int reviewsCount, experienceYears, price;
  final List<String> specialties;
  final LatLng coordinates; // خط الطول والعرض
  const Doctor({ /* ... */ });
}

class DoctorDetailsScreen extends StatefulWidget {
  final Doctor doctor; // بنستقبل الدكتور من الشاشة اللي قبلها
  const DoctorDetailsScreen({super.key, required this.doctor});
  @override
  State<DoctorDetailsScreen> createState() => _DoctorDetailsScreenState();
}

class _DoctorDetailsScreenState extends State<DoctorDetailsScreen> {
  int selectedDateIndex = 1; // اليوم المختار
  int selectedTimeIndex = 1; // الوقت المختار
  bool isAboutExpanded = false; // لتوسيع أو تقليل النبذة عن الطبيب

  // الخريطة الحقيقية باستخدام باكدج flutter_map و OpenStreetMap
  Widget _buildRealMapWidget() {
    return SizedBox(
      height: 180,
      child: FlutterMap(
        options: MapOptions(
          initialCenter: widget.doctor.coordinates, // مركز الخريطة على موقع الدكتور
          initialZoom: 14.5,
        ),
        children: [
          // طبقة خرائط OpenStreetMap المجانية
          TileLayer(urlTemplate: 'https://tile.openstreetmap.org/{z}/{x}/{y}.png'),
          // طبقة الدبوس (Marker) على موقع الدكتور
          MarkerLayer(markers: [
            Marker(point: widget.doctor.coordinates, child: const Icon(Icons.location_on, color: Colors.red)),
          ]),
        ],
      ),
    );
  }

  // نافذة تأكيد الحجز بـ AlertDialog ثم SnackBar
  void _confirmBooking(BuildContext context) {
    showDialog(context: context, builder: (_) => AlertDialog( /* يعرض الاسم واليوم والوقت والسعر */ ));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildDoctorAvatarWithHalo(), // صورة الدكتور وعلامة الأونلاين الخضراء
            // النبذة: maxLines بيتغير حسب isAboutExpanded
            Text(widget.doctor.about, maxLines: isAboutExpanded ? 10 : 3),
            _buildRealMapWidget(), // الخريطة التفاعلية
            // قائمة الأيام الأفقية (ListView) + أوقات اليوم (Wrap) بتتغير بـ setState
          ],
        ),
      ),
      // زرار الحجز الثابت تحت الشاشة
      bottomSheet: ElevatedButton(onPressed: () => _confirmBooking(context), child: const Text('احجز موعد الزيارة المنزلية')),
    );
  }
}