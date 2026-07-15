import 'package:flutter/material.dart';
import '../screen/login.dart';
import '../screen/contact_screen.dart';
import '../screen/info.dart';
import '../screen/config_screen.dart';
import '../screen/product_list_screen.dart';
import '../screen/product_grid_screen.dart';
import '../screen/product_table_screen.dart';
import '../screen/category_manager_screen.dart';
import '../screen/product_manager_screen.dart';
import '../screen/firebase_category_manager_screen.dart';
import '../screen/firebase_product_manager_screen.dart';
import '../screen/firebase_product_list_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

class AppDrawer extends StatelessWidget {
  final Map<String, dynamic>? userInfo;
  final int? selectedIndex;
  final Function(int)? onSelect;
  final BuildContext context;
  final bool showSelected;

  const AppDrawer({
    super.key,
    required this.context,
    this.userInfo,
    this.selectedIndex,
    this.onSelect,
    this.showSelected = false,
  });

  Future<void> _deleteAccount(BuildContext context) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.clear();
    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute(builder: (context) => const Login()),
      (Route route) => false,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Drawer(
      backgroundColor: Colors.black,
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            decoration: const BoxDecoration(color: Color(0xFF1A1A1A)),
            currentAccountPicture: CircleAvatar(
              backgroundImage:
                  userInfo != null
                      ? NetworkImage(userInfo!["imageUrl"])
                      : const AssetImage('assets/images/avatar.jpg')
                          as ImageProvider,
            ),
            accountName: Text(
              userInfo?['name'] ?? 'Khôi Nguyễn',
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            accountEmail: Text(userInfo?['email'] ?? 'khoinguyenxxx@gmail.com'),
          ),
          ListTile(
            leading: const Icon(Icons.home,color: Colors.amberAccent,),
            title: const Text('Trang chủ',
              style: TextStyle(
                color: Colors.amberAccent, // Chỉ đổi màu cho tiêu đề
                fontWeight: FontWeight.bold,
              ),
            ),
            selected: showSelected && selectedIndex == 0,
            onTap: () {
              Navigator.pop(context);
              if (onSelect != null) {
                onSelect!(0);
              } else {
                Navigator.pushNamed(context, '/home');
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.contact_phone,color: Colors.amberAccent,),
            title: const Text('Liên hệ',
            style: TextStyle(
                color: Colors.amberAccent, // Chỉ đổi màu cho tiêu đề
                fontWeight: FontWeight.bold,
              ),
            ),
            selected: showSelected && selectedIndex == 1,
            onTap: () {
              Navigator.pop(context);
              if (onSelect != null) {
                onSelect!(1);
              } else {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const ContactScreen(),
                  ),
                );
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.person,color: Colors.amberAccent,),
            title: const Text('Thông tin',
            style: TextStyle(
                color: Colors.amberAccent, // Chỉ đổi màu cho tiêu đề
                fontWeight: FontWeight.bold,
              ),
            ),
            selected: showSelected && selectedIndex == 2,
            onTap: () {
              Navigator.pop(context);
              if (onSelect != null) {
                onSelect!(2);
              } else {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder:
                        (context) =>
                            userInfo != null
                                ? Info(
                                  name: userInfo!["name"],
                                  imageUrl: userInfo!["imageUrl"],
                                  email: userInfo!["email"],
                                  phone: userInfo!["phone"],
                                  gender: userInfo!["gender"],
                                  likeMusic: userInfo!["likeMusic"],
                                  likeMovie: userInfo!["likeMovie"],
                                  likeBook: userInfo!["likeBook"],
                                )
                                : const Login(),
                  ),
                );
              }
            },
          ),
          ListTile(
            leading: const Icon(Icons.auto_fix_high,color: Colors.amberAccent,),
            title: const Text('Config',
            style: TextStyle(
                color: Colors.amberAccent, // Chỉ đổi màu cho tiêu đề
                fontWeight: FontWeight.bold,
              ),
            ),
            selected: showSelected && selectedIndex == 3,
            onTap: () {
              Navigator.pop(context);
              if (onSelect != null) {
                onSelect!(3);
              } else {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const ConfigApp()),
                );
              }
            },
          ),
          const Divider(),
          // SQLite Section
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Icon(Icons.storage, color: Colors.lightGreenAccent, size: 20),
                SizedBox(width: 8),
                Text(
                  'SQLite Database',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.lightGreenAccent,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.category, color: Colors.lightGreenAccent),
            title: const Text('Quản lý danh mục (SQLite)',
            style: TextStyle(
                color: Colors.lightGreenAccent, // Chỉ đổi màu cho tiêu đề
                fontWeight: FontWeight.bold,
              ),
            ),
            
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CategoryManagerScreen(),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.inventory, color: Colors.lightGreenAccent),
            title: const Text('Quản lý sản phẩm (SQLite)',
            style: TextStyle(
                color: Colors.lightGreenAccent, // Chỉ đổi màu cho tiêu đề
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductManagerScreen(),
                ),
              );
            },
          ),
          const Divider(),
          // Firebase Section
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Icon(Icons.cloud, color: Colors.redAccent, size: 20),
                SizedBox(width: 8),
                Text(
                  'Firebase Firestore',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.redAccent,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.category, color: Colors.redAccent),
            title: const Text('Quản lý danh mục (Firebase)',
            style: TextStyle(
                color: Colors.redAccent, // Chỉ đổi màu cho tiêu đề
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FirebaseCategoryManagerScreen(),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.inventory, color: Colors.redAccent),
            title: const Text('Quản lý sản phẩm (Firebase)',
            style: TextStyle(
                color: Colors.redAccent, // Chỉ đổi màu cho tiêu đề
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FirebaseProductManagerScreen(),
                ),
              );
            },
          ),
          const Divider(),
          // Product Display Section
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
            child: Row(
              children: [
                Icon(Icons.view_list, color: Colors.indigoAccent, size: 20),
                SizedBox(width: 8),
                Text(
                  'Hiển thị sản phẩm',
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: Colors.indigoAccent,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          ),
          ListTile(
            leading: const Icon(Icons.list, color: Colors.indigoAccent),
            title: const Text('Sản phẩm SQLite (List)',
            style: TextStyle(
                color: Colors.indigoAccent, // Chỉ đổi màu cho tiêu đề
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductListScreen(),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.list, color: Colors.indigoAccent),
            title: const Text('Sản phẩm Firebase (List)',
            style: TextStyle(
                color: Colors.indigoAccent, // Chỉ đổi màu cho tiêu đề
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const FirebaseProductListScreen(),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.grid_on, color: Colors.indigoAccent),
            title: const Text('Sản phẩm SQLite (Grid)',
            style: TextStyle(
                color: Colors.indigoAccent, // Chỉ đổi màu cho tiêu đề
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductGridScreen(),
                ),
              );
            },
          ),
          ListTile(
            leading: const Icon(Icons.table_chart, color: Colors.indigoAccent),
            title: const Text('Sản phẩm SQLite (Table)',
            style: TextStyle(
                color: Colors.indigoAccent, // Chỉ đổi màu cho tiêu đề
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () {
              Navigator.pop(context);
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const ProductTableScreen(),
                ),
              );
            },
          ),
          const Divider(),
          if (userInfo != null)
            ListTile(
              leading: const Icon(Icons.delete_forever, color: Colors.red),
              title: const Text(
                'Hủy tài khoản',
                style: TextStyle(color: Colors.red),
              ),
              onTap: () => _deleteAccount(context),
            ),
          ListTile(
            leading: const Icon(Icons.exit_to_app,color: Colors.red,),
            title: const Text('Thoát',
            style: TextStyle(
                color: Colors.red, // Chỉ đổi màu cho tiêu đề
                fontWeight: FontWeight.bold,
              ),
            ),
            onTap: () async {
              final prefs = await SharedPreferences.getInstance();
              await prefs.remove('currentUser');
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (context) => const Login()),
                (Route route) => false,
              );
            },
          ),
        ],
      ),
    );
  }
}
