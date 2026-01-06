import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: RichText(
                text: TextSpan(
                  text: 'Good Afternoon, \n',
                  style: GoogleFonts.epilogue(
                    fontSize: 26,
                    fontWeight: FontWeight.w400,
                    color: Colors.grey[800],
                  ),
                  children: <TextSpan>[
                    TextSpan(
                      text: 'Sarina !',
                      style: GoogleFonts.epilogue(
                        fontSize: 26,
                        fontWeight: FontWeight.w600,
                        color: Colors.grey[900],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(height: 30),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Text(
                'How are you feeling today?',
                style: GoogleFonts.epilogue(
                  fontSize: 16,
                  fontWeight: FontWeight.w400,
                  color: Color(0xFF371B34),
                ),
              ),
            ),
            SizedBox(height: 15),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  SizedBox(width: 25),
                  buildExpressios(
                    "Happy",
                    "assets/images/happy.png",
                    Color.fromRGBO(239, 93, 168, 1.0),
                  ),
                  buildExpressios(
                    "Calm",
                    "assets/images/calm.png",
                    Color.fromRGBO(174, 175, 247, 1.0),
                  ),
                  buildExpressios(
                    "Manic",
                    "assets/images/relax.png",
                    Color.fromRGBO(160, 227, 226, 1.0),
                  ),
                  buildExpressios(
                    "Angry",
                    "assets/images/angry.png",
                    Color.fromRGBO(240, 158, 84, 1.0),
                  ),
                  buildExpressios(
                    "Confused",
                    "assets/images/angry.png",
                    Color.fromRGBO(195, 242, 166, 1.0),
                  ),
                ],
              ),
            ),
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 25.0),
              child: Column(
                children: [
                  Container(
                    width: double.infinity,
                    height: 150,
                    padding: EdgeInsets.symmetric(
                      horizontal: 25.0,
                      vertical: 15,
                    ),
                    decoration: BoxDecoration(
                      color: Color(0xFFFEF3E7),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Stack(
                      children: [
                        Align(
                          alignment: Alignment.centerRight,
                          child: Image.asset(
                            'assets/images/session_banner_bg.png',
                            width: 85,
                            height: 70,
                            fit: BoxFit.contain,
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "1 on 1 Sessions",
                              style: GoogleFonts.epilogue(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: Color(0xFF573926),
                              ),
                            ),
                            Text(
                              "Let's open up to the things that\nmatter the most",
                              style: GoogleFonts.epilogue(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: Color(0xFF573926),
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 7.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "Book Now",
                                    style: GoogleFonts.epilogue(
                                      fontSize: 22,
                                      fontWeight: FontWeight.w800,
                                      color: Color(0xFFFE8235),
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Icon(
                                    Icons.calendar_month_outlined,
                                    size: 22,
                                    color: Color(0xFFFE8235),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 25),
                  Row(
                    children: [
                      Expanded(
                        child: Container(
                          height: 65,
                          padding: EdgeInsets.symmetric(
                            horizontal: 25,
                            vertical: 0,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFFF4F4F4),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                'assets/icons/journal.png',
                                width: 25,
                                height: 25,
                              ),
                              SizedBox(width: 15),
                              Text(
                                "Journal",
                                style: GoogleFonts.epilogue(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      SizedBox(width: 15.0),
                      Expanded(
                        child: Container(
                          height: 65,
                          padding: EdgeInsets.symmetric(
                            horizontal: 25,
                            vertical: 0,
                          ),
                          decoration: BoxDecoration(
                            color: Color(0xFFF4F4F4),
                            borderRadius: BorderRadius.circular(18),
                          ),
                          child: Row(
                            children: [
                              Image.asset(
                                'assets/icons/library.png',
                                width: 25,
                                height: 25,
                              ),
                              SizedBox(width: 15),
                              Text(
                                "Library",
                                style: GoogleFonts.epilogue(
                                  fontSize: 14,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 15),
                  Container(
                    width: double.infinity,
                    padding: EdgeInsets.symmetric(horizontal: 25, vertical: 25),
                    decoration: BoxDecoration(
                      color: Color(0xFFF4F4F4),
                      borderRadius: BorderRadius.circular(18),
                    ),
                    child: Stack(
                      children: [
                        Align(
                          alignment: Alignment.centerRight,
                          child: Padding(
                            padding: const EdgeInsets.only(top: 7.0),
                            child: Image.asset(
                              'assets/icons/quote-left.png',
                              width: 24,
                              height: 20,
                            ),
                          ),
                        ),
                        SizedBox(width: 15),
                        Text(
                          "“It is better to conquer yourself than \nto win a thousand battles”",
                          style: GoogleFonts.epilogue(
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF707070),
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: 25),
                  Container(
                    width: double.infinity,
                    height: 150,
                    margin: EdgeInsets.only(bottom: 25),
                    padding: EdgeInsets.symmetric(
                      horizontal: 25.0,
                      vertical: 15,
                    ),
                    decoration: BoxDecoration(
                      color: Color(0xFF55A06F),
                      borderRadius: BorderRadius.circular(25),
                    ),
                    child: Stack(
                      children: [
                        Align(
                          alignment: Alignment.centerRight,
                          child: Image.asset(
                            'assets/icons/meditation.png',
                            width: 85,
                            height: 70,
                            fit: BoxFit.contain,
                          ),
                        ),
                        Column(
                          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Plan Expired",
                              style: GoogleFonts.epilogue(
                                fontSize: 22,
                                fontWeight: FontWeight.w800,
                                color: Colors.white,
                              ),
                            ),
                            Text(
                              "Get back chat access and \nsession credits",
                              style: GoogleFonts.epilogue(
                                fontSize: 12,
                                fontWeight: FontWeight.w400,
                                color: Colors.white,
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.only(top: 7.0),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    "Buy More",
                                    style: GoogleFonts.epilogue(
                                      fontSize: 16,
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                    ),
                                  ),
                                  SizedBox(width: 10),
                                  Icon(
                                    Icons.arrow_forward_rounded,
                                    size: 22,
                                    weight: 100,
                                    color: Colors.white,
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  buildExpressios(String expression, String image, Color bgColor) {
    return Padding(
      padding: const EdgeInsets.only(right: 25.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            width: 62,
            height: 65,
            padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Image.asset(image),
          ),
          SizedBox(height: 7),
          Text(
            expression,
            style: GoogleFonts.epilogue(
              fontSize: 13,
              fontWeight: FontWeight.w400,
              color: Color(0xFF828282),
            ),
          ),
        ],
      ),
    );
  }
}
