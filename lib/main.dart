import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

// استيراد الـ Providers (تأكدي من صحة المسارات في مشروعك)
import 'providers/product_provider.dart';
import 'providers/user_provider.dart'; // ✅ تأكدي من وجود هذا الملف لإصلاح الخطأ

// استيراد الشاشات
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // تم تحويله إلى MultiProvider لدعم أكثر من نظام (المنتجات والمستخدم)
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => ProductProvider()),
        // ✅ إضافة UserProvider لإصلاح خطأ الشاشة الحمراء في شاشة الـ Profile
        ChangeNotifierProvider(create: (_) => UserProvider()), 
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Perfume Store",
      
        theme: ThemeData(
          // الخلفية العامة للتطبيق (أسود مزرق فخم)
          scaffoldBackgroundColor: const Color(0xFF0F172A), 
          primaryColor: const Color(0xFFD4AF37), // اللون الذهبي الملكي
          
          // تنسيق الهيدر العلوي (AppBar)
          appBarTheme: const AppBarTheme(
            backgroundColor: Color(0xFF0F172A), 
            elevation: 0,
            centerTitle: true,
            titleTextStyle: TextStyle(
                color: Color(0xFFD4AF37), // نصوص ذهبية
                fontSize: 20,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.5),
            iconTheme: IconThemeData(color: Color(0xFFD4AF37)),
          ),

          // تنسيق الأزرار في كامل التطبيق
          elevatedButtonTheme: ElevatedButtonThemeData(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFD4AF37), // أزرار ذهبية
              foregroundColor: const Color(0xFF0F172A), // نصوص سوداء داخل الأزرار
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
            ),
          ),

          // تحسين تنسيق النصوص الافتراضي
          textTheme: const TextTheme(
            bodyMedium: TextStyle(color: Colors.white), // نصوص بيضاء على الخلفية السوداء
          ),
        ),
        
        // الشاشة الرئيسية التي تحتوي على السلايدر وشريط التنقل
        home: const HomeScreen(), 
      ),
    );
  }
}