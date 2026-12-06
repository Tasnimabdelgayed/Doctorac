class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});
  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final _formKey = GlobalKey<FormState>(); // للتحقق من صحة الفورم
  // 5 Controllers لقراءة البيانات من الحقول
  final _nameCtrl = TextEditingController();
  final _emailCtrl = TextEditingController();
  final _phoneCtrl = TextEditingController();
  final _passCtrl = TextEditingController();
  final _confirmCtrl = TextEditingController();

  bool _hidePass = true; // إخفاء/إظهار الباسورد
  bool _hideConfirm = true; // إخفاء/إظهار تأكيد الباسورد
  bool _loading = false; // علامة التحميل وقت الاتصال بـ Firebase

  // تنظيف الـ Controllers لما الشاشة تتقفل لمنع Memory Leak
  @override
  void dispose() {
    _nameCtrl.dispose();
    _emailCtrl.dispose();
    _phoneCtrl.dispose();
    _passCtrl.dispose();
    _confirmCtrl.dispose();
    super.dispose();
  }

  // دالة إنشاء الحساب
  Future<void> _createAccount() async {
    if (_loading || !_formKey.currentState!.validate())
      return; // لو فيه حقل غلط يقف
    setState(() => _loading = true);
    try {
      // إرسال البيانات لـ Firebase عبر AuthService
      await AuthService.signUp(
        name: _nameCtrl.text,
        email: _emailCtrl.text,
        phone: _phoneCtrl.text,
        password: _passCtrl.text,
      );
      // رسالة نجاح والانتقال للهوم ومسح الشاشات السابقة
      ScaffoldMessenger.of(context)
          .showSnackBar(const SnackBar(content: Text('تم إنشاء الحساب بنجاح')));
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const HomePage()),
        (_) => false,
      );
    } on AuthException catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      setState(() => _loading = false);
    }
  }

  // دالة مساعدة (Helper) لبناء أي حقل نصي بدل ما نكرر كود TextFormField 5 مرات
  Widget _field(
    TextEditingController ctrl,
    String hint,
    IconData icon,
    String? Function(String?) validator, {
    bool obscure = false,
  }) {
    return TextFormField(
      controller: ctrl,
      obscureText: obscure,
      decoration: InputDecoration(hintText: hint, prefixIcon: Icon(icon)),
      validator: validator,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            // زرار الرجوع
            IconButton(
              onPressed: () => Navigator.maybePop(context),
              icon: const Icon(Icons.chevron_left),
            ),

            // الحقول الخمسة مع شروط التحقق (Validation)
            _field(
              _nameCtrl,
              'الاسم الكامل',
              Icons.person_outline,
              (v) => v!.length < 3 ? 'اكتب اسمك' : null,
            ),
            _field(
              _emailCtrl,
              'البريد الإلكتروني',
              Icons.mail_outline,
              (v) => /* تحقق بـ RegExp */ null,
            ),
            _field(
              _phoneCtrl,
              'رقم الهاتف',
              Icons.phone_outlined,
              (v) => v!.length < 10 ? 'رقم غير صحيح' : null,
            ),
            _field(
              _passCtrl,
              'كلمة المرور',
              Icons.lock_outline,
              (v) => v!.length < 6 ? '6 أحرف على الأقل' : null,
              obscure: _hidePass,
            ),
            _field(
              _confirmCtrl,
              'تأكيد كلمة المرور',
              Icons.lock_outline,
              (v) => v != _passCtrl.text ? 'غير متطابقتين' : null,
              obscure: _hideConfirm,
            ),

            // زرار إنشاء الحساب (بيظهر CircularProgressIndicator لو _loading == true)
            GestureDetector(
              onTap: _loading ? null : _createAccount,
              child: const Text('إنشاء الحساب'),
            ),
          ],
        ),
      ),
    );
  }
}
