import 'dart:async';
import 'package:material_ui/material_ui.dart';
import 'login_page.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  bool _showDarkImage = false;
  Timer? _imageTimer;

  @override
  void initState() {
    super.initState();

    // Đổi ảnh sau mỗi 10 giờ.
    _imageTimer = Timer.periodic(
      const Duration(hours: 10),
      (timer) {
        if (!mounted) return;

        setState(() {
          _showDarkImage = !_showDarkImage;
        });
      },
    );
  }

  @override
  void dispose() {
    // Dừng bộ đếm khi rời trang để tránh timer chạy nền không cần thiết.
    _imageTimer?.cancel();
    super.dispose();
  }

  void _openLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final imagePath = _showDarkImage
        ? 'assets/images/house_dark.png'
        : 'assets/images/house_light.png';

    return Scaffold(
      body: Stack(
        fit: StackFit.expand,
        children: [
          // Nền xanh của màn hình chào mừng.
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0xFF0878F9),
                  Color(0xFF0646B8),
                  Color(0xFF052B73),
                ],
              ),
            ),
          ),

          // Hai ảnh căn nhà chuyển đổi mượt mà.
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            height: MediaQuery.of(context).size.height * 0.58,
            child: AnimatedSwitcher(
              duration: const Duration(seconds: 2),
              switchInCurve: Curves.easeInOut,
              switchOutCurve: Curves.easeInOut,
              child: Image.asset(
                imagePath,
                key: ValueKey(imagePath),
                fit: BoxFit.cover,
                alignment: Alignment.bottomCenter,
              ),
            ),
          ),

          // Lớp phủ giúp chữ và nút dễ nhìn trên ảnh.
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                stops: [0.0, 0.42, 0.68, 1.0],
                colors: [
                  Color(0x00000000),
                  Color(0x00000000),
                  Color(0x66052B73),
                  Color(0xCC052B73),
                ],
              ),
            ),
          ),

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Column(
                children: [
                  const Spacer(flex: 2),

                  const Icon(
                    Icons.home_rounded,
                    size: 90,
                    color: Colors.white,
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'IoT Smart Home',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 12),

                  const Text(
                    'Cuộc sống thông minh hơn\nbắt đầu từ đây',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 17,
                      height: 1.5,
                      color: Colors.white,
                    ),
                  ),

                  const Spacer(flex: 3),

                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: OutlinedButton(
                      onPressed: _openLogin,
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: const BorderSide(
                          color: Colors.white,
                          width: 1.5,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'Bắt đầu',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 14),

                  SizedBox(
                    width: double.infinity,
                    height: 54,
                    child: ElevatedButton(
                      onPressed: _openLogin,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFFDCE7FF),
                        foregroundColor: const Color(0xFF073B91),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'Đăng nhập',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 24),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}