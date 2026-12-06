// 1. موديل البيانات: بيمثل شكل المركز الطبي أو المعمل الواحد
class MedicalCenter {
  final String name, imagePath, rating, distance, location, services, category;
  final List<String> supportedCategories; // أنواع التحاليل أو الأشعة اللي المركز بيقدمها
  const MedicalCenter({ /* ... */ });
}

class LabTestsRadiologyScreen extends StatefulWidget {
  const LabTestsRadiologyScreen({super.key});
  @override
  State<LabTestsRadiologyScreen> createState() => _LabTestsRadiologyScreenState();
}

class _LabTestsRadiologyScreenState extends State<LabTestsRadiologyScreen> {
  int selectedTab = 0;       // 0 = التحاليل ، 1 = الأشعة
  int selectedCategory = -1; // -1 معناها مفيش فلتر مختار (عرض الكل)
  final searchController = TextEditingController(); // للبحث الفوري

  // قوائم البيانات: أسماء وأيقونات التحاليل/الأشعة + قائمة labs وقائمة radiologyCenters
  final List<MedicalCenter> labs = const [ /* الأهرام، كايرو سكان، معامل البرج */ ];
  final List<MedicalCenter> radiologyCenters = const [ /* دار الطب، كابيتال سكان، البرج */ ];

  // 2. دالة الفلترة والبحث الذكية
  List<MedicalCenter> get filteredCenters {
    // بنختار القائمة حسب التبويب المفتوح (تحاليل ولا أشعة)
    final centers = selectedTab == 0 ? labs : radiologyCenters;
    final query = searchController.text.trim().toLowerCase();
    final categories = selectedTab == 0 ? labCategories : radiologyCategories;
    final selectedName = selectedCategory >= 0 ? categories[selectedCategory] : null;

    return centers.where((center) {
      // البحث بيطابق: اسم المركز، المنطقة، الخدمات، أو الفئات المدعومة
      final matchesSearch = query.isEmpty ||
          center.name.toLowerCase().contains(query) ||
          center.location.toLowerCase().contains(query) ||
          center.services.toLowerCase().contains(query);

      // الفلترة حسب الأيقونة المختارة من فوق (مثلاً: هرمونات أو رنين مغناطيسي)
      final matchesCategory = selectedName == null ||
          center.supportedCategories.contains(selectedName);

      return matchesSearch && matchesCategory;
    }).toList();
  }

  // التبديل بين تبويب التحاليل وتبويب الأشعة مع تصفير البحث والفلتر
  void switchTab(int index) {
    setState(() {
      selectedTab = index;
      selectedCategory = -1;
      searchController.clear();
    });
  }

  // نافذة تأكيد الحجز عند الضغط على "احجز الآن"
  void _showBookingDialog(MedicalCenter center) {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('حجز موعد'),
        content: Text('${center.name} - تم تأكيد الحجز'),
        actions: [
          ElevatedButton(onPressed: () => Navigator.pop(dialogContext), child: const Text('حسناً')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _buildHeader(), // العنوان بيتغير تلقائياً ('التحاليل' أو 'الأشعة') + اللوجو
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildSearchBar(),  // TextField بينادي setState مع كل حرف
                  _buildTabs(),       // زرارين التبديل بين التحاليل والأشعة بـ AnimatedContainer
                  _buildCategories(), // ListView أفقي لأشهر الأنواع بأيقونات SvgPicture.asset
                  ...filteredCenters.map(_buildCenterCard), // عرض كروت المراكز المتطابقة
                  if (filteredCenters.isEmpty) _buildEmptyState(), // رسالة لو مفيش نتائج
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNavigation(),
    );
  }
}