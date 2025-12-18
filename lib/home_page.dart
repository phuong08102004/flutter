import 'package:flutter/material.dart';

// Bài 1 → 4
import 'bai1_myclassroom/bai1_page.dart';
import 'bai2_hotel/bai2_page.dart';
import 'bai3_demgio/bai3_menu.dart';
import 'bai4_login_register/bai4_menu.dart';


// Bài 5 → 7
import 'bai5_web_api/pages/product_page.dart';
import 'bai6_new_api/bai6_page.dart';
import 'bai7_login_token/pages/login_page.dart';
import 'bai8_myplace/myplace.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bài tập Flutter')),
      drawer: Drawer(
        child: ListView(
          children: [
            const DrawerHeader(
              child: Text('MENU', style: TextStyle(fontSize: 24)),
            ),

            _item(context, 'Bài 1 - My Classroom', const Bai1Page()),
            _item(context, 'Bài 2 - Hotel List', const Bai2Page()),
            _item(context, 'Bài 3 - Đếm giờ', const Bai3MenuScreen()),
            _item(context, 'Bài 4 - Login / Register', const Bai4MenuScreen()),

            const Divider(),

            _item(context, 'Bài 5 - Web API', const ProductPage()),
            _item(context, 'Bài 6 - News API', const Bai6Page()),
            _item(context, 'Bài 7 - Login Token', const LoginPage()),
            _item(context, 'Bài 8 - My Place', const MyPlacePage()),

          ],
        ),
      ),
      body: const Center(
        child: Text(
          'Chọn bài trong Drawer',
          style: TextStyle(fontSize: 18),
        ),
      ),
    );
  }

  ListTile _item(BuildContext context, String title, Widget page) {
    return ListTile(
      title: Text(title),
      trailing: const Icon(Icons.arrow_forward_ios),
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
    );
  }
}
