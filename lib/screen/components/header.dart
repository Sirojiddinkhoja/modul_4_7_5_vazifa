import 'package:flutter/material.dart';

import '../../config/texts.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(padding: EdgeInsets.symmetric(horizontal: 30,vertical: 40),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start,children: [
        Text(AppTexts.mainTitle,style: TextStyle(fontSize: 40,fontWeight: FontWeight.w700),),
        SizedBox(height: 10,),
        Text(AppTexts.subTitle,style: TextStyle(fontSize: 14,fontWeight: FontWeight.w500),),
      ],
      ),
    );
  }
}
