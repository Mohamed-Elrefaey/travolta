import 'package:flutter/material.dart';

class CustomTextField extends StatelessWidget {
  const new({super.key, required this.hint, required this.icon});

  final String hint;
  final String icon;

  @override
  Widget build(BuildContext context) {
    return TextField(
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: TextStyle(color: Color(0xFF858585), fontSize: 18),
        suffixIcon: Image.asset(icon),
        filled: true,
        fillColor: Color(0xFFF3F3F3),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(16),
          borderSide: BorderSide.none,
        ),
        contentPadding: EdgeInsets.symmetric(horizontal: 12, vertical: 20),
      ),
    );
  }
}

class CustomButton extends StatelessWidget {
  const new({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 68,
      width: double.infinity,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xffFF3951),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        onPressed: onTap,
        child: Text(
          "Next",
          style: TextStyle(
            fontSize: 20,
            fontWeight: .w600,
            color: Color(0xffFFFFFF),
          ),
        ),
      ),
    );
  }
}

class ItemDestination extends StatelessWidget {
  const new({
    super.key,
    required this.image,
    required this.nameCity,
    required this.nameCountry,
  });

  final String image;
  final String nameCity;
  final String nameCountry;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 140,
            width: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SizedBox(height: 8),
          Row(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    nameCity,
                    style: TextStyle(
                      color: Color(0xff222227),
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    nameCountry,
                    style: TextStyle(
                      color: Color(0xff6B6B70),
                      fontSize: 14,
                      fontWeight: FontWeight.w300,
                    ),
                  ),
                ],
              ),
              Spacer(),
              Image.asset("assets/icons/Up-icon.png", color: Color(0xffFF3951)),
            ],
          ),
        ],
      ),
    );
  }
}

// ignore: must_be_immutable
class ItemtopExoirience extends StatelessWidget {
  new({
    super.key,
    required this.image,
    required this.title,
    required this.rate,
    required this.salary,
  });

  String image;
  String title;
  String rate;
  String salary;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 160,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 140,
            width: 160,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              image: DecorationImage(
                image: AssetImage(image),
                fit: BoxFit.cover,
              ),
            ),
          ),

          Text(
            title,
            style: TextStyle(
              color: Color(0xff222227),
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          Row(
            children: [
              Icon(Icons.star, color: Colors.red),
              Text(
                rate,
                style: TextStyle(
                  color: Color(0xff6B6B70),
                  fontSize: 12,
                  fontWeight: FontWeight.w300,
                ),
              ),
              Spacer(),
              Text(
                "EGP ",
                style: TextStyle(
                  color: Color.fromARGB(255, 0, 0, 0),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                salary,
                style: TextStyle(
                  color: Color.fromARGB(255, 0, 0, 0),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(width: 5),
            ],
          ),
        ],
      ),
    );
  }
}

// ignore: must_be_immutable
class TitleSection extends StatelessWidget {
  new({super.key, required this.title});
  String title;
  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: .spaceBetween,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 19,
            fontWeight: .bold,
            color: Color(0xff222227),
          ),
        ),
        Spacer(),
        Text(
          "See all",
          style: TextStyle(
            fontSize: 12,
            fontWeight: .normal,
            color: Color(0xffFF3951),
          ),
        ),
        Image.asset("assets/icons/Right-icon.png", color: Color(0xffFF3951)),
      ],
    );
  }
}
