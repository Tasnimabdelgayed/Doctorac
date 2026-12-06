class HomeCarePage extends StatelessWidget {
  const HomeCarePage({super.key});

  @override
  Widget build(BuildContext context) {
    // حساب عرض الصورة بشكل Responsive حسب عرض شاشة الموبايل (بين 110 و 160 بكسل)
    final screenW = MediaQuery.of(context).size.width;
    final imgW = math.min(160.0, math.max(110.0, (screenW - 64) * 0.42));

    return Scaffold(
      body: ListView(
        children: [
          const _Header(), // سهم الرجوع + العنوان
          _DoctorCard(
            imgW: imgW,
          ), // كارت زيارة طبيب -> يفتح DoctorHomeCareScreen
          _NursingCard(imgW: imgW), // كارت رعاية منزلية -> يفتح HomeCareScreen
          const _Footer(),
        ],
      ),
      bottomNavigationBar: const _BottomNav(),
    );
  }
}
