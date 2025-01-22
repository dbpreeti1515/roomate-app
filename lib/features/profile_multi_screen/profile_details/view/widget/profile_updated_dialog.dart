import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import '../../../../../core/constant/app_svg.dart';

class ProfileUpdatedDialog extends StatelessWidget {

  String  title = '' ;
  String description = '';

  ProfileUpdatedDialog({required this.title, required this.description});
  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;

    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: EdgeInsets.all(screenWidth * 0.05),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start ,
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(
              width: screenWidth*0.01,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Expanded(
                  child: Text(
                    title,
                    style: TextStyle(
                      fontSize: screenWidth * 0.045,
                      fontWeight: FontWeight.bold,
                      color: Colors.black,
                    ),
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    Navigator.of(context).pop();
                    Navigator.of(context).pop();
                  },
                  child: CircleAvatar(
                    radius: screenWidth * 0.04, // Adjusted size for the circular close icon
                    backgroundColor: Colors.grey.shade200,
                    child: Icon(
                      Icons.close,
                      size: screenWidth * 0.05, // Size of the 'X' icon inside the circle
                      color: Colors.black,
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: screenHeight * 0.02),
            Text(
              description,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: screenWidth * 0.042,
                color: Colors.black,
              ),
            ),
            SizedBox(height: screenHeight * 0.02),
            Align(
              alignment: Alignment.centerRight,
              child: SvgPicture.asset(
                AppSvg.happy_emoji, // Replace with the correct path in AppSvg
                height: screenWidth * 0.07, // Size of the emoji icon
              ),
            ),
            SizedBox(height: screenHeight * 0.015),
          ],
        ),
      ),
    );
  }
}

// Usage of the dialog
void showProfileUpdatedDialog(BuildContext context, String title , String description) {
  showDialog(
    context: context,
    builder: (context) => ProfileUpdatedDialog(title: title, description: description,),
  );
}
