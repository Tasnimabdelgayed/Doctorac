class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key});
  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  final _controller = TextEditingController(); // قراءة نص البحث
  String _query = '';

  // قائمة الـ 10 تخصصات (كل عنصر Tuple فيها الاسم واسم أيقونة الـ SVG)
  static const _specialties = [
    ('جلدية', 'dermatology.svg'),
    ('أسنان', 'tooth.svg') /* ... */,
  ];

  // دالة توحيد الحروف العربية عشان البحث يشتغل صح حتى لو فيه اختلاف همزات أو تاء مربوطة
  String _normalizeArabic(String value) {
    return value
        .trim()
        .toLowerCase()
        .replaceAll('أ', 'ا')
        .replaceAll('إ', 'ا')
        .replaceAll('آ', 'ا')
        .replaceAll('ة', 'ه')
        .replaceAll('ى', 'ي');
  }

  // بتجيب الدكاترة المطابقين للي المستخدم بيكتبه لحظياً
  List<SearchDoctor> get _matchingDoctors {
    if (_query.isEmpty) return [];
    return searchDoctors.where((doctor) {
      final searchable = _normalizeArabic(
        '${doctor.title} ${doctor.name} ${doctor.area}',
      );
      return searchable.contains(_normalizeArabic(_query));
    }).toList();
  }

  // فتح شاشة النتائج وبعت التخصص أو نص البحث معاها
  void _openResults({String specialty = 'الكل', String query = ''}) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) =>
            SearchResultsScreen(specialty: specialty, initialQuery: query),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final searching = _query.trim().isNotEmpty; // هل المستخدم بيكتب دلوقتي؟
    return Scaffold(
      body: Column(
        children: [
          _header(), // فيه TextField بيحدث _query مع كل حرف بـ setState
          Expanded(
            child: ListView(
              children: [
                // لو بيكتب -> اعرض اقتراحات الدكاترة
                if (searching) ..._matchingDoctors.map(_doctorSuggestion),
                // لو مش بيكتب -> اعرض قائمة التخصصات الـ 10
                if (!searching) ..._specialties.map(_specialtyRow),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
