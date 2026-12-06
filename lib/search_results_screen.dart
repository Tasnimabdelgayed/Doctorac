// 1. موديل بيانات الدكتور
class SearchDoctor {
  final String title, name, specialty, fullTitle, area, city, center, clinic, image;
  final double rating;
  final int reviews, price, wait;
  const SearchDoctor({ /* ... */ });
}

class SearchResultsScreen extends StatefulWidget {
  final String specialty;    // التخصص اللي جاي من SearchScreen
  final String initialQuery; // كلمة البحث اللي جاية من SearchScreen
  const SearchResultsScreen({super.key, this.specialty = 'الكل', this.initialQuery = ''});

  @override
  State<SearchResultsScreen> createState() => _SearchResultsScreenState();
}

class _SearchResultsScreenState extends State<SearchResultsScreen> {
  late String _query;
  late final TextEditingController _searchController;
  bool _sortByPrice = false; // false = ترتيب بالأعلى تقييماً ، true = بالأقل سعراً
  bool _network = true;      // حالة زرار Switch بتاع "عرض شبكة شامل"

  @override
  void initState() {
    super.initState();
    // بنحط كلمة البحث اللي جاية من الشاشة اللي قبلها جوه الـ TextField
    _query = widget.initialQuery;
    _searchController = TextEditingController(text: widget.initialQuery);
  }

  @override
  Widget build(BuildContext context) {
    // 1. فلترة الدكاترة حسب التخصص أو كلمة البحث (مع توحيد الحروف العربية وترادفات الأسنان)
    final list = searchDoctors.where((d) { /* منطق المطابقة بـ _normalize */ }).toList();

    // 2. الترتيب: يا إما حسب السعر تصاعدي أو التقييم تنازلي
    if (_sortByPrice) {
      list.sort((a, b) => a.price.compareTo(b.price));
    } else {
      list.sort((a, b) => b.rating.compareTo(a.rating));
    }

    return Scaffold(
      body: Column(
        children: [
          _header(context), // العنوان + شريط البحث
          Expanded(
            child: ListView(
              children: [
                _chipsRow(),      // أزرار: الترتيب (بيغير _sortByPrice) + التصفية + الخريطة
                _networkToggle(), // Switch لتفعيل عرض شبكة شامل
                for (final d in list) _DoctorCard(doctor: d), // كروت الدكاترة
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 3. كارت الدكتور (معمول StatefulWidget لوحده عشان زرار المفضلة _fav يتغير في الكارت ده بس)
class _DoctorCard extends StatefulWidget { /* ... */ }