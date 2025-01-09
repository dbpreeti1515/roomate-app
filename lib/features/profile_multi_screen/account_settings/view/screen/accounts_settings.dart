import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/features/profile_multi_screen/set_password/view/widget/account_delete_popup.dart';

import '../../../../../core/common/my_popups/title_description_emoji_popup.dart';
import '../../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../../core/constant/app_svg.dart';
import '../../../../../core/routes/route_constant.dart';
import '../../../../../theme/theme_helper.dart';
import '../../../set_password/view/widget/account_deactivate_popup.dart';

class AccountSettingsScreen extends StatelessWidget {
  const AccountSettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(screenHeight * 0.095),
        child: Column(
          children: [
            InnerAppBar(
              arrowColor: Colors.black,
              title: 'Account Settings',
              isBack: true,
              centerTitle: true,
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.05),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // SizedBox(height: screenHeight * 0.032),
            // _buildListTile(
            //   context,
            //   title: 'Change Password',
            //   onTap: () {
            //     context.pushNamed(RouteConstants.reset_password_screen);
            //   },
            // ),
            SizedBox(height: screenHeight * 0.032),
            _buildListTile(
              context,
              title: 'Deactivate Profile',
              subtitle: 'Temporarily hide your profile. Easily reactivate when you’re ready.',
              onTap: () {
                showDeactivateAccountDialog(context, title :"Account Deactivate !" , subtitle: 'Are you sure you want to deactivate your profile?', description: 'This action is temporary and you can reactivate your account at any time.' , onDelete: (){  titleDescriptionEmojiPopup(context,title: 'Account Deactivated !', description: 'Your Profile has been successfully deactivated. We hope  to see you go back!', emoji_path: AppSvg.sad_emoji, );
                } );
              },
            ),

            // SizedBox(height: screenHeight * 0.032),
            //
            // _buildListTile(
            //   context,
            //   title: 'Delete Profile',
            //   titleColor: Colors.red,
            //   subtitle: 'Permanently remove your profile and data from the app.',
            //   onTap: () {
            //     showDeleteAccountDialog(context, title :"Account Delete !" , subtitle: 'Are you sure you want to delete your profile?', description: 'This action is irreversible and will permanently remove all your data from our platform' , onDelete: (){  titleDescriptionEmojiPopup(context,title: 'Account Deleted !', description: 'Your Profile has been successfully deleted. We are sorry to see you go!', emoji_path: AppSvg.sad_emoji, );
            //     } );
            //   },
            // ),

            SizedBox(height: screenHeight * 0.032),
            _buildListTile(
              context,
              title: 'Contact Us',
              onTap: () {
                context.pushNamed(RouteConstants.get_in_touch_screen);

              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildListTile(BuildContext context, {
    required String title,
    String? subtitle,
    Color titleColor = Colors.black,
    required VoidCallback onTap,
  }) {
    final screenWidth = MediaQuery.of(context).size.width;
    final textTheme = Theme.of(context).textTheme;

    return InkWell(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: theme.textTheme.bodyLarge?.copyWith(
                  fontWeight: FontWeight.bold,
                  color: titleColor,
                ),
              ),
              Icon(Icons.arrow_forward_ios, size: screenWidth * 0.04),
            ],
          ),
          if (subtitle != null)...[
            SizedBox(height: screenWidth * 0.02),
            Padding(
              padding:  EdgeInsets.only(right: 15),
              child: Text(
                subtitle,
                style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
