
import 'package:flutter/material.dart';
// Import thư viện Flutter Material để sử dụng các widget giao diện như Scaffold, Text, Icon, GridView...

import '../models/device_model.dart';
// Import class DeviceModel dùng để định nghĩa thông tin của từng thiết bị IoT.


import '../widgets/device_card.dart';
// Import widget DeviceCard dùng để hiển thị giao diện của từng thiết bị.


class HomePage extends StatefulWidget {
  // Khai báo HomePage là StatefulWidget vì trang này có dữ liệu có thể thay đổi.

  const HomePage({super.key});
  // Constructor của HomePage.
  // super.key truyền key lên lớp cha để Flutter quản lý widget.

  @override
  // Đánh dấu phương thức bên dưới ghi đè phương thức của lớp cha.

  State<HomePage> createState() => _HomePageState();
  // Tạo đối tượng State để quản lý dữ liệu và giao diện của HomePage.
}


// Lớp quản lý trạng thái và giao diện của HomePage.
class _HomePageState extends State<HomePage> {

  static const Color blue = Color(0xFF0866F5);
  // Khai báo màu xanh dùng chung cho giao diện.
  // 0xFF là độ trong suốt hoàn toàn, 0866F5 là mã màu xanh.

  static const Color background = Color(0xFFF4F7FF);
  // Khai báo màu nền xanh nhạt cho trang chủ.

  int selectedIndex = 0;
  // Lưu vị trí tab đang được chọn trên thanh điều hướng.
  // Giá trị 0 tương ứng với tab Home.


  // Danh sách thiết bị IoT đang được hiển thị trên trang chủ.
  final List<DeviceModel> devices = [

    DeviceModel(
      id: 'light_001',
      // Mã định danh riêng của thiết bị đèn.

      name: 'Đèn phòng khách',
      // Tên thiết bị hiển thị trên giao diện.

      type: 'light',
      // Loại thiết bị là đèn.

      deviceId: 'ESP32_01',
      // Mã ESP32 điều khiển thiết bị này.

      room: 'Phòng khách',
      // Phòng mà thiết bị được lắp đặt.

      isOn: true,
      // Trạng thái ban đầu của đèn là bật.
    ),

    DeviceModel(
      id: 'fan_001',
      // Mã định danh riêng của quạt.

      name: 'Quạt phòng khách',
      // Tên hiển thị của quạt.

      type: 'fan',
      // Loại thiết bị là quạt.

      deviceId: 'ESP32_01',
      // Quạt được điều khiển bởi ESP32_01.

      room: 'Phòng khách',
      // Vị trí lắp đặt của quạt.

      // Không truyền isOn nên trạng thái mặc định là false.
    ),

    DeviceModel(
      id: 'ac_001',
      // Mã định danh riêng của điều hòa.

      name: 'Điều hòa',
      // Tên hiển thị của điều hòa.

      type: 'ac',
      // Loại thiết bị là điều hòa.

      deviceId: 'ESP32_02',
      // Điều hòa được điều khiển bởi ESP32_02.

      room: 'Phòng ngủ',
      // Vị trí lắp đặt của điều hòa.
    ),

    DeviceModel(
      id: 'door_001',
      // Mã định danh riêng của cửa chính.

      name: 'Cửa chính',
      // Tên hiển thị của cửa.

      type: 'door',
      // Loại thiết bị là cửa.

      deviceId: 'ESP32_02',
      // Cửa được điều khiển bởi ESP32_02.

      room: 'Phòng khách',
      // Vị trí của cửa chính.
    ),

  ];
  // Kết thúc danh sách thiết bị.
  // Sau này thêm thiết bị mới bằng cách thêm một DeviceModel vào danh sách.


  // Getter trả về số lượng thiết bị đang bật.
  int get activeDevices {
    // Lọc danh sách devices để tìm những thiết bị có isOn = true.

    return devices.where((device) => device.isOn).length;
    // where() lọc thiết bị theo điều kiện.
    // device.isOn trả về true nếu thiết bị đang bật.
    // length đếm số thiết bị thỏa mãn điều kiện.
  }


  // Getter trả về tổng số thiết bị trong danh sách.
  int get totalDevices {
    return devices.length;
    // length trả về số phần tử hiện có trong danh sách devices.
  }


  // Hàm thay đổi trạng thái bật/tắt của một thiết bị.
  void toggleDevice(DeviceModel device, bool value) {

    setState(() {
      // Thông báo cho Flutter biết dữ liệu giao diện sắp thay đổi.

      device.isOn = value;
      // Cập nhật trạng thái thiết bị bằng giá trị mới.
      // true là bật, false là tắt.
    });

    // Sau khi setState hoàn tất, Flutter sẽ xây dựng lại giao diện.
  }


