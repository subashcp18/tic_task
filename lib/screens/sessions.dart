import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Sessions extends StatefulWidget {
  const Sessions({super.key});

  @override
  State<Sessions> createState() => _SessionsState();
}

class _SessionsState extends State<Sessions> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 25.0),
        child: Column(
          children: [
            Container(
              width: double.infinity,
              height: 160,
              padding: EdgeInsets.symmetric(horizontal: 25.0, vertical: 15),
              margin: EdgeInsets.only(bottom: 25.0),
              decoration: BoxDecoration(
                color: Color(0xFFFEF3E7),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Stack(
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Upcoming Session",
                        style: GoogleFonts.epilogue(
                          fontSize: 22,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF573926),
                        ),
                      ),
                      Text(
                        "Sahana V. Msc in Clinical Psychology",
                        style: GoogleFonts.epilogue(
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          color: Color(0xFF573926),
                        ),
                      ),
                      Text(
                        "7:30 PM - 8:30 PM",
                        style: GoogleFonts.epilogue(
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: Color(0xFF573926),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(top: 8.0),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Text(
                              "Join Now",
                              style: GoogleFonts.epilogue(
                                fontSize: 16,
                                fontWeight: FontWeight.w700,
                                color: Color(0xFFFE8235),
                              ),
                            ),
                            SizedBox(width: 10),
                            Icon(
                              Icons.play_circle_fill_rounded,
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

            Row(
              children: [
                Text(
                  "All Sessions",
                  style: GoogleFonts.epilogue(
                    fontSize: 18,
                    fontWeight: FontWeight.w400,
                    color: Color(0xFF371B34),
                  ),
                ),
                SizedBox(width: 10.0),
                Image.asset("assets/icons/arrow_down.png", width: 15),
                Spacer(),
                SizedBox(
                  width: 25,
                  height: 47,
                  child: Stack(
                    children: [
                      Align(
                        alignment: Alignment.topCenter,
                        child: GestureDetector(
                          onTap: () {
                            print("UP pressed");
                          },
                          child: Icon(
                            Icons.arrow_drop_up_rounded,
                            size: 35,
                            color: Color(0xFFD6CCC6),
                          ),
                        ),
                      ),
                      Align(
                        alignment: Alignment.bottomCenter,
                        child: GestureDetector(
                          onTap: () {
                            print("DOWN pressed");
                          },
                          child: Icon(
                            Icons.arrow_drop_down_rounded,
                            size: 35,
                            color: Color(0xFFD6CCC6),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  children: [
                    buildCards("user1", true),
                    buildCards("user2", false),
                    buildCards("user3", false),
                    SizedBox(height: 10.0),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  buildCards(String profile, bool booked) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 15.0),
      margin: EdgeInsets.only(bottom: 10.0, top: 5.0),
      decoration: BoxDecoration(
        color: booked ? Color(0xFFFEF3E7) : Color(0xFFF8F6F5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Container(
                width: 50,
                height: 50,
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: Color.fromARGB(47, 240, 158, 84),
                  shape: BoxShape.circle,
                ),
                child: Container(
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    image: DecorationImage(
                      image: AssetImage('assets/images/$profile.png'),
                      fit: BoxFit.cover,
                    ),
                  ),
                ),
              ),
              SizedBox(width: 15.0),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Text(
                    "Sahana V",
                    style: GoogleFonts.epilogue(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF573926),
                    ),
                  ),
                  Text(
                    "Msc in Clinical Psychology",
                    style: GoogleFonts.epilogue(
                      fontSize: 12,
                      fontWeight: FontWeight.w400,
                      color: Color(0xFF573926),
                    ),
                  ),
                ],
              ),
            ],
          ),
          Divider(color: Color(0xFFD9D8D8).withOpacity(0.3), height: 20.0),
          Row(
            children: [
              Icon(
                Icons.calendar_month_outlined,
                size: 20,
                color: Color(0xFFD6CCC6),
              ),
              SizedBox(width: 5.0),
              Text(
                "31st March '22",
                style: GoogleFonts.epilogue(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF573926),
                ),
              ),
              SizedBox(width: 15.0),
              Icon(Icons.access_time_sharp, size: 20, color: Color(0xFFD6CCC6)),
              SizedBox(width: 5.0),
              Text(
                "7:30 PM - 8:30 PM",
                style: GoogleFonts.epilogue(
                  fontSize: 13,
                  fontWeight: FontWeight.w500,
                  color: Color(0xFF573926),
                ),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(top: 15.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Container(
                  width: 130,
                  padding: EdgeInsets.symmetric(
                    horizontal: 15.0,
                    vertical: 10.0,
                  ),
                  decoration: BoxDecoration(
                    color: Color(0xFFFE8235),
                    borderRadius: BorderRadius.circular(10),
                  ),
                  child: Center(
                    child: Text(
                      booked ? "Reschedule" : "Re-book",
                      style: GoogleFonts.epilogue(
                        fontSize: 16,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
                SizedBox(width: 20),
                Text(
                  booked ? "Join Now" : "View Profile",
                  style: GoogleFonts.epilogue(
                    fontSize: 16,
                    fontWeight: FontWeight.w700,
                    color: Color(0xFFFE8235),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
