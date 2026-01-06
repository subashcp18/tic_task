import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Community extends StatefulWidget {
  const Community({super.key});

  @override
  State<Community> createState() => _CommunityState();
}

class _CommunityState extends State<Community> {
  List<String> filters = ["Trending", "Relationship", "Self Care", "Others"];
  int currentFilter = 0;
  List<Map<String,dynamic>> comments = [
    {
      "userProf": "avatar1",
      "userName": "Coal Dingo",
      "command": "",
      "liked": true,
      "likeCount": 2,
      "commandCount": 0,
      "time": "just now",
    },
    {
      "userProf": "avatar2",
      "userName": "Pigeon Car",
      "command": "",
      "liked": false,
      "likeCount": 12,
      "commandCount": 2,
      "time": "3 hrs ago",
    },
    {
      "userProf": "avatar1",
      "userName": "Pigeon Car",
      "command": "",
      "liked": false,
      "likeCount": 12,
      "commandCount": 2,
      "time": "1 hr ago",
    },
    {
      "userProf": "avatar3",
      "userName": "Pigeon Car",
      "command": "",
      "liked": false,
      "likeCount": 12,
      "commandCount": 2,
      "time": "2 min ago",
    },
    {
      "userProf": "avatar4",
      "userName": "Pigeon Car",
      "command": "",
      "liked": false,
      "likeCount": 12,
      "commandCount": 2,
      "time": "3 hrs ago",
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.only(left: 25.0),
              child: Text(
                "Wellness Hub",
                style: GoogleFonts.epilogue(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                  color: Color(0xFF371B34),
                ),
              ),
            ),
            SizedBox(height: 10.0),
            SizedBox(
              height: 42,
              child: ListView.builder(
                itemCount: filters.length,
                scrollDirection: Axis.horizontal,
                padding: const EdgeInsets.all(0),
                itemBuilder: (BuildContext context, int index) {
                  return buildFilters(index);
                },
              ),
            ),
            SizedBox(height: 15.0),
            ListView.builder(
              itemCount: comments.length,
              shrinkWrap: true,
              padding: const EdgeInsets.all(0),
              physics: NeverScrollableScrollPhysics(),
              itemBuilder: (BuildContext context, int index) {
                return buildCommands(
                  comments[index]["userProf"],
                  comments[index]["userName"],
                  comments[index]["command"],
                  comments[index]["liked"],
                  comments[index]["likeCount"],
                  comments[index]["commandCount"],
                  comments[index]["time"],
                );
              },
            ),
          ],
        ),
      ),
    );
  }

  buildCommands(
    String userProfile,
    String userName,
    String command,
    bool liked,
    int likeCount,
    int commandCount,
    String time,
  ) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 25.0, vertical: 0.0),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: 50,
                height: 50,
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  color: Color.fromARGB(47, 240, 158, 84),
                  shape: BoxShape.circle,
                  image: DecorationImage(
                    image: AssetImage('assets/images/$userProfile.png'),
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              SizedBox(width: 15.0),
              Expanded(
                child: Column(
                  children: [
                    Row(
                      children: [
                        Text(
                          userName,
                          style: GoogleFonts.epilogue(
                            fontSize: 14,
                            fontWeight: FontWeight.w500,
                            color: Color(0xFF371B34),
                          ),
                        ),
                        Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 10.0),
                          child: Icon(
                            Icons.circle,
                            size: 5,
                            color: Color(0xFF707070),
                          ),
                        ),
                        Text(
                          time,
                          style: GoogleFonts.epilogue(
                            fontSize: 12,
                            fontWeight: FontWeight.w400,
                            color: Color(0xFF707070),
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 10.0),
                    Text(
                      'Is there a therapy which can cure crossdressing & bdsm compulsion?',
                      style: GoogleFonts.epilogue(
                        fontSize: 13,
                        fontWeight: FontWeight.w400,
                        color: Color(0xFF573926),
                      ),
                      overflow: TextOverflow.clip,
                    ),
                    SizedBox(height: 20.0),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Image.asset(
                          "assets/icons/like.png",
                          width: 18,
                          color: liked ? Color(0xFFFE8235) : null,
                        ),
                        SizedBox(width: 10.0),
                        SizedBox(
                          width: 50,
                          child: Text(
                            likeCount.toString(),
                            style: GoogleFonts.epilogue(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF707070),
                            ),
                          ),
                        ),
                        Image.asset("assets/icons/chat.png", width: 18),
                        SizedBox(width: 10.0),
                        SizedBox(
                          width: 50,
                          child: Text(
                            commandCount.toString(),
                            style: GoogleFonts.epilogue(
                              fontSize: 13,
                              fontWeight: FontWeight.w400,
                              color: Color(0xFF707070),
                            ),
                          ),
                        ),
                        Spacer(),
                        Image.asset("assets/icons/share.png", width: 22),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
          Divider(color: Color(0xFFD9D8D8).withOpacity(0.3), height: 30.0),
        ],
      ),
    );
  }

  buildFilters(int index) {
    double left = index == 0 ? 25.0 : 0;
    return GestureDetector(
      onTap: () {
        setState(() {
          currentFilter = index;
        });
      },
      child: AnimatedContainer(
        duration: Duration(milliseconds: 300),
        curve: Curves.linear,
        padding: EdgeInsets.symmetric(horizontal: 15.0, vertical: 10.0),
        margin: EdgeInsets.only(right: 10.0, left: left),
        decoration: BoxDecoration(
          color: currentFilter == index ? Color(0xFFFE8235) : Color(0xFFF4F2F1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Center(
          child: Text(
            filters[index],
            style: GoogleFonts.epilogue(
              fontSize: 14,
              fontWeight: FontWeight.w600,
              color: currentFilter == index ? Colors.white : Color(0xFF8A8A8A),
            ),
          ),
        ),
      ),
    );
  }
}
