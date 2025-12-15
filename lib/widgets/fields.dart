import 'package:flutter/material.dart';


class Fields extends StatelessWidget {
  final String hintText;
  final TextEditingController? controller;
  
  const Fields({super.key, required this.hintText,  this.controller});

  @override
  Widget build(BuildContext context) {
    return  Container(
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
      child: TextField(
        controller: controller,
        decoration: InputDecoration(hintText: hintText, fillColor: Colors.grey, contentPadding: const EdgeInsets.symmetric(vertical: 6, horizontal:10), filled: true, border: OutlineInputBorder(borderRadius: BorderRadius.circular(10),
        borderSide: BorderSide.none))
      ),
    );
  }
}