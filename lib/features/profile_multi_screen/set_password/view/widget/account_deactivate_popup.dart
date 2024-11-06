import 'package:flutter/material.dart';
import 'package:roomate/core/common/my_popups/title_description_emoji_popup.dart';
import 'package:roomate/core/constant/app_svg.dart';

import '../../../../../core/common/my_popups/show_password_update_dialog.dart';

void showDeactivateAccountDialog(BuildContext context , {required String title , required String subtitle , required String description , required VoidCallback onDelete, }) {
  final theme = Theme.of(context);

  showDialog(
    context: context,
    builder: (BuildContext context) {
      return AlertDialog(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
        ),
        content:  Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Account Deactivate !',
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 18,
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: 8),
            Text(
              'Are you sure you want to deactivate your profile?',
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontSize: 16,
                  fontWeight: FontWeight.w500,
                  color: Colors.black,
                ),
            ),
            SizedBox(height: 4),
            Text(
              'This action is temporary and you can reactivate your account at any time.',
              style: TextStyle(
                fontSize: 16,
                color: Colors.grey,
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
            },
            style: TextButton.styleFrom(
              side: BorderSide(color: theme.primaryColor),
              backgroundColor: Colors.white,
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 12),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Cancel',
               style: theme.textTheme.bodyLarge?.copyWith(
               color: theme.primaryColor,
                fontWeight: FontWeight.w500,
      ),
            ),
          ),
          ElevatedButton(
            onPressed: () {
              // Add deactivate functionality here
              Navigator.of(context).pop();
              titleDescriptionEmojiPopup(context,title: 'Account Deleted !', description: 'Your Profile has been successfully deleted. We are sorry to see you go!', emoji_path: AppSvg.sad_emoji, );

            },
            style: ElevatedButton.styleFrom(
              backgroundColor: theme.primaryColor,
              padding: EdgeInsets.symmetric(horizontal: 24, vertical: 27),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
            ),
            child: Text(
              'Deactivate',
              style: theme.textTheme.bodyLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      );
    },
  );
}
