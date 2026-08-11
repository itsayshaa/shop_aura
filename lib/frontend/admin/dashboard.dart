import 'package:flutter/material.dart';
import 'package:shop_aura/frontend/admin/screens/coupon/coupon.dart';
import 'package:shop_aura/frontend/admin/screens/staff/staffScreen.dart';
import 'package:shop_aura/frontend/admin/widgets/bottombar.dart';
import 'package:shop_aura/frontend/admin/widgets/drawer.dart';
import 'package:shop_aura/frontend/admin/widgets/income.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';
import 'package:shop_aura/frontend/admin/screens/products/products_screen.dart';
import 'package:shop_aura/frontend/admin/screens/categories/category_screen.dart';
import 'package:shop_aura/frontend/admin/screens/brands/brands_screen.dart';
import 'package:shop_aura/frontend/admin/screens/banners/banners_screen.dart';
import 'package:shop_aura/frontend/admin/screens/orders/admin_orders_screen.dart';
import 'package:shop_aura/frontend/admin/screens/policies/policies_screen.dart';
import 'package:shop_aura/frontend/admin/screens/reviews/reviews_screen.dart';
import 'package:shop_aura/frontend/admin/screens/customers/customers_screen.dart';  
import 'package:shop_aura/frontend/admin/screens/settings/settings_screen.dart';
import 'package:shop_aura/frontend/admin/screens/about/about_screen.dart';
import 'package:shop_aura/frontend/admin/screens/contact/contact_screen.dart';


class AdminApp extends StatelessWidget {
  const AdminApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Admin Panel',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF7F7F9),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF7A1F3D)),
      ),
      home: DashboardScreen(),
    );
  }
}

class DashboardScreen extends StatefulWidget {
  @override
  State<DashboardScreen> createState() => _DashboardScreen();
}

class _DashboardScreen extends State<DashboardScreen> {
  int selectedIndex = 0;
  int _navIndex = 0;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Admin Panel")),
      drawer: AdminDrawer(
        selectedIndex: selectedIndex,
        onItemSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),
      bottomNavigationBar: AdminBottomNav(
        currentIndex: _navIndex,
        onDestinationSelected: (index) {
          setState(() {
            _navIndex = index;
          });
        },
      ),
      body: selectedIndex == 0
          ? SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(15),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Dashboard",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 20,
                          color: AppColors.accent,
                        ),
                      ),

                      SizedBox(height: 5),

                      Text(
                        "Welcome back admin",
                        style: TextStyle(
                          color: AppColors.textDark,
                          fontSize: 15,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      SizedBox(height: 30),

                      DashboardPage(),
                    ],
                  ),
                ),
              ),
            )
          : selectedIndex == 1
          ? const ProductsScreen()
          : selectedIndex == 2
          ? const CategoriesScreen()
          : selectedIndex == 3
          ? const AdminOrdersScreen(initialRefundsFilter: false)
          : selectedIndex == 4
          ? const AdminOrdersScreen(initialRefundsFilter: true)
          : selectedIndex == 5
          ? const BrandsScreen()
          : selectedIndex == 6
          ? const CustomersScreen()
          : selectedIndex ==  7
          ? const StaffListScreen()
          : selectedIndex == 8
          ? const CouponFormScreen()
          : selectedIndex == 9
          ? const AboutScreen()
          : selectedIndex == 10
          ? const ContactScreen()
          : selectedIndex == 11
          ? const BannersScreen()
          : selectedIndex == 12
          ? const ReviewsScreen()
          : selectedIndex == 13
          ? const AdminPolicyListScreen()
          : selectedIndex == 14
          ? const SettingsScreen()
          : const Center(child: Text('Page not found')),
    );
  }
}