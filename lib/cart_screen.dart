class CartScreen extends StatefulWidget {
  const CartScreen({super.key});
  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  final _couponCtrl = TextEditingController();
  double _discountPercent = 0; // نسبة الخصم (0.10 يعني 10%)
  int _payment = 0; // 0 = كاش، 1 = المحفظة

  // حسابات السلة التلقائية
  double get _subtotal => CartStore.total;
  double get _discount => _subtotal * _discountPercent;
  double get _delivery =>
      (_subtotal == 0 || _subtotal >= 500) ? 0 : 30; // مجاني من 500 ج
  double get _grandTotal => _subtotal - _discount + _delivery;

  // تطبيق كود الخصم
  void _applyCoupon() {
    setState(() {
      _discountPercent = _couponCtrl.text.trim().toUpperCase() == 'VIT10'
          ? 0.10
          : 0;
    });
  }

  // تأكيد الطلب -> يفتح AlertDialog وبعدها يفضي السلة ويرجع للرئيسية
  void _checkout() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(/* تم تأكيد طلبك */),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // ValueListenableBuilder بيسمع لأي تغيير في CartStore.items ويحدث الشاشة فوراً
      body:
          ValueListenableBuilder >
          (
            valueListenable: CartStore.items,
            builder: (context, items, _) {
              if (items.isEmpty) return _empty(); // لو السلة فاضية
              return Column(
                children: [
                  _header(items.length), // العنوان + زرار تفريغ السلة
                  Expanded(
                    child: ListView(
                      children: [
                        // كل منتج جوه Dismissible عشان يتمسح بالسحب (Swipe) + QtyStepper للكمية
                        ...items.entries.map(_itemCard),
                        _coupon(), // خانة كود الخصم VIT10
                        _paymentMethod(), // اختيار كاش أو محفظة بـ AnimatedContainer
                        _summary(), // ملخص السعر والخصم والتوصيل والإجمالي
                      ],
                    ),
                  ),
                  _checkoutBar(), // زرار تأكيد الطلب تحت
                ],
              );
            },
          ),
    );
  }
}
