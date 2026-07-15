import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'login.dart';
import 'home_screen.dart';

class Register extends StatefulWidget {
  final Function(Map<String, dynamic>) onRegisterComplete;

  const Register({super.key, required this.onRegisterComplete});

  @override
  State<Register> createState() => _RegisterState();
}

class _RegisterState extends State<Register> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  final _phoneController = TextEditingController();
  final _urlController = TextEditingController();

  int _gender = 0;
  bool _likeMusic = false;
  bool _likeMovie = false;
  bool _likeBook = false;
  bool _isPasswordVisible = false;
  bool _isConfirmPasswordVisible = false;

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    _phoneController.dispose();
    _urlController.dispose();
    super.dispose();
  }

  void _handleRegister() async {
    if (_formKey.currentState!.validate()) {
      final prefs = await SharedPreferences.getInstance();

      await prefs.setString('name', _nameController.text);
      await prefs.setString('email', _emailController.text);
      await prefs.setString('phone', _phoneController.text);
      await prefs.setString('imageUrl', _urlController.text);
      await prefs.setString('password', _passwordController.text);
      await prefs.setInt('gender', _gender);
      await prefs.setBool('likeMusic', _likeMusic);
      await prefs.setBool('likeMovie', _likeMovie);
      await prefs.setBool('likeBook', _likeBook);

      final userInfo = {
        'name': _nameController.text,
        'email': _emailController.text,
        'phone': _phoneController.text,
        'imageUrl': _urlController.text,
        'gender': _gender,
        'likeMusic': _likeMusic,
        'likeMovie': _likeMovie,
        'likeBook': _likeBook,
      };

      widget.onRegisterComplete(userInfo);

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => HomeScreen(userInfo: userInfo)),
      );
    }
  }

  void _goToLogin() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const Login()),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    "ĐĂNG KÝ TÀI KHOẢN",
                    style: TextStyle(
                      fontSize: 20,
                      color: Colors.amberAccent,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  TextFormField(
                    style: const TextStyle(
                      color: Colors.amberAccent, // Chữ hiện lên màu vàng Amber khi bạn gõ
                      fontSize: 18,
                    ),
                    controller: _nameController,
                    decoration: InputDecoration(
                      labelText: 'Họ và tên',
                      labelStyle: const TextStyle(color: Colors.amberAccent),
                      hintText: 'Nhập họ và tên của bạn',
                      hintStyle: TextStyle(color: Colors.amberAccent),
                      prefixIcon: Icon(Icons.person, color: Colors.amberAccent,),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.amberAccent),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.limeAccent, width: 2),
                      ),
                      filled: true,
                      fillColor: Colors.grey[900],
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty || value.length < 4) {
                        return 'Vui lòng nhập họ tên >4';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    style: const TextStyle(
                      color: Colors.amberAccent, // Chữ hiện lên màu vàng Amber khi bạn gõ
                      fontSize: 18,
                    ),
                    controller: _emailController,
                    keyboardType: TextInputType.emailAddress,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      labelStyle: const TextStyle(color: Colors.amberAccent),
                      hintText: 'Nhập email của bạn',
                      hintStyle: TextStyle(color: Colors.amberAccent),
                      prefixIcon: Icon(Icons.email, color: Colors.amberAccent,),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.amberAccent),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.limeAccent, width: 2),
                      ),
                      filled: true,
                      fillColor: Colors.grey[900],
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Vui lòng nhập email';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    style: const TextStyle(
                      color: Colors.amberAccent, // Chữ hiện lên màu vàng Amber khi bạn gõ
                      fontSize: 18,
                    ),
                    controller: _phoneController,
                    keyboardType: TextInputType.phone,
                    decoration: InputDecoration(
                      labelText: 'Số điện thoại',
                      labelStyle: const TextStyle(color: Colors.amberAccent),
                      hintText: 'Nhập số điện thoại của bạn',
                      hintStyle: TextStyle(color: Colors.amberAccent),
                      prefixIcon: Icon(Icons.phone, color: Colors.amberAccent,),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.amberAccent),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.limeAccent, width: 2),
                      ),
                      filled: true,
                      fillColor: Colors.grey[900],
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Vui lòng nhập số điện thoại';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    style: const TextStyle(
                      color: Colors.amberAccent, // Chữ hiện lên màu vàng Amber khi bạn gõ
                      fontSize: 18,
                    ),
                    controller: _passwordController,
                    obscureText: !_isPasswordVisible,
                    decoration: InputDecoration(
                      labelText: 'Mật khẩu',
                      labelStyle: const TextStyle(color: Colors.amberAccent),
                      hintText: 'Nhập mật khẩu của bạn',
                      hintStyle: TextStyle(color: Colors.amberAccent),
                      prefixIcon: Icon(Icons.lock, color: Colors.amberAccent,),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                              color: Colors.amberAccent,
                        ),
                        onPressed: () {
                          setState(() {
                            _isPasswordVisible = !_isPasswordVisible;
                          });
                        },
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.amberAccent),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.limeAccent, width: 2),
                      ),
                      filled: true,
                      fillColor: Colors.grey[900],
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Vui lòng nhập mật khẩu';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    style: const TextStyle(
                      color: Colors.amberAccent, // Chữ hiện lên màu vàng Amber khi bạn gõ
                      fontSize: 18,
                    ),
                    controller: _confirmPasswordController,
                    obscureText: !_isConfirmPasswordVisible,
                    decoration: InputDecoration(
                      labelText: 'Xác nhận mật khẩu',
                      labelStyle: const TextStyle(color: Colors.amberAccent),
                      hintText: 'Nhập lại mật khẩu của bạn',
                      hintStyle: TextStyle(color: Colors.amberAccent),
                      prefixIcon: Icon(Icons.lock_outline, color: Colors.amberAccent,),
                      suffixIcon: IconButton(
                        icon: Icon(
                          _isConfirmPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                              color: Colors.amberAccent,
                        ),
                        onPressed: () {
                          setState(() {
                            _isConfirmPasswordVisible =
                                !_isConfirmPasswordVisible;
                          });
                        },
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.amberAccent),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.limeAccent, width: 2),
                      ),
                      filled: true,
                      fillColor: Colors.grey[900],
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Vui lòng xác nhận mật khẩu';
                      }
                      if (value != _passwordController.text) {
                        return 'Mật khẩu không khớp';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  TextFormField(
                    style: const TextStyle(
                      color: Colors.amberAccent, // Chữ hiện lên màu vàng Amber khi bạn gõ
                      fontSize: 18,
                    ),
                    controller: _urlController,
                    decoration: InputDecoration(
                      labelText: 'URL hình ảnh',
                      labelStyle: const TextStyle(color: Colors.amberAccent),
                      hintText: 'Nhập URL hình ảnh của bạn',
                      hintStyle: TextStyle(color: Colors.amberAccent),
                      prefixIcon: Icon(Icons.image, color: Colors.amberAccent,),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                      ),
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.amberAccent),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide(color: Colors.limeAccent, width: 2),
                      ),
                      filled: true,
                      fillColor: Colors.grey[900],
                    ),
                    validator: (value) {
                      if (value == null || value.isEmpty) {
                        return 'Vui lòng nhập URL hình ảnh';
                      }
                      return null;
                    },
                  ),
                  SizedBox(height: 16),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: Colors.grey.shade900,
                      border: Border.all(color: Colors.amberAccent),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Giới tính',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.amberAccent,
                          ),
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: RadioListTile<int>(
                                title: Text('Nam', style: TextStyle(color: Colors.amberAccent)),
                                activeColor: Colors.amberAccent,
                                
                                value: 1,
                                groupValue: _gender,
                                onChanged: (value) {
                                  setState(() {
                                    _gender = value!;
                                    print("Giới tính là: $_gender");
                                  });
                                },
                                contentPadding: EdgeInsets.zero,
                                dense: true,
                              ),
                            ),
                            Expanded(
                              child: RadioListTile<int>(
                                title: Text('Nữ', style: TextStyle(color: Colors.amberAccent)),
                                activeColor: Colors.amberAccent,
                                value: 2,
                                groupValue: _gender,
                                onChanged: (value) {
                                  setState(() {
                                    _gender = value!;
                                    print("Giới tính là: $_gender");
                                  });
                                },
                                contentPadding: EdgeInsets.zero,
                                dense: true,
                              ),
                            ),
                            Expanded(
                              child: RadioListTile<int>(
                                title: Text('Khác', style: TextStyle(color: Colors.amberAccent)),
                                activeColor: Colors.amberAccent,
                                
                                value: 3,
                                groupValue: _gender,
                                onChanged: (value) {
                                  setState(() {
                                    _gender = value!;
                                  });
                                },
                                contentPadding: EdgeInsets.zero,
                                dense: true,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 16),
                  Container(
                    padding: EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      border: Border.all(color: Colors.amberAccent),
                      borderRadius: BorderRadius.circular(10),
                      color: Colors.grey.shade900,
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Sở thích',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: Colors.amberAccent,
                          ),
                        ),
                        SizedBox(height: 8),
                        Row(
                          children: [
                            Expanded(
                              child: CheckboxListTile(
                                title: Text('Âm nhạc',style: TextStyle(color: Colors.amberAccent)),
                                activeColor: Colors.amberAccent,
                                checkColor: Colors.black,// Chỉnh màu viền khi chưa chọn
                                side: BorderSide(
                                  color: Colors.grey[500]!, // Viền xám sáng giúp dễ nhìn trên nền đen
                                  width: 2,
                                ),
                                value: _likeMusic,
                                onChanged: (value) {
                                  setState(() {
                                    _likeMusic = value!;
                                  });
                                },
                                contentPadding: EdgeInsets.zero,
                                dense: true,
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                              ),
                            ),
                            Expanded(
                              child: CheckboxListTile(
                                title: Text('Phim ảnh',style: TextStyle(color: Colors.amberAccent)),
                                activeColor: Colors.amberAccent,
                                checkColor: Colors.black,// Chỉnh màu viền khi chưa chọn
                                side: BorderSide(
                                  color: Colors.grey[500]!, // Viền xám sáng giúp dễ nhìn trên nền đen
                                  width: 2,
                                ),
                                value: _likeMovie,
                                onChanged: (value) {
                                  setState(() {
                                    _likeMovie = value!;
                                  });
                                },
                                contentPadding: EdgeInsets.zero,
                                dense: true,
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                              ),
                            ),
                            Expanded(
                              child: CheckboxListTile(
                                title: Text('Sách',style: TextStyle(color: Colors.amberAccent)),
                                activeColor: Colors.amberAccent,
                                checkColor: Colors.black,// Chỉnh màu viền khi chưa chọn
                                side: BorderSide(
                                  color: Colors.grey[500]!, // Viền xám sáng giúp dễ nhìn trên nền đen
                                  width: 2,
                                ),
                                value: _likeBook,
                                onChanged: (value) {
                                  setState(() {
                                    _likeBook = value!;
                                  });
                                },
                                contentPadding: EdgeInsets.zero,
                                dense: true,
                                controlAffinity:
                                    ListTileControlAffinity.leading,
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 24),

                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          icon: Icon(
                            Icons.save_rounded,
                            size: 32,
                            color: Colors.white,
                          ),

                          onPressed: _handleRegister,
                          style: ElevatedButton.styleFrom(
                            backgroundColor: Colors.redAccent,
                            foregroundColor: Colors.white,
                            padding: EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          label: Text(
                            'ĐĂNG KÝ',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                      SizedBox(width: 8),
                      Expanded(
                        child: OutlinedButton.icon(
                          icon: Icon(
                            Icons.logout_rounded,
                            size: 32,
                            color: Colors.redAccent,
                          ),
                          onPressed: () {
                            Navigator.pop(context);
                          },
                          style: OutlinedButton.styleFrom(
                            // foregroundColor: Colors.purple,
                            side: BorderSide(color: Colors.redAccent),
                            padding: EdgeInsets.symmetric(vertical: 15),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(10),
                            ),
                          ),
                          label: Text(
                            'Thoát',
                            style: TextStyle(
                              color: Colors.redAccent,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: 16),

                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        'Đã có tài khoản? ',
                        style: TextStyle(fontSize: 14, color: Colors.orange),
                      ),
                      TextButton(
                        onPressed: _goToLogin,
                        child: const Text(
                          'Đăng nhập',
                          style: TextStyle(fontSize: 14, color: Colors.amberAccent),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 16),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
