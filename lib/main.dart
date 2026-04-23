import 'package:flutter/material.dart';

void main() => runApp(const MaterialApp(
    debugShowCheckedModeBanner: false, home: ModernLoginScreen()));

// الألوان المستخدمة في التصميم
const Color darkPink = Color(0xFFE75480);
const Color pinkTheme = Color(0xFFFFD1DC);
const Color offWhite = Color(0xFFFFF9FA);

class ModernLoginScreen extends StatefulWidget {
  const ModernLoginScreen({super.key});

  @override
  State<ModernLoginScreen> createState() => _ModernLoginScreenState();
}

class _ModernLoginScreenState extends State<ModernLoginScreen> {
  final _emailController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: pinkTheme, // خلفية الصفحة باللون الزهر الفاتح
      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // الشعار (الأيقونة العلوية)
              Container(
                padding: const EdgeInsets.all(20),
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                child:
                    const Icon(Icons.local_florist, size: 70, color: darkPink),
              ),
              const SizedBox(height: 30),

              // كرت تسجيل الدخول الأبيض
              Card(
                elevation: 10,
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(30)),
                child: Padding(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 40),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        const Text(
                          "تسجيل الدخول",
                          style: TextStyle(
                            fontSize: 26,
                            fontWeight: FontWeight.bold,
                            color: darkPink,
                          ),
                        ),
                        const SizedBox(height: 10),
                        const Text("أدخل بريدك الإلكتروني للمتابعة",
                            style: TextStyle(color: Colors.grey)),
                        const SizedBox(height: 40),

                        // حقل الإيميل
                        TextFormField(
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          decoration: InputDecoration(
                            labelText: 'البريد الإلكتروني',
                            prefixIcon: const Icon(Icons.email_outlined,
                                color: darkPink),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(15),
                              borderSide:
                                  const BorderSide(color: darkPink, width: 2),
                            ),
                          ),
                          // التحقق من صحة الإيميل
                          validator: (v) =>
                              (v != null && v.endsWith('@gmail.com'))
                                  ? null
                                  : 'يرجى إدخال إيميل @gmail.com صحيح',
                        ),
                        const SizedBox(height: 30),

                        // زر الدخول الزهري الغامق
                        SizedBox(
                          width: double.infinity,
                          height: 55,
                          child: ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: darkPink,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                              elevation: 5,
                            ),
                            onPressed: () {
                              if (_formKey.currentState!.validate()) {
                                // الإجراء عند الضغط على الدخول
                                print(
                                    "تم تسجيل الدخول بنجاح: ${_emailController.text}");
                              }
                            },
                            child: const Text(
                              "دخول",
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 18,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 20),
              // خيار إنشاء حساب (نص سفلي)
              TextButton(
                onPressed: () {
                  // كود الانتقال لإنشاء الحساب
                },
                child: const Text(
                  "ليس لديك حساب؟ أنشئ حساباً جديداً",
                  style:
                      TextStyle(color: darkPink, fontWeight: FontWeight.bold),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
