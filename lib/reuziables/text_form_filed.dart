import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
class TextFormFiled1 extends StatelessWidget {
String? hintText;
String? Function(String?)? validator;
TextEditingController? controller;
TextFormFiled1({this.hintText, this.validator,this.controller});
  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: controller,
      validator: validator,
      decoration: InputDecoration(
        hintText:hintText ,

        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide(color: Colors.black,width: 3)
        ),

focusedErrorBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(20),
    borderSide: BorderSide(color: Colors.red,width: 3))

          ,errorBorder: OutlineInputBorder(
    borderRadius: BorderRadius.circular(20),
    borderSide: BorderSide(color: Colors.red,width: 3))

          ,border: OutlineInputBorder(
    borderRadius: BorderRadius.circular(20),
    borderSide: BorderSide(color: Colors.black,width: 3))
      ),


    );
  }
}
