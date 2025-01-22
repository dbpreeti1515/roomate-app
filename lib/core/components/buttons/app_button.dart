import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../theme/theme_helper.dart';

class AppButton extends StatelessWidget {
  final String title ;
  Color? color ;
  final VoidCallback onTap ;
   AppButton( {super.key,this.color , required this.title , required this.onTap});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context ).size.height;
    return ElevatedButton(
      onPressed: onTap,
      style: ButtonStyle(  backgroundColor: MaterialStateProperty.all(color ?? theme.primaryColor),
      ),
      child:Container(
        padding: EdgeInsets.symmetric(
            vertical: height*0.01
        ),
        width:  double.infinity,
        child: Text(title,
            textAlign: TextAlign.center,
            style:theme.textTheme.bodyLarge!.copyWith(
              color: Colors.white,
              fontWeight: FontWeight.w500,
            )),
      ),
    );
  }
}
