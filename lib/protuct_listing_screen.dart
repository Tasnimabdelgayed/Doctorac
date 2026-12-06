// 1. موديل البيانات: بيمثل شكل المنتج الواحد
class Product {
  final String id, name, subtitle, tag, category, image, description;
  final double price, rating;
  final int reviews;
  final List<String> ingredients;
  const Product({ /* ... */ });
}

// 2. مخزن مشترك للسلة والمفضلة (State Management خفيف بـ ValueNotifier)
// أي شاشة بتعدل فيه، باقي الشاشات (زي السلة والتفاصيل) بتتحدث تلقائياً
class CartStore {
  static final ValueNotifier> items = ValueNotifier({}); // {productId: qty}
  static final ValueNotifier<Set<String>> favorites = ValueNotifier({});  // {productId}

  static void add(String id, [int by = 1]) { /* يزود الكمية ويحدث items.value */ }
  static void setQty(String id, int q) { /* لو q <= 0 يحذف المنتج، غير كده يحدثه */ }
  static int get count => /* مجموع كل الكميات في السلة */;
  static double get total => /* مجموع (سعر كل منتج × كميته) */;
  static void toggleFav(String id) { /* يضيف أو يشيل من المفضلة */ }
}

// 3. شاشة قائمة المنتجات
class ProductListingScreen extends StatefulWidget { /* ... */ }

class _ProductListingScreenState extends State<ProductListingScreen> {
  String _query = '';      // نص البحث
  String _filter = 'الكل'; // الفلتر المختار حالياً

  // دالة بتفلتر قائمة allProducts حسب البحث والفلتر المختار
  List<Product> get _visible {
    return allProducts.where((p) {
      final okFilter = _filter == 'الكل' || p.category == _filter;
      final okSearch = _query.isEmpty || p.name.toLowerCase().contains(_query.toLowerCase());
      return okFilter && okSearch;
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          _header(), // عنوان + أيقونة السلة عليها Badge بالعدد (ValueListenableBuilder)
          Expanded(
            child: ListView(
              children: [
                _searchBar(),    // TextField بيعمل setState(() => _query = v)
                _banner(),       // بانر تعريفي
                _filterChips(),  // أزرار الفلاتر (setState(() => _filter = f))
                ..._visible.map(_productCard), // عرض كروت المنتجات المتطابقة
              ],
            ),
          ),
          _cartBar(), // شريط يظهر تحت لو السلة فيها منتجات (يفتح CartScreen)
        ],
      ),
    );
  }
}