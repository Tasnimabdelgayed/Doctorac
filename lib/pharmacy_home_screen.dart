class PharmacyHomeScreen extends StatefulWidget {
  const PharmacyHomeScreen({super.key});
  @override
  State<PharmacyHomeScreen> createState() => _PharmacyHomeScreenState();
}

class _PharmacyHomeScreenState extends State<PharmacyHomeScreen> {
  int currentIndex = 3;   // التبويب المتفعل في الـ BottomNav
  String searchQuery = ''; // نص البحث اللي المستخدم بيكتبه

  // قائمة الـ 9 أقسام (كل قسم عبارة عن Map فيها الاسم والصورة)
  final List> categories = [
    {'title': 'أدوية عامة', 'image': 'general_medicines.png'},
    {'title': 'فيتامينات ومكملات غذائية', 'image': 'vitamins_and_supplements.jpeg'},
    // ... باقي الـ 9 أقسام
  ];

  @override
  Widget build(BuildContext context) {
    // فلترة الأقسام تلقائياً بناءً على الكلام المكتوب في البحث
    final filteredCategories = categories.where((category) {
      return category['title']!.contains(searchQuery.trim());
    }).toList();

    return Scaffold(
      body: SafeArea(
        // استخدمنا CustomScrollView مع Slivers عشان ندمج عناصر عادية مع Grid في Scroll واحد سلس
        child: CustomScrollView(
          slivers: [
            SliverToBoxAdapter(child: _buildHeader()),      // اللوجو + أيقونة السلة بالعداد
            SliverToBoxAdapter(child: _buildBanner()),      // البانر الإعلاني (Stack)
            SliverToBoxAdapter(child: _buildSearchField()), // حقل البحث (يحدث searchQuery بـ setState)

            // شبكة الأقسام: 3 كروت في كل صف
            SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) => _buildCategoryCard(filteredCategories[index]),
                childCount: filteredCategories.length,
              ),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,      // 3 أعمدة
                crossAxisSpacing: 10,   // المسافة الأفقية
                mainAxisSpacing: 12,    // المسافة الرأسية
                childAspectRatio: 0.78, // نسبة العرض للطول
              ),
            ),

            SliverToBoxAdapter(child: _buildTrustBanner()), // شريط "منتجات أصلية 100%"
          ],
        ),
      ),
      bottomNavigationBar: CustomBottomNavBar(
        currentIndex: currentIndex,
        onTap: (index) => setState(() => currentIndex = index),
      ),
    );
  }

  // كارت القسم الواحد: عند الضغط عليه يفتح شاشة المنتجات ProductListingScreen
  Widget _buildCategoryCard(Map<String, String> category) {
    return InkWell(
      onTap: () => Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => const ProductListingScreen()),
      ),
      child: Column(
        children: [
          Expanded(child: Image.asset('$imagePath${category['image']}')),
          Text(category['title']!),
        ],
      ),
    );
  }
}