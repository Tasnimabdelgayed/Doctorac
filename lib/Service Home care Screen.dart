// موديل بسيط بيمثل كل اختيار في القوائم (الاسم + أيقونة اختيارية)
class Option {
  final String label;
  final IconData? icon;
  const Option(this.label, [this.icon]);
}

// قوائم البيانات الثابتة (9 خدمات، 5 مناطق، 3 مقدمي خدمة)
const services = <Option>[Option('خدمات إسعاف طوارئ', Icons.emergency_outlined), /* ... */];
const areas = <Option>[Option('القاهرة'), Option('الجيزة'), /* ... */];
const providers = <Option>[Option('أي مقدم خدمة متاح'), /* ... */];

class HomeCareScreen extends StatefulWidget {
  const HomeCareScreen({super.key});
  @override
  State<HomeCareScreen> createState() => _HomeCareScreenState();
}

class _HomeCareScreenState extends State<HomeCareScreen> {
  final _name = TextEditingController();  // قراءة الاسم
  final _phone = TextEditingController(); // قراءة الموبايل
  int? _service, _area, _provider;        // رقم الاختيار (index) لكل قائمة
  bool _submitted = false;                // عشان نلون الخانات الفاضية بالأحمر بعد الضغط على تأكيد
  String? _open; // بيحدد أنهي قائمة مفتوحة دلوقتي: 'svc' أو 'area' أو 'prov' أو null (مقفولة)

  @override
  void dispose() {
    _name.dispose();
    _phone.dispose();
    super.dispose();
  }

  // التحقق من البيانات عند الضغط على "تأكيد الحجز"
  void _submit() {
    setState(() => _submitted = true);
    final ok = _name.text.trim().isNotEmpty &&
        _phone.text.trim().isNotEmpty &&
        _service != null && _area != null && _provider != null;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(ok ? 'تم إرسال طلبك بنجاح' : 'أكمل البيانات المطلوبة')),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Stack(
          children: [
            // 1. محتوى الشاشة الرئيسي (قابل للـ Scroll)
            SingleChildScrollView(
              child: Column(
                children: [
                  const _TopBar(), // سهم الرجوع + العنوان
                  const _Banner(), // بانر الصورة والترحيب
                  _FormCard(
                    children: [
                      // استخدمنا Widget موحد اسمه FieldShell للـ 5 خانات لمنع التكرار
                      FieldShell(label: 'الاسم الكامل', error: _submitted && _name.text.isEmpty, child: TextField(controller: _name)),
                      FieldShell(label: 'رقم الموبايل', error: _submitted && _phone.text.isEmpty, child: TextField(controller: _phone)),
                      FieldShell(label: 'الخدمة المطلوبة', onTap: () => setState(() => _open = 'svc'), child: Text(...)),
                      FieldShell(label: 'المنطقة', onTap: () => setState(() => _open = 'area'), child: Text(...)),
                      FieldShell(label: 'مقدم الخدمة', onTap: () => setState(() => _open = 'prov'), child: Text(...)),
                      _ConfirmButton(onPressed: _submit),
                    ],
                  ),
                ],
              ),
            ),

            // 2. القائمة السفلية (بتظهر فوق الشاشة لو _open != null)
            if (_open != null) ...[
              // خلفية شفافة غامقة لو ضغط عليها تقفل القائمة
              Positioned.fill(child: GestureDetector(onTap: () => setState(() => _open = null), child: ColoredBox(...))),
              // القائمة نفسها (PickerSheet) بتعرض options وتحدث المتغير المختار بـ setState
              Positioned(left: 0, right: 0, bottom: 0, top: 188, child: PickerSheet(...)),
            ],
          ],
        ),
      ),
    );
  }
}