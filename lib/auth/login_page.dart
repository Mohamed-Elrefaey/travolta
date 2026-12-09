import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import 'package:travolta_nti/Screens/home_page.dart';
import 'package:travolta_nti/auth/register_page.dart';
import 'package:travolta_nti/widget/custom_item.dart';

class LoginPage extends StatefulWidget {
  const new({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  bool isChecked = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.0),
            child: Column(
              children: [
                SizedBox(height: 60),

                Image.asset("assets/images/logo.png"),
                SizedBox(height: 25),

                Text(
                  "Welcome back",
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: .w800,
                    color: Color(0xff333333),
                  ),
                ),
                Text(
                  "sign in to access your account",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: .w300,
                    color: Color(0xff252525),
                  ),
                ),

                SizedBox(height: 80),

                CustomTextField(
                  hint: 'Enter your email',
                  icon: 'assets/icons/email-icon.png',
                ),
                SizedBox(height: 12),

                CustomTextField(
                  hint: 'Password',
                  icon: 'assets/icons/pass-icon.png',
                ),
                SizedBox(height: 14),

                Row(
                  children: [
                    SizedBox(width: 12),
                    SizedBox(
                      height: 12,
                      width: 12,
                      child: Checkbox(
                        value: isChecked,
                        onChanged: (value) {
                          setState(() {
                            isChecked = value!;
                          });
                        },
                        side: BorderSide(color: Color(0xffCBCBCB), width: 1),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(3),
                        ),
                        visualDensity: VisualDensity.compact,
                        checkColor: Colors.white,
                        activeColor: Color(0xffFF3951),
                      ),
                    ),
                    SizedBox(width: 10),
                    Text(
                      'Remember me',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: .w400,
                        color: Color(0xff000000),
                      ),
                    ),
                    Spacer(),
                    Text(
                      'Forget password ?',
                      style: TextStyle(
                        fontSize: 9,
                        fontWeight: .w400,
                        color: Color(0xffFF3951),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.0),
          child: Column(
            mainAxisSize: .min,
            children: [
              CustomButton(
                onTap: () {
                  Navigator.of(
                    context,
                  ).push(MaterialPageRoute(builder: (context) => HomePage()));
                },
              ),
              SizedBox(height: 16),

              Text.rich(
                TextSpan(
                  children: [
                    TextSpan(
                      text: "New member? ",
                      style: TextStyle(
                        color: Color(0xff000000),
                        fontSize: 13,
                        fontWeight: .w400,
                      ),
                    ),

                    TextSpan(
                      text: "Register now",
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xffFF3951),
                        fontWeight: FontWeight.w500,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.of(context).push(
                            MaterialPageRoute(
                              builder: (context) => RegisterPage(),
                            ),
                          );
                        },
                    ),
                  ],
                ),
              ),

              SizedBox(height: 38),
            ],
          ),
        ),
      ),
    );
  }
}
