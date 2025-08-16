import 'package:flutter/material.dart';
import 'package:parking/style/color/color.dart';
import 'package:parking/style/font%20style/fontstyle.dart';



class CustomTextField extends StatefulWidget {
  final String labeltext;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final IconData? prefixIcon;
  final bool obscureText;

  const CustomTextField({
    Key? key,
    required this.controller,
    required this.keyboardType,
    this.prefixIcon,
    this.obscureText = false,
    required this.labeltext,
  }) : super(key: key);

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  late bool _isObscured;

  @override
  void initState() {
    super.initState();
    _isObscured = widget.obscureText;
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      keyboardType: widget.keyboardType,
      obscureText: _isObscured,
      decoration: InputDecoration(
        contentPadding: EdgeInsets.symmetric(horizontal: 10,vertical: 10),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:  BorderSide(color: ParkingColors.primary,width: 2),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:  BorderSide(color:ParkingColors.primary,width: 2),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(8),
          borderSide:  BorderSide(color: ParkingColors.primary,width: 2),
        ),
        prefixIcon: widget.prefixIcon != null ? Icon(widget.prefixIcon,color: ParkingColors.primary,) : null,
        suffixIcon: widget.obscureText
            ? IconButton(
          icon: Icon(
            _isObscured ? Icons.visibility : Icons.visibility_off,size: 20,color: ParkingColors.primary,
          ),
          onPressed: () {
            setState(() {
              _isObscured = !_isObscured;
            });
          },
        )
            : null,
        labelStyle: ParkingStyle.labelSmall(color: Colors.white, fntweight: FontWeight.bold),
        labelText: widget.labeltext,
      ),
    );
  }
}
