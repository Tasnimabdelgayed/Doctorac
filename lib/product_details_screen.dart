class ProductDetailsScreen extends StatefulWidget {
  final Product
  product; // بنستقبل المنتج اللي المستخدم ضغط عليه من الشاشة اللي قبلها
  const ProductDetailsScreen({super.key, required this.product});
  @override
  State<ProductDetailsScreen> createState() => _ProductDetailsScreenState();
}

class _ProductDetailsScreenState extends State<ProductDetailsScreen> {
  final _pageController = PageController(); // للتحكم في تقليب الصور
  int _page = 0; // رقم الصورة الحالية في الكاروسيل
  int _qty = 1; // الكمية اللي المستخدم اختارها قبل الإضافة للسلة

  void _addToCart() {
    CartStore.add(widget.product.id, _qty); // إضافة للمخزن المشترك
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text('تمت إضافة $_qty × ${widget.product.name} إلى السلة'),
      ),
    );
    setState(() => _qty = 1); // تصفير العداد لـ 1 تاني
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: ListView(
        children: [
          _topBar(), // رجوع + قلب المفضلة + أيقونة السلة بالـ Badge
          // صور المنتج جوه Hero (نفس الـ tag بتاع شاشة القائمة) + PageView.builder
          Hero(
            tag: 'product-${widget.product.id}',
            child: PageView.builder(/* ... */),
          ),
          Text(widget.product.name),
          Text('من ${fmtPrice(widget.product.price)}'),
          _qtyBox(), // زرار + و - لتعديل _qty بـ setState
          _addButton(), // زرار "أضف للسلة" بينادي _addToCart ويعرض السعر × الكمية
          _features(), // 3 مميزات (توصيل، متوفر، أصلي 100%)
          // قائمة المكونات بتتفتح وتتقفل باستخدام ExpansionTile
          ExpansionTile(title: const Text('المكونات'), children: [/* ... */]),
        ],
      ),
    );
  }
}
