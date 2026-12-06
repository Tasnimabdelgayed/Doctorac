// قائمة بيانات الأطباء (كل دكتور ليه إحداثيات LatLng عشان الخريطة)
final List<Doctor> allMockDoctors = [/* 5 أطباء */];

class DoctorHomeCareScreen extends StatefulWidget {
  const DoctorHomeCareScreen({super.key});
  @override
  State<DoctorHomeCareScreen> createState() => _DoctorHomeCareScreenState();
}

class _DoctorHomeCareScreenState extends State<DoctorHomeCareScreen> {
  final _searchController = TextEditingController();
  String selectedSpecialty = 'الكل';
  String selectedArea = 'الكل';
  String selectedPriceSort = 'الافتراضي';
  bool showAll = false; // لعرض أول 3 أطباء بس أو الكل

  // دالة الفلترة والترتيب (بتطبق البحث + التخصص + المنطقة + ترتيب السعر)
  List<Doctor> get filteredDoctors {
    var list = List<Doctor>.from(allMockDoctors);
    final query = _searchController.text.trim().toLowerCase();

    if (query.isNotEmpty) {
      list = list
          .where(
            (doc) =>
                doc.name.toLowerCase().contains(query) ||
                doc.location.contains(query),
          )
          .toList();
    }
    if (selectedSpecialty != 'الكل')
      list = list.where((d) => d.specialty == selectedSpecialty).toList();
    if (selectedArea != 'الكل')
      list = list.where((d) => d.location == selectedArea).toList();

    // الترتيب حسب السعر باستخدام .sort()
    if (selectedPriceSort == 'الأقل سعراً')
      list.sort((a, b) => a.price.compareTo(b.price));
    if (selectedPriceSort == 'الأعلى سعراً')
      list.sort((a, b) => b.price.compareTo(a.price));
    return list;
  }

  // فتح شاشة تفاصيل الدكتور وإرسال كائن Doctor معاها
  void _navigateToDetails(BuildContext context, Doctor doctor) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => DoctorDetailsScreen(doctor: doctor)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final doctorsToDisplay = showAll
        ? filteredDoctors
        : filteredDoctors.take(3).toList();
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            _buildServiceBanner(), // بانر تعريفي بـ Stack و ShaderMask
            TextField(
              controller: _searchController,
              onChanged: (_) => setState(() {}),
            ), // البحث
            // صف الفلاتر -> كل فلتر بيفتح showModalBottomSheet
            Row(children: [/* السعر، المنطقة، التخصص، تصفية */]),
            // قائمة كروت الأطباء
            ListView.separated(
              itemCount: doctorsToDisplay.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (_, i) =>
                  _buildDoctorCard(context, doctorsToDisplay[i]),
            ),
          ],
        ),
      ),
    );
  }
}
