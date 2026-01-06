import 'package:flutter/material.dart';
import 'package:flutter_flip_card/flutter_flip_card.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:med/home.dart';
import 'package:med/widgets/text_field.dart';

class Auth extends StatefulWidget {
  const Auth({super.key});

  @override
  State<Auth> createState() => _LoginState();
}

class _LoginState extends State<Auth> {
  final controller = FlipCardController();
  bool isSignUP = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      resizeToAvoidBottomInset: true,
      body: Stack(
        children: [
          Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/bg1.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          Container(
            width: double.infinity,
            height: MediaQuery.of(context).size.height,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage("assets/images/bg2.png"),
                fit: BoxFit.cover,
              ),
            ),
          ),
          SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                FlipCard(
                  controller: controller,
                  rotateSide: RotateSide.left,
                  axis: FlipAxis.vertical,
                  frontWidget: login(),
                  backWidget: signUp(),
                ),
              ],
            ),
          ),

          isSignUP
              ? Positioned(
                  top: 50,
                  left: 10,
                  child: IconButton(
                    onPressed: () {
                      controller.flipcard();
                      setState(() {
                        isSignUP = false;
                      });
                    },
                    icon: Icon(
                      Icons.arrow_back_rounded,
                      size: 25,
                      color: Color(0xFF1A1C1E),
                    ),
                  ),
                )
              : SizedBox(),
        ],
      ),
    );
  }

  Container signUp() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(left: 20.0, right: 20.0, top: 120.0),
      padding: EdgeInsets.symmetric(horizontal: 25.0, vertical: 30.0),
      constraints: BoxConstraints(minHeight: 500),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white.withOpacity(0.6),
        border: Border.all(color: Colors.white, width: 1.0),
      ),
      child: Column(
        children: [
          Text(
            "Sign Up",
            style: GoogleFonts.inter(
              color: Color(0xFF111827),
              fontSize: 32,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 20.0),
          Text(
            "Create an account to continue!",
            style: GoogleFonts.inter(
              color: Color(0xFF6C7278),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 25.0),
          MyTextField(hintText: "First Name"),
          MyTextField(hintText: "Last Name"),
          MyTextField(hintText: "Email"),
          MyTextField(
            hintText: "DOB",
            suffixIcon: Icons.calendar_month_rounded,
          ),
          Container(
            width: double.infinity,
            height: 55,
            margin: EdgeInsets.only(bottom: 10.0),
            padding: EdgeInsets.only(left: 13.0,right: 7.0),
            decoration: BoxDecoration(
              color: Colors.white,
              border: Border.all(color: Color(0xFFEDF1F3), width: 2.0),
              borderRadius: BorderRadius.circular(13.0),
            ),
            child: Row(
              children: [
                Image.asset("assets/icons/uk_flag.png", width: 20),
                SizedBox(width: 8.0),
                Image.asset("assets/icons/arrow_down.png", width: 10),
                SizedBox(width: 10.0),
                VerticalDivider(color: Color(0xFFEDF1F3), thickness: 2, width: 1.0),
                Expanded(child: MyTextField(hintText: "Mobile",isMobile: true,))
              ],
            ),
          ),
          MyTextField(hintText: "Password", isPassword: true),
          SizedBox(height: 20.0),
          InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => Home()));
            },
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 15.0),
              decoration: BoxDecoration(
                color: Color(0xFF1D61E7),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  "Register",
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 20.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Already have an account? ",
                style: GoogleFonts.inter(
                  color: Color(0xFF6C7278),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              GestureDetector(
                onTap: () {
                  controller.flipcard();
                  setState(() {
                    isSignUP = false;
                  });
                },
                child: Text(
                  "Login",
                  style: GoogleFonts.inter(
                    color: Color(0xFF4D81E7),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Container login() {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(left: 20.0, right: 20.0, top: 120.0),
      padding: EdgeInsets.symmetric(horizontal: 25.0, vertical: 30.0),
      constraints: BoxConstraints(minHeight: 500),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.white.withOpacity(0.6),
        border: Border.all(color: Colors.white, width: 1.0),
      ),
      child: Column(
        children: [
          Image.asset("assets/icons/logo.png", width: 30),

          SizedBox(height: 25.0),
          Text(
            "Login",
            style: GoogleFonts.inter(
              color: Color(0xFF111827),
              fontSize: 32,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 25.0),
          Text(
            "Enter your email and password to log in ",
            style: GoogleFonts.inter(
              color: Color(0xFF6C7278),
              fontSize: 12,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 25.0),
          MyTextField(hintText: "Email"),
          MyTextField(hintText: "Password", isPassword: true),
          SizedBox(height: 10.0),
          Row(
            children: [
              SizedBox(
                width: 20,
                child: Checkbox(value: false, onChanged: (bool? value) {}),
              ),
              SizedBox(width: 8.0),
              Text(
                "Remember me",
                style: GoogleFonts.inter(
                  color: Color(0xFF6C7278),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Spacer(),
              Text(
                "Forgot Password?",
                style: GoogleFonts.inter(
                  color: Color(0xFF4D81E7),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
          SizedBox(height: 20.0),
          InkWell(
            onTap: () {
              Navigator.push(context, MaterialPageRoute(builder: (context) => Home()));
            },
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.symmetric(vertical: 15.0),
              decoration: BoxDecoration(
                color: Color(0xFF1D61E7),
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  "Log In",
                  style: GoogleFonts.inter(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
            ),
          ),
          SizedBox(height: 20.0),
          Row(
            children: [
              Expanded(child: Divider(color: Colors.white, thickness: 1.0)),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 10.0),
                child: Text(
                  "Or login with",
                  style: GoogleFonts.inter(
                    color: Color(0xFF6C7278),
                    fontSize: 12,
                    fontWeight: FontWeight.w400,
                  ),
                ),
              ),
              Expanded(child: Divider(color: Colors.white, thickness: 1.0)),
            ],
          ),
          SizedBox(height: 20.0),
          Row(
            children: [
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 15.0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Color(0xFFEDF1F3), width: 1.0),
                  ),
                  child: Center(
                    child: Image.asset("assets/icons/google.png", width: 25),
                  ),
                ),
              ),
              SizedBox(width: 20.0),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 15.0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Color(0xFFEDF1F3), width: 1.0),
                  ),
                  child: Center(
                    child: Image.asset("assets/icons/fb.png", width: 25),
                  ),
                ),
              ),
              SizedBox(width: 20.0),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 15.0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Color(0xFFEDF1F3), width: 1.0),
                  ),
                  child: Center(
                    child: Image.asset("assets/icons/apple.png", width: 25),
                  ),
                ),
              ),
              SizedBox(width: 20.0),
              Expanded(
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: 20.0,
                    vertical: 15.0,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(10),
                    border: Border.all(color: Color(0xFFEDF1F3), width: 1.0),
                  ),
                  child: Center(
                    child: Image.asset("assets/icons/device.png", width: 25),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 20.0),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "Don't have an account? ",
                style: GoogleFonts.inter(
                  color: Color(0xFF6C7278),
                  fontSize: 12,
                  fontWeight: FontWeight.w500,
                ),
              ),
              GestureDetector(
                onTap: () {
                  controller.flipcard();
                  setState(() {
                    isSignUP = true;
                  });
                },
                child: Text(
                  "Sign Up",
                  style: GoogleFonts.inter(
                    color: Color(0xFF4D81E7),
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
