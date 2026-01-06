import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:med/screens/community.dart';
import 'package:med/screens/home_screen.dart';
import 'package:med/screens/sessions.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  double indicatorPosition = 45;
  int currentIndex = 0;
  List<Widget> pages = [HomeScreen(), Sessions(), Container(), Community()];

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        SystemNavigator.pop();
        return false;
      },
      child: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                height: 100,
                color: Colors.white,
                padding: EdgeInsets.only(left: 20,right: 20,top: 20,bottom: 10.0,),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Container(
                      width: 60,
                      height: 60,
                      padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: Color.fromARGB(47, 240, 158, 84),
                        shape: BoxShape.circle,
                      ),
                      child: Container(
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          image: DecorationImage(
                            image: AssetImage('assets/images/profile.png'),
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Spacer(),
                    SizedBox(
                      width: 42,
                      height: 45,
                      child: Stack(
                        children: [
                          Align(
                            alignment: Alignment.center,
                            child: Image.asset(
                              'assets/icons/notification.png',
                              width: 28,
                              height: 28,
                            ),
                          ),
                          Positioned(
                            top: 0,
                            right: 0,
                            child: Container(
                              padding: EdgeInsets.all(7),
                              decoration: BoxDecoration(
                                color: Color(0xFFFE8235),
                                shape: BoxShape.circle,
                              ),
                              child: Center(
                                child: Text(
                                  "3",
                                  style: GoogleFonts.epilogue(
                                    fontSize: 12,
                                    fontWeight: FontWeight.w600,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Expanded(child: pages[currentIndex]),
            ],
          ),
        ),
        floatingActionButton: currentIndex == 3
            ? FloatingActionButton(
                onPressed: () {},
                backgroundColor: Color(0xFFFE8235),
                elevation: 5,
                shape: CircleBorder(),
                child: Icon(Icons.edit_outlined, color: Colors.white, size: 28),
              )
            : null,
        bottomNavigationBar: SafeArea(
          child: Container(
            height: 85,
            width: double.infinity,
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.08),
                  offset: Offset(0, -2),
                  blurRadius: 8,
                  spreadRadius: 0,
                ),
              ],
            ),
            child: Stack(
              children: [
                SizedBox(
                  width: double.infinity,
                  height: 8,
                  child: Row(
                    children: [
                      AnimatedContainer(
                        duration: Duration(milliseconds: 200),
                        curve: Curves.linear,
                        width: 13,
                        height: 8,
                        margin: EdgeInsets.only(left: indicatorPosition),
                        decoration: BoxDecoration(
                          color: Color(0xFFFE8235),
                          borderRadius: BorderRadius.vertical(
                            bottom: Radius.circular(25),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Padding(
                  padding: EdgeInsets.symmetric(vertical: 25),
                  child: Row(
                    children: [
                      buildNavItem(0, "assets/icons/home"),
                      buildNavItem(1, "assets/icons/sessions"),
                      buildNavItem(2, "assets/icons/chat"),
                      buildNavItem(3, "assets/icons/community"),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  buildNavItem(int index, String iconPath) {
    return Expanded(
      child: InkWell(
        onTap: () {
          setState(() {
            if (index != 2) {
              currentIndex = index;
              moveIndicator(index);
            }
          });
        },
        child: Image.asset(
          index == currentIndex ? iconPath + "_filled.png" : iconPath + ".png",
          height: 28,
        ),
      ),
    );
  }

  void moveIndicator(int index) {
    double width = MediaQuery.of(context).size.width;
    width = ((width / 4) / 2) - 6;
    setState(() {
      indicatorPosition =
          width + (index * (MediaQuery.of(context).size.width / 4));
    });
  }
}
