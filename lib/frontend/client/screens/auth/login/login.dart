import 'package:flutter/services.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';
import 'package:shop_aura/frontend/theme/app_colors.dart';
import 'package:shop_aura/frontend/client/screens/widgets/auth/auth_text_field.dart';
import 'package:shop_aura/frontend/client/screens/widgets/auth/button.dart';
import 'package:shop_aura/frontend/client/screens/auth/register/register.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shop_aura/frontend/services/authService.dart';
import 'package:shop_aura/frontend/client/screens/auth/password/forgot_password.dart';
import 'package:shop_aura/main.dart';
import 'package:shop_aura/frontend/admin/dashboard.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPage();
}
class _LoginPage extends State<LoginPage>{
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _rememberMe = false;
   bool _isLoading = false;
Future<void> _handleLogin() async {
  if (!_formKey.currentState!.validate()) return;

  setState(() {
    _isLoading = true;
  });

  try {
    final success = await Authservice.instance.login(
      email: _emailController.text.trim(),
      password: _passwordController.text,
    );

    if (!mounted) return;

    if (success) {
      final prefs = await SharedPreferences.getInstance();
      final role = prefs.getString("user_role");

if (role == "admin") {
  if (!mounted) return;

  Navigator.pushAndRemoveUntil(
    context,
    MaterialPageRoute(
      builder: (_) => const AdminApp(),
    ),
    (route) => false,
  );

  return;
}
      if(!context.mounted) return;
      Navigator.of(context).pushAndRemoveUntil(
        MaterialPageRoute(
          builder: (_) => const ShopAuraApp(),
        ),
        (route) => false,
      );
    }
  } catch (e) {
    if (!mounted) return;

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          e.toString().replaceFirst('Exception: ', ''),
        ),
      ),
    );
  } finally {
    if (mounted) {
      setState(() {
        _isLoading = false;
      });
    }
  }
}
  @override
  Widget build(BuildContext context){

    return PopScope(
      onPopInvokedWithResult: (didPop, result){
        FocusManager.instance.primaryFocus?.unfocus();
      } ,
      child:GestureDetector(
        onTap: (){
          FocusManager.instance.primaryFocus?.unfocus();
        },
    child:Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: AppColors.background,
      body: SafeArea(
      child:Center(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(vertical: 20,horizontal: 10),
          child: ConstrainedBox(
            constraints: BoxConstraints(maxWidth: 450),
            child: Column(
              children: [
                Container(
                  width: double.infinity,
                  padding: EdgeInsets.all(24),
                  decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(20),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.3),
                        offset: const Offset(0, 12),
                        blurRadius: 40
                      )
                    ],
                  ),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "Welcome Back",
                          style: TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                            color: AppColors.primary
                          ),
                        ),
                        SizedBox(height: 10,),
                        Text(
                          "Login to continue shopping",
                          style: TextStyle(
                            color: Colors.grey.shade600
                          ),
                        ),
                        SizedBox(height: 15,),
                        AuthTextField(
                          hint: "Email Address",
                          icon:Icons.mail_outline,
                          controller: _emailController,
                          keyboardType: TextInputType.emailAddress,
                          inputFormatters: [
                            FilteringTextInputFormatter.allow(
                              RegExp(r'[a-zA-z]')
                            )
                          ],
                          validator: (v){
                            if(v == null || v.isEmpty) return "Email is required";
                            if(!v.contains('@')) return 'Enter Valid Email';
                            return null;
                          },
                        ),
                        SizedBox(height: 15,),
                        AuthTextField(
                          hint: "Password",
                          icon:Icons.lock_outline,
                          controller: _passwordController,
                          isPassword: true,
                          validator: (v){
                            if(v == null || v.isEmpty) return "password is required";
                            return null;
                          },
                        ),

                      const SizedBox(height: 10,),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          GestureDetector(
                            onTap: ()=> setState(() => _rememberMe = !_rememberMe),
                            child: Row(
                              children: [
                                Checkbox(
                                  value: _rememberMe,
                                  activeColor: AppColors.primary,
                                  visualDensity: VisualDensity.compact,
                                  materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                  onChanged: (v)=> setState(()=> _rememberMe = v ?? false),
                                ),
                                Text(
                                  "Remember Me",
                                  style: TextStyle(
                                    color: Colors.black,
                                    fontSize: 13
                                  ),
                                )
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: ()=> Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => ForgotPasswordScreen())),
                              style: TextButton.styleFrom(
                                splashFactory: NoSplash.splashFactory,
                                overlayColor: Colors.transparent
                              ),
                              child: Text(
                              "Forgot Password?",
                              style: TextStyle(
                                color: AppColors.primary,
                                fontWeight: FontWeight.w600,
                                fontSize: 15
                              ),
                              ),
                          ),
                        ],
                      ),
                      SizedBox(height: 10,),
                      GradientButton(
                            label: "Sign In",
                            isLoading: _isLoading,
                            onPressed: _handleLogin,
                          ),
                          SizedBox(height: 10,),
                          SizedBox(height: 15),
                              Row(
                                children: [
                                  const Expanded(
                                    child: Divider(color: Colors.grey),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 12,
                                    ),
                                    child: Text(
                                      "OR",
                                      style: TextStyle(
                                        fontSize: 13,
                                        fontWeight: FontWeight.bold,
                                        color: AppColors.primary,
                                      ),
                                    ),
                                  ),
                                  const Expanded(
                                    child: Divider(color: Colors.grey),
                                  ),
                                ],
                              ),
                              SizedBox(height: 15,),
                              SizedBox(
                                width: double.infinity,
                                height: 50,
                                child: OutlinedButton.icon(
                                  onPressed: () {},
                                  icon: SvgPicture.asset(
                                    'assets/google/google.svg',
                                    width: 22,
                                    height: 22,
                                  ),
                                  label: const Text(
                                    "Continue with Google",
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  style: OutlinedButton.styleFrom(
                                    backgroundColor: Colors.white,
                                    side: BorderSide(
                                      color: Colors.grey.shade300,
                                    ),
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(14),
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: 10,),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                "Don't have an account?",
                                style: TextStyle(color: Colors.grey.shade800),
                              ),
                              TextButton(
                                onPressed: () => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_)=> RegisterPage()),),
                                style: TextButton.styleFrom(
                                  splashFactory: NoSplash.splashFactory,
                                  overlayColor: Colors.transparent
                                ),
                                child: Text(
                                  "Sign Up",
                                  style: TextStyle(
                                    color: AppColors.primary,
                                    fontWeight: FontWeight.w700
                                  ),
                                ),
                              )
                            ],
                          )
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        )
        ),
      )
    )
    )
    );
  }
}