class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});
  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>(); // للتحقق من صحة الفورم (Validation)
  final _idCtrl = TextEditingController();   // قراءة الإيميل
  final _passCtrl = TextEditingController(); // قراءة كلمة المرور
  bool _hidePass = true;  // إظهار أو إخفاء الباسورد
  bool _loading = false;  // عرض علامة التحميل وقت الاتصال بـ Firebase

  // دالة تسجيل الدخول
  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return; // لو البيانات غلط يقف
    setState(() => _loading = true);
    try {
      // استدعاء Firebase Auth عن طريق كلاس AuthService
      await AuthService.signIn(email: _idCtrl.text, password: _passCtrl.text);

      // الدخول للهوم ومسح الشاشات السابقة من الـ Stack
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(builder: (_) => const HomePage()),
        (_) => false,
      );
    } on AuthException catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message)));
    } finally {
      setState(() => _loading = false);
    }
  }

  // استرجاع كلمة المرور عبر Firebase
  Future<void> _forgotPassword() async {
    await AuthService.sendPasswordReset(_idCtrl.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: _formKey,
        child: Column(
          children: [
            // حقل الإيميل مع Validation بـ RegExp
            TextFormField(controller: _idCtrl, validator: (v) => ...),

            // حقل الباسورد مع زرار العين (يغير _hidePass بـ setState)
            TextFormField(controller: _passCtrl, obscureText: _hidePass),

            // زرار نسيت كلمة المرور
            TextButton(onPressed: _forgotPassword, child: const Text('نسيت كلمة المرور؟')),

            // زرار تسجيل الدخول (بيعرض CircularProgressIndicator لو _loading == true)
            GestureDetector(onTap: _loading ? null : _login, child: ...),

            // زرار الدخول كزائر -> يفتح HomePage مباشرة
            TextButton(onPressed: _guest, child: const Text('الدخول كزائر')),
          ],
        ),
      ),
    );
  }
}