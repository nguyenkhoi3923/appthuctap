import 'package:app_tuan_01/screen/login.dart';
import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'info.dart';
import 'contact_screen.dart';
import 'config_screen.dart';
import '../config/default.dart';
import 'register.dart';
import '../widgets/app_drawer.dart';

class CarouselWidget extends StatelessWidget {
  final List<Map<String, String>> items = [
    {
      'image': '${ulrAssets}slider1.png',
      'title': 'Sản phẩm mới V60 Pro HE Keyboard DELUXE EDITION',
      'subtitle': 'Tặng kèm bộ keycap trong suốt',
    },
    {
      'image': '${ulrAssets}slider2.png',
      'title': 'Chào mừng năm mới 2026',
      'subtitle': 'Khám phá những ưu đãi lên đến 20%',
    },
    {
      'image': '${ulrAssets}slider3.png',
      'title': 'Chào xuân 2026 với những khuyến mãi hấp dẫn',
      'subtitle': 'Ưu đã lên tới 25% trên toàn trang web',
    },
  ];

  CarouselWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: Colors.amberAccent,
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: CarouselSlider(
        options: CarouselOptions(
        height: 600.0,
        autoPlay: true,
        enlargeCenterPage: true,
        aspectRatio: 16 / 9,
        autoPlayCurve: Curves.fastOutSlowIn,
        enableInfiniteScroll: true,
        autoPlayAnimationDuration: const Duration(milliseconds: 800),
        viewportFraction: 0.8,
      ),
      items:
          items.map((item) {
            return Builder(
              builder: (BuildContext context) {
                return Container(
                  width: MediaQuery.of(context).size.width,
                  margin: const EdgeInsets.symmetric(horizontal: 5.0),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                  ),
                  child: Column(
                    children: [
                      ClipRRect(
                        borderRadius: BorderRadius.circular(15),
                        child: Image.asset(
                          item['image']!,
                          height: 400,
                          fit: BoxFit.cover,
                          width: double.infinity,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        item['title']!,
                        style: const TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.bold,
                          color: Colors.black,
                        ),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 8),
                      Text(
                        item['subtitle']!,
                        style: const TextStyle(
                          fontSize: 20,
                          color: Colors.black,
                        ),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                );
              },
            );
          }).toList(),
      )
    );
  }
}

class HomeScreen extends StatefulWidget {
  final Map<String, dynamic>? userInfo;

  const HomeScreen({super.key, this.userInfo});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  late Map<String, dynamic>? _userInfo;
  @override
  void initState() {
    super.initState();
    _userInfo = widget.userInfo;
    // Kiểm tra nếu có dữ liệu trong SharedPreferences
    _loadUserDataIfAvailable();
  }

  // Tải dữ liệu người dùng từ SharedPreferences nếu có
  Future<void> _loadUserDataIfAvailable() async {
    if (_userInfo == null) {
      final prefs = await SharedPreferences.getInstance();
      final hasData = prefs.containsKey('name');

      if (hasData) {
        setState(() {
          _userInfo = {
            'name': prefs.getString('name') ?? 'User',
            'email': prefs.getString('email') ?? '',
            'phone': prefs.getString('phone') ?? '',
            'imageUrl': prefs.getString('imageUrl') ?? '',
            'gender': prefs.getInt('gender') ?? 0,
            'likeMusic': prefs.getBool('likeMusic') ?? false,
            'likeMovie': prefs.getBool('likeMovie') ?? false,
            'likeBook': prefs.getBool('likeBook') ?? false,
          };
        });
      }
    }
  }

  Widget _buildInfoScreen() {
    if (_userInfo == null) {
      return Center(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Vui lòng đăng nhập để xem thông tin\n Hoặc đăng ký tài khoản',
              ),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (context) => Login()),
                      );
                    },
                    child: const Text("Đăng nhập"),
                  ),
                  const SizedBox(width: 16),
                  OutlinedButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder:
                              (context) => Register(
                                onRegisterComplete: (userInfo) {
                                  setState(() {
                                    _userInfo = userInfo;
                                  });
                                },
                              ),
                        ),
                      );
                    },
                    child: const Text("Đăng ký"),
                  ),
                ],
              ),
            ],
          ),
        ),
      );
    }
    return Info(
      name: _userInfo!['name'],
      imageUrl: _userInfo!['imageUrl'],
      email: _userInfo!['email'],
      phone: _userInfo!['phone'],
      gender: _userInfo!['gender'],
      likeMusic: _userInfo!['likeMusic'],
      likeMovie: _userInfo!['likeMovie'],
      likeBook: _userInfo!['likeBook'],
    );
  }

  Widget _buildHomeScreen() {
    return SingleChildScrollView(
      child: Column(
        children: [
          const SizedBox(height: 20),
          CarouselWidget(),
          const SizedBox(height: 20),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> _screens = [
      _buildHomeScreen(),
      ContactScreen(),
      _buildInfoScreen(),
      ConfigApp(),
    ];

    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        centerTitle: true,
        title: Image.asset(
        'assets/images/logo.png', // Đường dẫn file logo của bạn
        height: 60,                     // Chỉnh kích thước nhỏ lại ở đây
        fit: BoxFit.contain,
        ),
        
        backgroundColor: Colors.black, // Đảm bảo AppBar cũng màu đen
        foregroundColor: Colors.amberAccent,
      ),
      drawer: AppDrawer(
        context: context,
        userInfo: _userInfo,
        selectedIndex: _selectedIndex,
        onSelect: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        showSelected: true,
      ),
      body: _screens[_selectedIndex],

      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.black,      // Nền thanh điều hướng màu đen
        selectedItemColor: Colors.amberAccent,   // Icon đang chọn màu trắng
        unselectedItemColor: Colors.grey,  // Icon chưa chọn màu xám
        type: BottomNavigationBarType.fixed,
        currentIndex: _selectedIndex,
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Trang chủ'),
          BottomNavigationBarItem(
            icon: Icon(Icons.contact_phone),
            label: 'Liên hệ',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Thông tin'),
          BottomNavigationBarItem(
            icon: Icon(Icons.auto_fix_high),
            label: 'Config',
          ),
        ],
      ),
    );
  }
}
