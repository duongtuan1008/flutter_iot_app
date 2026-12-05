
import 'dart:async';
import 'package:material_ui/material_ui.dart';

import 'login_page.dart';
import 'home_page.dart';

class WelcomePage extends StatefulWidget {
  const WelcomePage({super.key});

  @override
  State<WelcomePage> createState() => _WelcomePageState();
}

class _WelcomePageState extends State<WelcomePage> {
  // Biến xác định ảnh căn nhà đang hiển thị.
  // false: ảnh sáng.
  // true: ảnh tối.
  bool _showDarkImage = false;

  // Timer dùng để tự động đổi ảnh.
  Timer? _imageTimer;

  @override
  void initState() {
    super.initState();

    // Sau mỗi 10 giờ, tự động đổi ảnh căn nhà.
    _imageTimer = Timer.periodic(
      const Duration(hours: 10),
      (timer) {
        // Nếu trang đã bị đóng thì không cập nhật nữa.
        if (!mounted) return;

        setState(() {
          // Đảo trạng thái ảnh sáng và ảnh tối.
          _showDarkImage = !_showDarkImage;
        });
      },
    );
  }

  @override
  void dispose() {
    // Hủy Timer khi rời khỏi trang.
    _imageTimer?.cancel();

    super.dispose();
  }

  // Chuyển sang trang đăng nhập.
  void _openLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => const LoginPage(),
      ),
    );
  }

  // Chuyển sang trang chủ.
  void _openHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (context) => const HomePage(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    // Chọn ảnh căn nhà theo trạng thái hiện tại.
    final imagePath = _showDarkImage
        ? 'assets/images/house_dark.png'
        : 'assets/images/house_light.png';

    return Scaffold(
      // Màu nền dự phòng nếu ảnh không tải được.
      backgroundColor: const Color(0xFF0646B8),

      body: Stack(
        fit: StackFit.expand,

        children: [
          // ================= NỀN GRADIENT =================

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

          // ================= ẢNH CĂN NHÀ =================

          Positioned(
            left: 0,
            right: 0,
            bottom: 0,

            // Ảnh chiếm 58% chiều cao màn hình.
            height: MediaQuery.of(context).size.height * 0.58,

            child: AnimatedSwitcher(
              // Thời gian chuyển đổi giữa hai ảnh.
              duration: const Duration(seconds: 2),

              // Hiệu ứng xuất hiện.
              switchInCurve: Curves.easeInOut,

              // Hiệu ứng biến mất.
              switchOutCurve: Curves.easeInOut,

              child: Image.asset(
                imagePath,

                // Giúp AnimatedSwitcher nhận biết ảnh mới.
                key: ValueKey(imagePath),

                // Ảnh phủ kín khu vực hiển thị.
                fit: BoxFit.cover,

                // Căn ảnh về phía dưới.
                alignment: Alignment.bottomCenter,

                // Nếu ảnh bị lỗi, hiển thị nền gradient
                // thay vì để khu vực ảnh bị đen.
                errorBuilder: (context, error, stackTrace) {
                  return const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0xFF0878F9),
                          Color(0xFF052B73),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ),

          // ================= LỚP PHỦ ẢNH =================

          const IgnorePointer(
            // Không chặn thao tác nhấn nút bên dưới.
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,

                  // Vị trí chuyển màu.
                  stops: [
                    0.0,
                    0.42,
                    0.68,
                    1.0,
                  ],

                  colors: [
                    Color(0x00000000),
                    Color(0x00000000),

                    // Giảm độ tối của lớp phủ.
                    Color(0x44052B73),

                    // Màu dưới cùng có độ trong suốt thấp hơn.
                    Color(0x99052B73),
                  ],
                ),
              ),
            ),
          ),

          // ================= NỘI DUNG CHÍNH =================

          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 24,
              ),

              child: Column(
                children: [
                  // Tạo khoảng trống phía trên.
                  const Spacer(flex: 2),

                  // Icon ngôi nhà.
                  const Icon(
                    Icons.home_rounded,
                    size: 90,
                    color: Colors.white,
                  ),

                  const SizedBox(height: 12),

                  // Tên ứng dụng.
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

                  // Nội dung giới thiệu.
                  const Text(
                    'Cuộc sống thông minh hơn\nbắt đầu từ đây',
                    textAlign: TextAlign.center,

                    style: TextStyle(
                      fontSize: 17,
                      height: 1.5,
                      color: Colors.white,
                    ),
                  ),

                  // Tạo khoảng trống giữa nội dung và nút.
                  const Spacer(flex: 3),

                  // ================= NÚT BẮT ĐẦU =================

                  SizedBox(
                    width: double.infinity,
                    height: 54,

                    child: ElevatedButton(
                      // Nhấn nút để chuyển sang HomePage.
                      onPressed: _openHome,

                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white,

                        foregroundColor: const Color(0xFF073B91),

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

                  // ================= NÚT ĐĂNG NHẬP =================

                  SizedBox(
                    width: double.infinity,
                    height: 54,

                    child: ElevatedButton(
                      // Nhấn nút để chuyển sang LoginPage.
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

                  // Khoảng cách dưới cùng.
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
