class OnboardingScreen extends StatelessWidget {
  const OnboardingScreen({super.key});

  // التنقل لصفحة تسجيل الدخول مع استبدال الصفحة الحالية
  void _openLogin(BuildContext context) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  // التنقل لصفحة إنشاء حساب جديد
  void _openSignUp(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const SignUpScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. خلفية متدرجة + موجة مرسومة تحت بـ CustomPaint (_WavePainter)
          const Positioned(
            bottom: 0,
            left: 0,
            right: 0,
            child: CustomPaint(painter: _WavePainter()),
          ),

          // 2. المحتوى الأساسي (Responsive باستخدام LayoutBuilder و Expanded)
          SafeArea(
            child: Column(
              children: [
                Image.asset('assets/logo/logo_text1.png'), // اللوجو
                const Text('رعايتك الصحية .. أسهل'),

                // الصورة الدائرية + العنوان + الوصف (جوه Expanded عشان تاخد المساحة المتبقية)
                Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      ClipOval(
                        child: Image.asset('assets/logo/Onboarding_image.jpg'),
                      ),
                      const Text('اصحى على صحتك دايماً'),
                      const Text(
                        'احجز مع أفضل الأطباء والمراكز الطبية بكل سهولة وأمان',
                      ),
                    ],
                  ),
                ),

                // زرار "ابدأ الآن" -> يفتح LoginScreen
                GestureDetector(
                  onTap: () => _openLogin(context),
                  child: const Text('ابدأ الآن'),
                ),

                // زرار "إنشاء حساب جديد" -> يفتح SignUpScreen
                TextButton(
                  onPressed: () => _openSignUp(context),
                  child: const Text('إنشاء حساب جديد'),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