  // Hàm thêm một thiết bị mới vào danh sách.
  void addDevice(DeviceModel device) {

    setState(() {
      // Thông báo cho Flutter biết danh sách thiết bị thay đổi.

      devices.add(device);
      // Thêm thiết bị mới vào cuối danh sách.
    });

    // Sau khi thêm, GridView sẽ tự động hiển thị thêm thẻ thiết bị.
  }


  @override
  // Ghi đè phương thức build() của State.

  Widget build(BuildContext context) {
    // build() mô tả giao diện mà Flutter cần hiển thị.

    return Scaffold(
      // Scaffold cung cấp cấu trúc cơ bản của một màn hình ứng dụng.

      backgroundColor: background,
      // Đặt màu nền của toàn bộ màn hình.


      body: SafeArea(
        // SafeArea tránh nội dung bị che bởi tai thỏ hoặc thanh trạng thái.

        child: SingleChildScrollView(
          // Cho phép cuộn màn hình khi nội dung dài hơn chiều cao thiết bị.

          padding: const EdgeInsets.all(20),
          // Tạo khoảng cách 20 pixel giữa nội dung và mép màn hình.


          child: Column(
            // Column sắp xếp các widget theo chiều dọc.

            crossAxisAlignment: CrossAxisAlignment.start,
            // Căn các phần tử về phía bên trái.

            children: [

              // ================= HEADER =================

              Row(
                // Row sắp xếp các widget theo chiều ngang.

                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                // Đẩy hai phần tử về hai phía của hàng.

                children: [

                  Column(
                    // Nhóm lời chào và tên ứng dụng theo chiều dọc.

                    crossAxisAlignment: CrossAxisAlignment.start,
                    // Căn chữ về phía bên trái.

                    children: [

                      const Text(
                        'Xin chào!',
                        // Nội dung lời chào.

                        style: TextStyle(
                          fontSize: 16,
                          // Kích thước chữ 16.

                          color: Colors.blueGrey,
                          // Màu chữ xanh xám.
                        ),
                      ),

                      const SizedBox(height: 5),
                      // Tạo khoảng cách 5 pixel giữa hai dòng chữ.

                      const Text(
                        'Smart Home',
                        // Tên ứng dụng.

                        style: TextStyle(
                          fontSize: 26,
                          // Kích thước chữ 26.

                          fontWeight: FontWeight.bold,
                          // Chữ in đậm.

                          color: Color(0xFF10234F),
                          // Màu xanh đậm.
                        ),
                      ),

                    ],
                  ),

                  // Icon ngôi nhà ở phía bên phải của Header.
                  Container(
                    width: 55,
                    // Chiều rộng 55 pixel.

                    height: 55,
                    // Chiều cao 55 pixel.

                    decoration: BoxDecoration(
                      color: Colors.white,
                      // Màu nền trắng.

                      borderRadius: BorderRadius.circular(18),
                      // Bo tròn các góc 18 pixel.
                    ),

                    child: const Icon(
                      Icons.home_rounded,
                      // Hiển thị icon ngôi nhà.

                      size: 32,
                      // Kích thước icon 32.

                      color: blue,
                      // Màu icon xanh.
                    ),
                  ),

                ],
              ),

              const SizedBox(height: 25),
              // Khoảng cách giữa Header và thẻ tổng quan.


              // ================= TỔNG QUAN NGÔI NHÀ =================

              Container(
                width: double.infinity,
                // Chiếm toàn bộ chiều rộng có thể sử dụng.

                padding: const EdgeInsets.all(22),
                // Tạo khoảng cách bên trong thẻ là 22 pixel.

                decoration: BoxDecoration(
                  // BoxDecoration dùng để trang trí Container.

                  gradient: const LinearGradient(
                    // Tạo màu nền chuyển sắc.

                    colors: [
                      Color(0xFF0866F5),
                      // Màu xanh bắt đầu.

                      Color(0xFF55A0FF),
                      // Màu xanh kết thúc.
                    ],

                    begin: Alignment.topLeft,
                    // Bắt đầu chuyển sắc từ góc trên bên trái.

                    end: Alignment.bottomRight,
                    // Kết thúc chuyển sắc ở góc dưới bên phải.
                  ),

                  borderRadius: BorderRadius.circular(28),
                  // Bo tròn các góc của thẻ 28 pixel.
                ),

                child: Column(
                  // Sắp xếp nội dung thẻ theo chiều dọc.

                  crossAxisAlignment: CrossAxisAlignment.start,
                  // Căn nội dung về bên trái.

                  children: [

                    // Tiêu đề và icon Wi-Fi.
                    Row(
                      children: [

                        const Expanded(
                          // Expanded cho phép Text chiếm phần không gian còn lại.

                          child: Text(
                            'Ngôi nhà của tôi',

                            style: TextStyle(
                              fontSize: 20,
                              // Kích thước chữ 20.

                              fontWeight: FontWeight.bold,
                              // Chữ in đậm.

                              color: Colors.white,
                              // Chữ màu trắng.
                            ),
                          ),
                        ),

                        const Icon(
                          Icons.wifi_rounded,
                          // Icon Wi-Fi.

                          color: Colors.white,
                          // Màu trắng.
                        ),

                      ],
                    ),

                    const SizedBox(height: 18),
                    // Khoảng cách phía dưới tiêu đề.

                    const Center(
                      // Đưa icon ngôi nhà vào giữa thẻ.

                      child: Icon(
                        Icons.house_rounded,
                        // Icon ngôi nhà.

                        size: 90,
                        // Kích thước icon 90.

                        color: Colors.white,
                        // Màu trắng.
                      ),
                    ),

                    const SizedBox(height: 15),
                    // Khoảng cách dưới icon.

                    Text(
                      '$activeDevices/$totalDevices thiết bị đang hoạt động',
                      // Hiển thị số thiết bị đang bật trên tổng số thiết bị.
                      // Ví dụ: 2/4 thiết bị đang hoạt động.

                      style: const TextStyle(
                        color: Colors.white,
                        // Chữ màu trắng.

                        fontSize: 15,
                        // Kích thước chữ 15.
                      ),
                    ),

                    const SizedBox(height: 20),
                    // Khoảng cách trước phần nhiệt độ và độ ẩm.

                    Row(
                      // Hiển thị hai thẻ môi trường cạnh nhau.

                      children: [

                        Expanded(
                          // Thẻ nhiệt độ chiếm một nửa chiều rộng.

                          child: _environmentCard(
                            Icons.thermostat_rounded,
                            // Icon nhiệt độ.

                            'Nhiệt độ',
                            // Tiêu đề thẻ.

                            '28°C',
                            // Giá trị nhiệt độ hiện tại.
                            // Đây là dữ liệu mẫu, chưa lấy từ cảm biến.
                          ),
                        ),

                        const SizedBox(width: 12),
                        // Khoảng cách ngang giữa hai thẻ.

                        Expanded(
                          // Thẻ độ ẩm chiếm phần còn lại.

                          child: _environmentCard(
                            Icons.water_drop_rounded,
                            // Icon giọt nước.

                            'Độ ẩm',
                            // Tiêu đề thẻ.

                            '65%',
                            // Giá trị độ ẩm mẫu.
                            // Chưa lấy dữ liệu thật từ ESP32.
                          ),
                        ),

                      ],
                    ),

                  ],
                ),
              ),

              const SizedBox(height: 28),
              // Khoảng cách giữa tổng quan và danh sách thiết bị.


              // ================= TIÊU ĐỀ DANH SÁCH =================

              Row(
                // Hiển thị tiêu đề và tổng số thiết bị trên cùng một hàng.

                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                // Đẩy hai phần tử về hai phía.

                children: [

                  const Text(
                    'Thiết bị của tôi',
                    // Tiêu đề danh sách thiết bị.

                    style: TextStyle(
                      fontSize: 21,
                      // Kích thước chữ 21.

                      fontWeight: FontWeight.bold,
                      // Chữ in đậm.

                      color: Color(0xFF10234F),
                      // Màu xanh đậm.
                    ),
                  ),

                  Text(
                    '$totalDevices thiết bị',
                    // Hiển thị tổng số thiết bị trong danh sách.

                    style: const TextStyle(
                      color: Colors.blueGrey,
                      // Màu xanh xám.
                    ),
                  ),

                ],
              ),

              const SizedBox(height: 16),
              // Khoảng cách giữa tiêu đề và GridView.


              // ================= DANH SÁCH THIẾT BỊ ĐỘNG =================

              GridView.builder(
                // GridView.builder tạo danh sách thiết bị theo dạng lưới.

                itemCount: devices.length,
                // Số thẻ cần tạo bằng số thiết bị trong danh sách.

                shrinkWrap: true,
                // Cho phép GridView chỉ chiếm chiều cao cần thiết.

                physics: const NeverScrollableScrollPhysics(),
                // Tắt cuộn riêng của GridView.
                // Việc cuộn được thực hiện bởi SingleChildScrollView bên ngoài.

                gridDelegate:
                    const SliverGridDelegateWithFixedCrossAxisCount(
                  // Cấu hình lưới có số cột cố định.

                  crossAxisCount: 2,
                  // Hiển thị hai thiết bị trên mỗi hàng.

                  crossAxisSpacing: 15,
                  // Khoảng cách ngang giữa hai thẻ.

                  mainAxisSpacing: 15,
                  // Khoảng cách dọc giữa các hàng.

                  childAspectRatio: 0.90,
                  // Tỷ lệ chiều rộng / chiều cao của mỗi thẻ.
                  // Giá trị nhỏ hơn 1 làm thẻ cao hơn chiều rộng.
                ),

                itemBuilder: (context, index) {
                  // Hàm tạo giao diện cho từng phần tử.
                  // index là vị trí của thiết bị trong danh sách.

                  final device = devices[index];
                  // Lấy thiết bị tại vị trí index.

                  return DeviceCard(
                    // Tạo thẻ giao diện dùng chung cho thiết bị.

                    name: device.name,
                    // Truyền tên thiết bị.

                    type: device.type,
                    // Truyền loại thiết bị để chọn icon phù hợp.

                    room: device.room,
                    // Truyền tên phòng.

                    isOn: device.isOn,
                    // Truyền trạng thái hiện tại của thiết bị.

                    onChanged: (value) {
                      // Hàm được gọi khi người dùng thay đổi Switch.

                      toggleDevice(device, value);
                      // Cập nhật trạng thái thiết bị trong danh sách.
                    },
                  );

                },
              ),

              const SizedBox(height: 25),
              // Khoảng cách cuối danh sách thiết bị.

            ],
          ),
        ),
      ),


      // ================= THANH ĐIỀU HƯỚNG DƯỚI =================

      bottomNavigationBar: BottomNavigationBar(
        // Tạo thanh điều hướng ở phía dưới màn hình.

        currentIndex: selectedIndex,
        // Xác định tab đang được chọn.

        onTap: (index) {
          // Hàm được gọi khi người dùng nhấn một tab.

          setState(() {
            // Thông báo Flutter cập nhật giao diện.

            selectedIndex = index;
            // Lưu vị trí tab vừa được chọn.
          });
        },

        type: BottomNavigationBarType.fixed,
        // Giữ cố định tất cả các mục trên thanh điều hướng.

        backgroundColor: Colors.white,
        // Màu nền trắng.

        selectedItemColor: blue,
        // Màu của tab được chọn.

        unselectedItemColor: Colors.blueGrey,
        // Màu của các tab chưa được chọn.

        items: const [
          // Danh sách các tab trên thanh điều hướng.

          BottomNavigationBarItem(
            icon: Icon(Icons.home_rounded),
            // Icon ngôi nhà.

            label: 'Home',
            // Tên tab Home.
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.devices_rounded),
            // Icon các thiết bị.

            label: 'Devices',
            // Tên tab Devices.
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.history_rounded),
            // Icon lịch sử.

            label: 'History',
            // Tên tab History.
          ),

          BottomNavigationBarItem(
            icon: Icon(Icons.person_rounded),
            // Icon người dùng.

            label: 'Profile',
            // Tên tab Profile.
          ),

        ],
      ),

    );
  }


  // ================= WIDGET NHIỆT ĐỘ VÀ ĐỘ ẨM =================

  Widget _environmentCard(
    IconData icon,
    // Nhận icon cần hiển thị.

    String title,
    // Nhận tên thông số, ví dụ Nhiệt độ.

    String value,
    // Nhận giá trị, ví dụ 28°C.
  ) {

    return Container(
      // Tạo thẻ hiển thị thông số môi trường.

      padding: const EdgeInsets.all(14),
      // Khoảng cách bên trong thẻ.

      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.18),
        // Nền trắng với độ trong suốt 18%.

        borderRadius: BorderRadius.circular(18),
        // Bo tròn các góc 18 pixel.
      ),

      child: Row(
        // Sắp xếp icon và nội dung theo chiều ngang.

        children: [

          Icon(
            icon,
            // Hiển thị icon được truyền vào.

            color: Colors.white,
            // Icon màu trắng.

            size: 25,
            // Kích thước icon.
          ),

          const SizedBox(width: 8),
          // Khoảng cách giữa icon và nội dung.

          Expanded(
            // Cho phép nội dung chiếm phần không gian còn lại.

            child: Column(
              // Sắp xếp tiêu đề và giá trị theo chiều dọc.

              crossAxisAlignment: CrossAxisAlignment.start,
              // Căn nội dung về bên trái.

              children: [

                Text(
                  title,
                  // Hiển thị tên thông số.

                  style: const TextStyle(
                    color: Colors.white70,
                    // Màu trắng hơi trong suốt.

                    fontSize: 12,
                    // Kích thước chữ 12.
                  ),
                ),

                const SizedBox(height: 4),
                // Khoảng cách giữa tiêu đề và giá trị.

                Text(
                  value,
                  // Hiển thị giá trị thông số.

                  style: const TextStyle(
                    color: Colors.white,
                    // Chữ màu trắng.

                    fontSize: 18,
                    // Kích thước chữ 18.

                    fontWeight: FontWeight.bold,
                    // Chữ in đậm.
                  ),
                ),

              ],
            ),
          ),

        ],
      ),
    );
  }

}
// Kết thúc class _HomePageState.
