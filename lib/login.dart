import 'package:flutter/material.dart';
// import 'package:flutter/services.dart';
// import 'package:food_app/home.dart';
import 'package:food_app/main_layout.dart';
// import 'theme/theme.dart';

class Login extends StatelessWidget {
  const Login({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // backgroundColor: ,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 24),
          child: Column(
            children: [
              // Later
              Align(
                alignment: Alignment.topRight,
                child: Text(
                  'Later',
                  // style: AppTheme.actionText,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            
              const Spacer(flex: 4),
            
              // Main Text
              Text(
                'Help your path to health goals with happiness',
                textAlign: TextAlign.center,
                // style: AppTheme.headline,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 26,
                  fontWeight: FontWeight.w800,
                ),
              ),
            
              const SizedBox(height: 32),
            
              // Login Button
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => MainLayout()),
                  );
                },
                child: Text(
                  'Login',
                  // style: AppTheme.buttonText,
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            
              const SizedBox(height: 16),
            
              // Create Account
              Text(
                'Create New Account',
                // style: AppTheme.linkText,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
