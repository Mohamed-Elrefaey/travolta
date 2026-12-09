// ignore: duplicate_ignore
// ignore: file_names
// ignore_for_file: file_names

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:travolta_nti/widget/custom_item.dart';
import 'package:travolta_nti/Screens/home_page.dart';

class RegisterPage extends StatefulWidget {
  const new({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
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
                SizedBox(height: 27),

                Text(
                  "Get Started",
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: .w800,
                    color: Color(0xff333333),
                  ),
                ),
                Text(
                  "by creating a free account.",
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: .w300,
                    color: Color(0xff252525),
                  ),
                ),

                SizedBox(height: 45),

                CustomTextField(
                  hint: 'Full Name',
                  icon: 'assets/icons/user-icon.png',
                ),
                SizedBox(height: 10),

                CustomTextField(
                  hint: 'Valid email',
                  icon: 'assets/icons/email-icon.png',
                ),
                SizedBox(height: 10),

                CustomTextField(
                  hint: 'Phone Number',
                  icon: 'assets/icons/phone-icon.png',
                ),
                SizedBox(height: 10),

                CustomTextField(
                  hint: 'Strong Password',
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

                    Expanded(
                      child: Text.rich(
                        TextSpan(
                          children: [
                            TextSpan(
                              text: "By checking the box you agree to our ",
                              style: TextStyle(
                                color: Color(0xff000000),
                                fontSize: 9,
                                fontWeight: .w400,
                              ),
                            ),
                            TextSpan(
                              text: "Terms",
                              style: TextStyle(
                                color: Color(0xffFF3951),
                                fontSize: 9,
                                fontWeight: .w400,
                              ),
                            ),
                            TextSpan(
                              text: " and ",
                              style: TextStyle(
                                color: Color(0xff000000),
                                fontSize: 9,
                                fontWeight: .w400,
                              ),
                            ),
                            TextSpan(
                              text: "Conditions",
                              style: TextStyle(
                                color: Color(0xffFF3951),
                                fontSize: 9,
                                fontWeight: .w400,
                              ),
                            ),
                          ],
                        ),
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
                      text: "Already a member? ",
                      style: TextStyle(
                        color: Color(0xff000000),
                        fontSize: 13,
                        fontWeight: .w500,
                      ),
                    ),

                    TextSpan(
                      text: "log in",
                      style: TextStyle(
                        fontSize: 13,
                        color: Color(0xffFF3951),
                        fontWeight: .w500,
                      ),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.of(context).pop();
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
