import 'package:flutter/material.dart';
import 'package:travolta_nti/widget/custom_item.dart';

// ignore: must_be_immutable
class HomePage extends StatelessWidget {
  new({super.key});

  List<ItemDestination> items = [
    ItemDestination(
      image: "assets/images/cairo.jpg",
      nameCity: "Cairo",
      nameCountry: 'Egypt',
    ),
    ItemDestination(
      image: "assets/images/Lisbon.jpg",
      nameCity: "Lisbon",
      nameCountry: 'Portugal',
    ),
    ItemDestination(
      image: "assets/images/Kyoto.jpg",
      nameCity: "Kyoto",
      nameCountry: 'Japan',
    ),
  ];

  List<ItemtopExoirience> itemsEx = [
    ItemtopExoirience(
      image: 'assets/images/redsea.jpg',
      title: 'Red Sea diving',
      rate: '4.8',
      salary: '650',
    ),
    ItemtopExoirience(
      image: 'assets/images/luxour.jpg',
      title: 'Luxor balloon ride',
      rate: '4.9',
      salary: '1100',
    ),
    ItemtopExoirience(
      image: 'assets/images/siwa.jpg',
      title: 'Siwa salt lakes',
      rate: '4.5',
      salary: '1500',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xffFFFFFF),
      appBar: AppBar(
        backgroundColor: Color(0xffFF3951),
        scrolledUnderElevation: 0,
        automaticallyImplyLeading: false,
        titleSpacing: 20,
        title: Row(
          children: [
            Container(
              height: 50,
              width: 50,
              decoration: BoxDecoration(
                // color: Color(0xffFFF0F1),
                image: DecorationImage(
                  image: AssetImage('assets/images/logo.png'),
                ),
                borderRadius: BorderRadius.circular(50),
              ),
            ),
            SizedBox(width: 8),
            SizedBox(
              width: 150,
              child: Image.asset('assets/images/icon-name.png'),
            ),
          ],
        ),
        actions: [
          Container(
            padding: EdgeInsets.all(5),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(50),
              border: Border.all(color: Colors.white),
            ),
            margin: EdgeInsets.only(right: 20),
            child: Image.asset(
              'assets/icons/notfication-icon.png',
              color: Colors.white,
            ),
          ),
        ],
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.0),
        child: ListView(
          children: [
            SizedBox(height: 10),
            Text(
              'THE TRAVEL EDIT',
              style: TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 14,
                color: Color(0xffFF3951),
              ),
            ),
            Text(
              'Find your next',
              style: TextStyle(
                color: Color(0xff222227),
                fontSize: 42,
                fontWeight: FontWeight.bold,
                height: 1,
              ),
            ),

            Text.rich(
              TextSpan(
                children: [
                  TextSpan(
                    text: 'favorite',
                    style: TextStyle(
                      color: Color(0xff222227),
                      fontSize: 42,
                      fontWeight: FontWeight.bold,
                      height: 1,
                    ),
                  ),

                  TextSpan(
                    children: [
                      TextSpan(
                        text: ' place.',
                        style: TextStyle(
                          fontSize: 42,
                          color: Color(0xffFF3951),
                          fontWeight: FontWeight.bold,
                          height: 1,
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            SizedBox(height: 8),

            Text(
              'Discover places worth the trip.',
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.normal,
                color: Color(0xff6B6B70),
              ),
            ),
            SizedBox(height: 8),

            TextField(
              decoration: InputDecoration(
                fillColor: Color(0xffF3F3F3),
                filled: true,
                hint: Text(
                  'Where do you want to go?',
                  style: TextStyle(
                    color: Color(0xff6B6B70),
                    fontSize: 14,
                    fontWeight: FontWeight.w300,
                  ),
                ),
                prefixIcon: Icon(Icons.search),
                suffixIcon: Container(
                  margin: EdgeInsets.symmetric(horizontal: 6, vertical: 9),
                  decoration: BoxDecoration(
                    color: Color(0xffFF3951),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Image.asset("assets/icons/Right-icon.png"),
                ),
                enabledBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(20),
                ),
                disabledBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(20),
                ),
                focusedBorder: OutlineInputBorder(
                  borderSide: BorderSide.none,
                  borderRadius: BorderRadius.circular(20),
                ),
              ),
            ),

            SizedBox(height: 16),
            Text(
              "Featured getaway",
              style: TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
                color: Color(0xff222227),
              ),
            ),
            SizedBox(height: 10),

            Stack(
              children: [
                Container(
                  height: 220,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    image: DecorationImage(
                      image: AssetImage("assets/images/cover.jpeg"),
                      fit: BoxFit.cover,
                    ),
                    borderRadius: BorderRadius.circular(20),
                  ),
                ),
                Positioned(
                  left: 14,
                  top: 14,
                  child: Container(
                    padding: EdgeInsets.symmetric(horizontal: 9, vertical: 6),
                    decoration: BoxDecoration(
                      color: Color(0xffFFFFFF),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    child: Text(
                      'EDITOR’S PICK',
                      style: TextStyle(
                        color: Color(0xff222227),
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),

                Positioned(
                  right: 14,
                  top: 14,
                  child: Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Color(0xffFFFFFF),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Image.asset('assets/icons/Saved-icon.png'),
                  ),
                ),

                Positioned(
                  bottom: 30,
                  left: 14,
                  child: Text(
                    "Cappadocia",
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight: FontWeight.bold,
                      color: Color(0xffFFFFFF),
                    ),
                  ),
                ),
                Positioned(
                  bottom: 14,
                  left: 14,
                  child: Row(
                    children: [
                      Image.asset('assets/icons/Pin-icon.png'),
                      SizedBox(width: 5),
                      Text(
                        "Türkiye",
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: .w400,
                          color: Color(0xffFFFFFF),
                        ),
                      ),
                    ],
                  ),
                ),
                Positioned(
                  right: 14,
                  bottom: 14,
                  child: Container(
                    padding: EdgeInsets.all(5),
                    decoration: BoxDecoration(
                      color: Color(0xffFFFFFF),
                      borderRadius: BorderRadius.circular(50),
                    ),
                    child: Image.asset('assets/icons/Up-icon.png'),
                  ),
                ),
              ],
            ),
            SizedBox(height: 16),

            TitleSection(title: 'Trending now'),
            SizedBox(height: 10),

            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: items.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(right: 16),
                    child: items[index],
                  );
                },
              ),
            ),
            SizedBox(height: 10),

            TitleSection(title: 'Top Experiences'),
            SizedBox(height: 10),

            SizedBox(
              height: 200,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: itemsEx.length,
                itemBuilder: (context, index) {
                  return Padding(
                    padding: EdgeInsets.only(right: 16),
                    child: itemsEx[index],
                  );
                },
              ),
            ),
          ],
        ),
      ),

      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        backgroundColor: Color(0xffE1E1E1),
        selectedItemColor: Color(0xffFF3951),

        items: [
          BottomNavigationBarItem(
            icon: Image.asset("assets/icons/home_icon.png"),
            label: "Home",
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/icons/cart_icon.png"),
            label: "Explore",
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/icons/favorite_icon.png"),
            label: "favorite",
          ),
          BottomNavigationBarItem(
            icon: Image.asset("assets/icons/profile_icon.png"),
            label: "Profile",
          ),
        ],
      ),
    );
  }
}
