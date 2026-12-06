class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final user = AuthService.currentUser;
    // لو المستخدم داخل كزائر (مش مسجل دخول) نعرضله شاشة تطلب تسجيل الدخول
    if (user == null) return _signedOut(context);

    // StreamBuilder بيقرأ بيانات المستخدم لحظياً من Firestore
    // يعني أول ما يعدل اسمه أو رقمه، الشاشة تتحدث لوحدها فوراً
    return StreamBuilder <
        DocumentSnapshot >>
            (
              stream: AuthService.userStream(user.uid),
              builder: (context, snap) {
                final data = snap.data?.data() ?? {};
                final name = data['name'] ?? user.displayName ?? 'مستخدم';
                final email = user.email ?? '';
                final phone = data['phone'] ?? '';

                return ListView(
                  children: [
                    _headerCard(
                      name,
                      email,
                    ), // دايرة فيها أول حرف من الاسم + الإيميل
                    _infoCard(
                      context,
                      name,
                      email,
                      phone,
                    ), // البيانات + زرار "تعديل البيانات" (_EditSheet)
                    _actionsCard(
                      context,
                      email,
                    ), // تغيير كلمة المرور + تسجيل الخروج
                  ],
                );
              },
            );
  }

  // تسجيل الخروج: يظهر AlertDialog للتأكيد -> ينادي AuthService.signOut -> يرجع لـ LoginScreen
  Future<void> _logout(BuildContext context) async {
    /* ... */
  }
}

// شيت تعديل البيانات (BottomSheet فيه Form و Validation ويحفظ في Firestore عبر AuthService.updateProfile)
class _EditSheet extends StatefulWidget {
  /* ... */
}
