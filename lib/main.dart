import 'package:material_ui/material_ui.dart';
import 'pages/welcome_page.dart';

Future<void> main() async {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: WelcomePage(), // Trang đầu tiên khi mở ứng dụng
    );
  }
}