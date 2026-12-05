// Import thư viện Dart hỗ trợ Timer và xử lý bất đồng bộ.
import 'dart:async';
// Import các widget và công cụ giao diện Material của Flutter.
import 'package:material_ui/material_ui.dart';


// Điểm bắt đầu khi ứng dụng Flutter được chạy.

// Widget gốc: cấu hình ứng dụng, không tự quản lý trạng thái thay đổi.
class IoTApp extends StatelessWidget {
  // Constructor; key giúp Flutter nhận diện widget.
  const IoTApp({super.key});

  @override
  // Hàm dựng giao diện; context cho biết vị trí widget trong cây giao diện.
  Widget build(BuildContext context) {
    // MaterialApp quản lý chủ đề và màn hình chính của ứng dụng.
    return MaterialApp(
      // Ẩn nhãn DEBUG ở góc màn hình.
      debugShowCheckedModeBanner: false,
      // Tên ứng dụng.
      title: 'IoT Smart Home',
      // Cấu hình giao diện mặc định.
      theme: ThemeData(
        // Dùng hệ thống thiết kế Material 3.
        useMaterial3: true,
        // Chọn font chữ mặc định.
        fontFamily: 'Roboto',
        // Tạo bảng màu dựa trên màu chủ đạo bên dưới.
        colorScheme: ColorScheme.fromSeed(
          // Màu xanh chủ đạo theo định dạng ARGB.
          seedColor: const Color(0xFF0866F5),
        ),
      ),
      // Màn hình đầu tiên hiển thị là trang đăng nhập.
      home: const LoginPage(),
    );
  }
}

// Widget màn hình đăng nhập; Stateful vì có dữ liệu thay đổi.
class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  // Tạo đối tượng quản lý trạng thái của LoginPage.
  State<LoginPage> createState() => _LoginPageState();
}


// Widget minh họa ngôi nhà với ánh sáng chuyển động.
class AnimatedHomeIllustration extends StatefulWidget {
  const AnimatedHomeIllustration({super.key});

  @override
  State<AnimatedHomeIllustration> createState() =>
      _AnimatedHomeIllustrationState();
}

