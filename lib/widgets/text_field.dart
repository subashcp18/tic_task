import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class MyTextField extends StatefulWidget {
  TextEditingController? controller;
  String hintText;
  bool? isPassword = false;
  bool? isMobile = false;
  IconData? suffixIcon;

  MyTextField({
    super.key,
    required this.hintText,
    this.controller,
    this.isPassword,
    this.isMobile,
    this.suffixIcon,
  });

  @override
  State<MyTextField> createState() => _MyTextFieldState();
}

class _MyTextFieldState extends State<MyTextField> {
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.0),
      child: TextFormField(
        controller: widget.controller,
        obscureText: widget.isPassword == true ? true : false,
        obscuringCharacter: "*",
        style: GoogleFonts.inter(
          color: Color(0xFF1A1C1E),
          fontSize: 14,
          fontWeight: FontWeight.w500,
        ),
        decoration: InputDecoration(
          hintText: widget.hintText,
          hintStyle: GoogleFonts.inter(
            color: Color(0xFF9CA3AF),
            fontSize: 14,
            fontWeight: FontWeight.w400,
          ),
          filled: true,
          fillColor: Colors.white,
          suffixIcon: widget.suffixIcon != null
              ? Icon(widget.suffixIcon, size: 20)
              : widget.isPassword != null
              ? widget.isPassword == true
                    ? InkWell(
                        onTap: () {
                          setState(() {
                            widget.isPassword = widget.isPassword == true
                                ? false
                                : true;
                          });
                        },
                        child: Icon(Icons.visibility_off_outlined, size: 20),
                      )
                    : InkWell(
                        onTap: () {
                          setState(() {
                            widget.isPassword = widget.isPassword == true
                                ? false
                                : true;
                          });
                        },
                        child: Icon(Icons.visibility_outlined, size: 20),
                      )
              : null,
          suffixIconColor: Color(0xFFACB5BB),
          border: widget.isMobile==true? InputBorder.none: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFFEDF1F3), width: 1.0),
            borderRadius: BorderRadius.circular(13.0),
          ),
          enabledBorder:  widget.isMobile==true? InputBorder.none: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFFEDF1F3), width: 1.0),
            borderRadius: BorderRadius.circular(13.0),
          ),
          focusedBorder: widget.isMobile==true? InputBorder.none: OutlineInputBorder(
            borderSide: BorderSide(color: Color(0xFFEDF1F3), width: 2.0),
            borderRadius: BorderRadius.circular(13.0),
          ),
        ),
      ),
    );
  }
}
