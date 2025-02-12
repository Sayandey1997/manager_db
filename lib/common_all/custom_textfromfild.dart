import 'package:flutter/material.dart';


double cBorderRadius=5.0;

Padding customTextFromFild ({required String hinttext,TextEditingController? controller,String? Function(String?)? validator,bool? obscureText,Widget? suffixIcon,int? maxLength}){
  return Padding(
    padding: const EdgeInsets.all(8.0),
    child: Column(
    crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(hinttext),
       SizedBox(height: 8),
        TextFormField(
          maxLength: maxLength,
          obscureText: obscureText??false,
          controller: controller,
          decoration: InputDecoration(
            counter: Text(''),
            border: OutlineInputBorder(),
            suffixIcon: suffixIcon,
            //hintText: hinttext,
          ),
          validator: validator
        ),
      ],
    ),
  );
}