// State riêng để điều khiển animation của hình minh họa.
class _AnimatedHomeIllustrationState
    extends State<AnimatedHomeIllustration>
    // Cung cấp Ticker để đồng bộ animation với nhịp màn hình.
    with SingleTickerProviderStateMixin {
  // Bộ điều khiển animation; khởi tạo sau nhưng chỉ gán một lần.
  late final AnimationController _controller;

  @override
  // Chạy một lần khi State được tạo.
  void initState() {
    super.initState();

    // Tạo bộ điều khiển animation.
    _controller = AnimationController(
      // Dùng State này làm nguồn Ticker.
      vsync: this,
      // Một lượt animation kéo dài 2500 mili giây (2,5 giây).
      duration: const Duration(milliseconds: 2500),
    // Lặp vô hạn và đảo chiều ở mỗi đầu mút.
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    // Giải phóng tài nguyên animation khi widget bị hủy.
    _controller.dispose();
    super.dispose();
  }

  @override
  // Hàm dựng giao diện; context cho biết vị trí widget trong cây giao diện.
  Widget build(BuildContext context) {
    // Dựng lại phần giao diện mỗi khi animation thay đổi.
    return AnimatedBuilder(
      // Theo dõi giá trị của controller.
      animation: _controller,
      builder: (context, child) {
        // Giá trị tiến trình animation, thường từ 0.0 đến 1.0.
        final light = _controller.value;

        // Giới hạn kích thước vùng minh họa.
        return SizedBox(
          width: 180,
          height: 150,
          // Xếp các lớp ánh sáng và hình ngôi nhà chồng lên nhau.
          child: Stack(
            alignment: Alignment.center,
            children: [
              // Vùng ánh sáng lan tỏa xung quanh ngôi nhà
              // Khối nền đầu trang/khối bố cục.
              Container(
                // Chiều rộng vùng sáng thay đổi theo animation.
                width: 120 + light * 45,
                // Chiều cao vùng sáng thay đổi theo animation.
                height: 120 + light * 25,
                decoration: BoxDecoration(
                  // Tạo vùng sáng hình tròn.
                  shape: BoxShape.circle,
                  // Danh sách hiệu ứng bóng/ánh sáng.
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFFFFD76A)
                          // Thay đổi độ trong suốt theo tiến trình animation.
                          .withValues(alpha: 0.15 + light * 0.35),
                      // Điều chỉnh độ mờ của ánh sáng.
                      blurRadius: 25 + light * 30,
                      // Điều chỉnh độ lan rộng của ánh sáng.
                      spreadRadius: 5 + light * 8,
                    ),
                  ],
                ),
              ),

              // Ánh sáng hắt ra từ cửa sổ
              Positioned(
                // Đặt lớp sáng cửa sổ cách mép trên 65 pixel.
                top: 65,
                child: Opacity(
                  // Độ trong suốt tăng dần theo animation.
                  opacity: 0.3 + light * 0.7,
                  child: Container(
                    width: 85,
                    height: 55,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE58A)
                          .withValues(alpha: 0.25 + light * 0.3),
                      // Bo tròn các góc vùng sáng.
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFFD76A)
                              .withValues(alpha: 0.3 + light * 0.5),
                          blurRadius: 25 + light * 20,
                          spreadRadius: 3 + light * 5,
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              // Ngôi nhà
              ClipRRect(
                borderRadius: BorderRadius.circular(30),
                child: SizedBox(
                  height: 300,
                  width: double.infinity,
                  child: const AnimatedHouseImage(),
                ),
              ),

              // Cửa sổ phát sáng
              Positioned(
                // Đặt vùng cửa sổ nhỏ cách mép trên 83 pixel.
                top: 83,
                child: Opacity(
                  opacity: 0.25 + light * 0.75,
                  child: Container(
                    width: 15,
                    height: 15,
                    decoration: BoxDecoration(
                      color: const Color(0xFFFFE58A),
                      // Bo nhẹ góc cửa sổ.
                      borderRadius: BorderRadius.circular(3),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFFFFD76A)
                              .withValues(alpha: light),
                          blurRadius: 12 + light * 12,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}


// Nơi lưu trạng thái và xử lý thao tác của màn hình đăng nhập.
class _LoginPageState extends State<LoginPage> {
  // Key để gọi validate() trên Form.
  final _formKey = GlobalKey<FormState>();

  // Đọc/quản lý nội dung ô tên đăng nhập.
  final _usernameController = TextEditingController();
  // Đọc/quản lý nội dung ô mật khẩu.
  final _passwordController = TextEditingController();

  // true nghĩa là che mật khẩu lúc đầu.
  bool _obscurePassword = true;
  // Trạng thái checkbox ghi nhớ đăng nhập, ban đầu được chọn.
  bool _rememberMe = true;

  @override
  void dispose() {
    // Giải phóng controller tên đăng nhập.
    _usernameController.dispose();
    // Giải phóng controller mật khẩu.
    _passwordController.dispose();
    super.dispose();
  }

  // Xử lý khi người dùng bấm nút đăng nhập.
  void _login() {
    // Chỉ tiếp tục nếu các validator trong Form đều hợp lệ.
    if (_formKey.currentState!.validate()) {
      // Lấy tên đăng nhập và bỏ khoảng trắng đầu/cuối.
      final username = _usernameController.text.trim();

      // Hiển thị thông báo ngắn trên màn hình.
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          // Nội dung thông báo; hiện tại chưa xác thực với máy chủ.
          content: Text('Đăng nhập thành công: $username'),
        ),
      );

      // TODO: Thay phần giả lập bằng gọi API và xử lý kết quả thật.
      // TODO: Kết nối API đăng nhập tại đây.
    }
  }

  @override
  // Hàm dựng giao diện; context cho biết vị trí widget trong cây giao diện.
  Widget build(BuildContext context) {
    // Khung cấu trúc chính của màn hình.
    return Scaffold(
      // Màu nền tổng thể.
      backgroundColor: const Color(0xFFF4F7FF),
      // Tránh vùng giao diện bị che bởi tai thỏ/thanh hệ thống.
      body: SafeArea(
        // Cho phép cuộn nếu nội dung cao hơn màn hình.
        child: SingleChildScrollView(
          // Xếp các phần giao diện theo chiều dọc.
          child: Column(
            children: [
              // Phần logo và giới thiệu
              // Khối nền đầu trang/khối bố cục.
              Container(
                // Chiếm toàn bộ chiều rộng khả dụng.
                width: double.infinity,
                // Padding theo thứ tự trái, trên, phải, dưới.
                padding: const EdgeInsets.fromLTRB(
                  24, 35, 24, 35,
                ),
                // Trang trí nền, màu chuyển sắc và bo góc.
                decoration: const BoxDecoration(
                  // Tạo nền chuyển màu.
                  gradient: LinearGradient(
                    colors: [
                      Color(0xFF0866F5),
                      Color(0xFF55A0FF),
                    ],
                    // Điểm bắt đầu chuyển sắc ở góc trên trái.
                    begin: Alignment.topLeft,
                    // Điểm kết thúc chuyển sắc ở góc dưới phải.
                    end: Alignment.bottomRight,
                  ),
                  // Chỉ bo các góc được chỉ định.
                  borderRadius: BorderRadius.only(
                    bottomLeft: Radius.circular(45),
                    bottomRight: Radius.circular(45),
                  ),
                ),
                child: Column(
                  children: [
                    ClipRRect(
                        borderRadius: BorderRadius.circular(30),
                        child: SizedBox(
                          height: 300,
                          width: double.infinity,
                          child: const AnimatedHouseImage(),
                        ),
                      ),
                    const SizedBox(height: 12),
                    const Text(
                      'IoT Smart Home',
                      style: TextStyle(
                        fontSize: 30,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'Cuộc sống thông minh hơn\n'
                      'bắt đầu từ đây',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 20),
                    Icon(
                      Icons.lightbulb_outline_rounded,
                      size: 45,
                      color: Colors.white.withValues(alpha: 0.8),
                    ),
                  ],
                ),
              ),

              // Form đăng nhập
              // Tạo khoảng trống quanh khu vực form.
              Padding(
                // Khoảng cách 24 pixel ở cả bốn phía.
                padding: const EdgeInsets.all(24),
                // Nhóm các trường nhập và kiểm tra dữ liệu.
                child: Form(
                  key: _formKey,
                  child: Column(
                    // Kéo các phần tử con rộng hết vùng khả dụng.
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(height: 10),

                      const Text(
                        'Đăng nhập',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF10234F),
                        ),
                      ),

                      const SizedBox(height: 8),

                      const Text(
                        'Vui lòng đăng nhập để tiếp tục',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.blueGrey,
                        ),
                      ),

                      const SizedBox(height: 30),

                      // Tên đăng nhập
                      // Ô nhập liệu có hỗ trợ validator.
                      TextFormField(
                        // Liên kết ô nhập với controller tên đăng nhập.
                        controller: _usernameController,
                        // Hiển thị bàn phím phù hợp với email.
                        keyboardType: TextInputType.emailAddress,
                        // Cấu hình gợi ý, icon, nền và viền ô nhập.
                        decoration: InputDecoration(
                          hintText: 'Tên đăng nhập hoặc Email',
                          prefixIcon: const Icon(
                            Icons.person_outline,
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide: const BorderSide(
                              color: Color(0xFFD7E3FF),
                            ),
                          ),
                        ),
                        // Hàm kiểm tra giá trị; trả chuỗi lỗi hoặc null.
                        validator: (value) {
                          if (value == null ||
                              value.trim().isEmpty) {
                            return 'Vui lòng nhập tên đăng nhập';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 18),

                      // Mật khẩu
                      // Ô nhập liệu có hỗ trợ validator.
                      TextFormField(
                        // Liên kết ô mật khẩu với controller.
                        controller: _passwordController,
                        // Che/hiện mật khẩu theo trạng thái Boolean.
                        obscureText: _obscurePassword,
                        // Cấu hình gợi ý, icon, nền và viền ô nhập.
                        decoration: InputDecoration(
                          hintText: 'Mật khẩu',
                          prefixIcon: const Icon(
                            Icons.lock_outline,
                          ),
                          // Nút ở bên phải ô mật khẩu để hiện/ẩn.
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                            ),
                            // Chạy khi người dùng bấm nút.
                            onPressed: () {
                              // Báo Flutter dựng lại giao diện sau khi đổi trạng thái.
                              setState(() {
                                _obscurePassword =
                                    // Đảo trạng thái: true thành false hoặc ngược lại.
                                    !_obscurePassword;
                              });
                            },
                          ),
                          filled: true,
                          fillColor: Colors.white,
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(18),
                            borderSide: const BorderSide(
                              color: Color(0xFFD7E3FF),
                            ),
                          ),
                        ),
                        // Hàm kiểm tra giá trị; trả chuỗi lỗi hoặc null.
                        validator: (value) {
                          if (value == null ||
                              value.isEmpty) {
                            return 'Vui lòng nhập mật khẩu';
                          }
                          // Kiểm tra mật khẩu có ít nhất 6 ký tự.
                          if (value.length < 6) {
                            return 'Mật khẩu phải có ít nhất 6 ký tự';
                          }
                          return null;
                        },
                      ),

                      const SizedBox(height: 12),

                      // Ghi nhớ và quên mật khẩu
                      // Hàng ngang chứa các nút mạng xã hội/đăng ký.
                      Row(
                        children: [
                          // Ô chọn ghi nhớ đăng nhập.
                          Checkbox(
                            // Giá trị đang chọn của checkbox.
                            value: _rememberMe,
                            // Nhận trạng thái mới khi checkbox đổi.
                            onChanged: (value) {
                              // Báo Flutter dựng lại giao diện sau khi đổi trạng thái.
                              setState(() {
                                // Nếu value null thì xem như bỏ chọn.
                                _rememberMe = value ?? false;
                              });
                            },
                          ),
                          const Expanded(
                            child: Text(
                              'Ghi nhớ đăng nhập',
                              style: TextStyle(fontSize: 13),
                            ),
                          ),
                          // Nút chữ, dùng ở đây cho quên mật khẩu/đăng ký.
                          TextButton(
                            // Chạy khi người dùng bấm nút.
                            onPressed: () {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Chức năng quên mật khẩu '
                                    'sẽ được phát triển sau.',
                                  ),
                                ),
                              );
                            },
                            child: const Text(
                              'Quên mật khẩu?',
                              style: TextStyle(fontSize: 13),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 18),

                      // Nút đăng nhập
                      // Dùng để đặt kích thước hoặc tạo khoảng cách.
                      SizedBox(
                        height: 55,
                        // Nút đăng nhập có nền nổi.
                        child: ElevatedButton(
                          // Bấm nút sẽ gọi hàm _login.
                          onPressed: _login,
                          // Cấu hình màu và hình dạng nút.
                          style: ElevatedButton.styleFrom(
                            backgroundColor:
                                const Color(0xFF0866F5),
                            foregroundColor: Colors.white,
                            shape: RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(18),
                            ),
                          ),
                          // Chữ hiển thị trên nút.
                          child: const Text(
                            'Đăng nhập',
                            style: TextStyle(
                              fontSize: 17,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 28),

                      // Xếp các phần tử theo hàng ngang.
                      const Row(
                        children: [
                          // Đường kẻ chiếm phần không gian còn lại.
                          Expanded(child: Divider()),
                          Padding(
                            padding: EdgeInsets.symmetric(
                              horizontal: 12,
                            ),
                            child: Text(
                              'Hoặc đăng nhập bằng',
                              style: TextStyle(
                                color: Colors.blueGrey,
                              ),
                            ),
                          ),
                          // Đường kẻ chiếm phần không gian còn lại.
                          Expanded(child: Divider()),
                        ],
                      ),

                      const SizedBox(height: 20),

                      // Đăng nhập mạng xã hội
                      // Hàng ngang chứa các nút mạng xã hội/đăng ký.
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          _socialButton(
                            Icons.g_mobiledata,
                            'Google',
                          ),
                          const SizedBox(width: 20),
                          _socialButton(
                            Icons.facebook,
                            'Facebook',
                          ),
                          const SizedBox(width: 20),
                          _socialButton(
                            Icons.apple,
                            'Apple',
                          ),
                        ],
                      ),

                      const SizedBox(height: 28),

                      // Đăng ký
                      // Hàng ngang chứa các nút mạng xã hội/đăng ký.
                      Row(
                        mainAxisAlignment:
                            MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Chưa có tài khoản? ',
                            style: TextStyle(fontSize: 14),
                          ),
                          // Nút chữ, dùng ở đây cho quên mật khẩu/đăng ký.
                          TextButton(
                            // Chạy khi người dùng bấm nút.
                            onPressed: () {
                              ScaffoldMessenger.of(context)
                                  .showSnackBar(
                                const SnackBar(
                                  content: Text(
                                    'Màn hình đăng ký '
                                    'sẽ được xây dựng tiếp.',
                                  ),
                                ),
                              );
                            },
                            child: const Text(
                              'Đăng ký ngay',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Hàm dùng lại để tạo nút mạng xã hội; nhận icon và nhãn.
  Widget _socialButton(IconData icon, String label) {
    // Tạo vùng có thể chạm và hiệu ứng tương tác.
    return InkWell(
      // Hàm chạy khi người dùng chạm vào nút.
      onTap: () {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            // Nội suy label vào nội dung thông báo.
            content: Text('Đăng nhập bằng $label'),
          ),
        );
      },
      // Bo tròn vùng chạm.
      borderRadius: BorderRadius.circular(50),
      // Hình nền/kích thước của nút.
      child: Container(
        width: 55,
        height: 55,
        decoration: BoxDecoration(
          color: Colors.white,
          shape: BoxShape.circle,
          border: Border.all(
            color: const Color(0xFFD7E3FF),
          ),
        ),
        // Hiển thị icon được truyền vào hàm.
        child: Icon(
          icon,
          size: 30,
          color: const Color(0xFF0866F5),
        ),
      ),
    );
  }
}




// Widget hiển thị hai ảnh ngôi nhà và chuyển đổi giữa tối/sáng.
class AnimatedHouseImage extends StatefulWidget {
  const AnimatedHouseImage({super.key});

  @override
  State<AnimatedHouseImage> createState() =>
      _AnimatedHouseImageState();
}

class _AnimatedHouseImageState extends State<AnimatedHouseImage> {
  // Trạng thái đèn: false là ảnh tối, true là ảnh sáng.
  bool _isLightOn = false;

  // Timer bật đèn sau khoảng chờ.
  Timer? _lightTimer;
  // Timer tắt đèn sau 10 giờ.
  Timer? _darkTimer;

  @override
  // Chạy một lần khi State được tạo.
  void initState() {
    super.initState();

    // Lên lịch bật ảnh sáng sau 1 giây.
    // Sau 1 giây, bắt đầu bật đèn.
    // Tạo Timer một lần; callback chạy khi hết thời gian.
    _lightTimer = Timer(
      const Duration(seconds: 1),
      () {
        // Chỉ cập nhật nếu widget vẫn còn trên cây giao diện.
        if (mounted) {
          setState(() {
            // Chuyển trạng thái sang bật đèn.
            _isLightOn = true;
          });
        }
      },
    );

    // Lên lịch tắt đèn sau 10 giờ; Timer này không tự lặp.
    // Sau 10 giờ, chuyển về trạng thái tối một lần.
    _darkTimer = Timer(
      const Duration(hours: 10),
      () {
        // Chỉ cập nhật nếu widget vẫn còn trên cây giao diện.
        if (mounted) {
          setState(() {
            // Chuyển trạng thái sang tắt đèn.
            _isLightOn = false;
          });
        }
      },
    );
  }

  @override
  void dispose() {
    // Hủy Timer bật đèn nếu đang tồn tại.
    _lightTimer?.cancel();
    // Hủy Timer tắt đèn nếu đang tồn tại.
    _darkTimer?.cancel();
    super.dispose();
  }

  @override
  // Hàm dựng giao diện; context cho biết vị trí widget trong cây giao diện.
  Widget build(BuildContext context) {
    // Chồng ảnh tối và ảnh sáng lên cùng một vị trí.
    return Stack(
      // Kéo các lớp con phủ kín vùng Stack.
      fit: StackFit.expand,
      children: [
        // Ảnh ngôi nhà tắt đèn.
        // Tải và hiển thị ảnh từ thư mục assets.
        Image.asset(
          'assets/images/house_dark.png',
          // Phủ kín vùng hiển thị, có thể cắt bớt ảnh.
          fit: BoxFit.cover,
        ),

        // Ảnh ngôi nhà sáng đèn.
        // Làm ảnh sáng mờ/hiện dần theo giá trị opacity.
        AnimatedOpacity(
          // Bật thì hiện hoàn toàn; tắt thì trong suốt.
          opacity: _isLightOn ? 1.0 : 0.0,
          // Thời gian chuyển mờ là 4 giây.
          duration: const Duration(seconds: 4),
          // Chuyển động mượt ở đầu và cuối.
          curve: Curves.easeInOut,
          child: Image.asset(
            'assets/images/house_light.png',
            fit: BoxFit.cover,
          ),
        ),
      ],
    );
  }
}


