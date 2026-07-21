import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class SearchField extends StatelessWidget {
  const SearchField({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 30,right: 30,bottom: 30),
      child: Card(
        elevation: 10,
        shadowColor: Colors.grey.shade50,
        child: TextField(
          textInputAction: TextInputAction.search,
          decoration: InputDecoration(
              hintText: "Search photos",
              suffixIcon:Icon(CupertinoIcons.search),
              filled: true,
              fillColor: Colors.white,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(5),
                borderSide: BorderSide.none,
              )
          ),
        ),
      ),
    );
  }
}
