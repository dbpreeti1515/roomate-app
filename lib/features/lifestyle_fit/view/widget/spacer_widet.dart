

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

Widget SpacerDividerWidget(double height){
  return Column(
    children: [
      SizedBox(height: height*0.02,),
      Divider(color: Colors.grey.withOpacity(0.5),),
      SizedBox(height: height*0.02,),
    ],
  );
}