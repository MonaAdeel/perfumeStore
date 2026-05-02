import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/user_provider.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // جلب بيانات المستخدم من البروفايدر
    final userProvider = Provider.of<UserProvider>(context);
    final user = userProvider.user; // نفترض أن هناك كائن مستخدم

    return Scaffold(
      backgroundColor: const Color(0xFF0F172A), // خلفية سوداء فخمة
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 50),
              // 1. الصورة الشخصية (الأفتار)
              const CircleAvatar(
                radius: 70,
                backgroundColor: Color(0xFFD4AF37), // ذهبي ملكي
                child: CircleAvatar(
                  radius: 66,
                  // ✅ يمكنك استبدالها بصورة حقيقية لاحقاً
                  backgroundImage:
                      AssetImage('assets/images/profile_avatar.jpg'),
                  // إذا لم تكن هناك صورة، استخدم أيقونة
                  // child: Icon(Icons.person, size: 80, color: Color(0xFF0F172A)),
                ),
              ),
              const SizedBox(height: 25),
              // 2. اسم المستخدم (بنمط الأثاث)
              Text(
                user?.name ??
                    "Perfume Connoisseur", // اسم افتراضي إذا لم يوجد مستخدم
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.2,
                ),
              ),
              const SizedBox(height: 8),
              // 3. الإيميل (بنمط الأثاث وبخط أصغر)
              Text(
                user?.email ?? "info@perfumeadel.com",
                style: const TextStyle(
                  color: Color(0xFFD4AF37), // ذهبي ملكي
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                ),
              ),
              const SizedBox(height: 40),

              // 4. قائمة الخيارات (بنفس نمط الصورة)
              Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: Colors.black.withOpacity(0.3),
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Column(
                  children: [
                    _buildProfileItem(
                      icon: Icons.favorite_border,
                      title: "My Favorite Scents",
                      trailing: "50 Scents",
                    ),
                    const Divider(color: Colors.grey, height: 1),
                    _buildProfileItem(
                      icon: Icons.shopping_bag_outlined,
                      title: "My Fragrance Bag",
                      trailing: "3 Items",
                    ),
                    const Divider(color: Colors.grey, height: 1),
                    _buildProfileItem(
                      icon: Icons.monetization_on_outlined,
                      title: "Total Perfume Points",
                      trailing: "250 Points",
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 50),
              // ✅ يمكنكِ إضافة أزرار أخرى مثل "تعديل الملف" أو "تسجيل الخروج" هنا
            ],
          ),
        ),
      ),
    );
  }

  // ودجت مساعد لبناء عناصر القائمة بنمط الأثاث
  Widget _buildProfileItem(
      {required IconData icon,
      required String title,
      required String trailing}) {
    return ListTile(
      leading:
          Icon(icon, color: const Color(0xFFD4AF37), size: 28), // أيقونة ذهبية
      title: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 17,
          fontWeight: FontWeight.w500,
        ),
      ),
      trailing: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            trailing,
            style: const TextStyle(
              color: Colors.grey,
              fontSize: 14,
            ),
          ),
          const SizedBox(width: 8),
          const Icon(Icons.arrow_forward_ios, color: Colors.grey, size: 16),
        ],
      ),
    );
  }
}
