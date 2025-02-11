import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:flutter_svg/flutter_svg.dart';

import '../../../../../core/components/appbar/inner_app_bar.dart';
import '../../../../../theme/theme_helper.dart';
import '../../controller/notification_controller.dart';

class NotificationScreen extends StatelessWidget {
  final NotificationController controller = Get.put(NotificationController());

  @override
  Widget build(BuildContext context) {
    final double screenHeight = MediaQuery.of(context).size.height;
    final double screenWidth = MediaQuery.of(context).size.width;

    return Scaffold(
      appBar:PreferredSize(
        preferredSize: Size.fromHeight(screenHeight * 0.095),
        child: Column(
          children: [
            InnerAppBar(
              arrowColor: Colors.black,
              title: 'Notifications',
              isBack: true,
              centerTitle: true,
              onTap: () => Navigator.pop(context),
            ),
          ],
        ),
      ),
      backgroundColor: Colors.white,
      body: Padding(
        padding:  EdgeInsets.symmetric(horizontal: 16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: screenHeight * 0.02),
            _buildNotificationOption(
              title: "Match Notifications",
              description:
              "Get notified when you match with a potential roommate",
              switchValue: controller.pushNotifications,
              onToggle: controller.togglePushNotifications,
              titleSize: screenWidth*0.0451,
              subtitleSize: screenWidth*0.036
            ),
            _buildNotificationOption(
              title: "Message Notifications",
              description: "Receive alerts for new messages from matches.",
              switchValue: controller.availableBids,
              onToggle: controller.toggleAvailableBids,
                titleSize: screenWidth*0.0451,
                subtitleSize: screenWidth*0.036
            ),
            _buildNotificationOption(
              title: "App Updates & Announcements",
              description: "Stay informed about new features and updates.",
              switchValue: controller.bidConfirmations,
              onToggle: controller.toggleBidConfirmations,
                titleSize: screenWidth*0.0451,
                subtitleSize: screenWidth*0.036
            ),
          ],
        ),
      ),
    );
  }

  // Helper method to create each notification option with switch
  Widget _buildNotificationOption({
    required String title,
    required String description,
    required RxBool switchValue,
    required VoidCallback onToggle,
    required double titleSize,
    required double subtitleSize,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: theme.textTheme.bodyLarge?.copyWith(
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    fontSize: titleSize,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(
                    color: Colors.grey.shade600,
                    fontSize: subtitleSize,
                  ),
                ),
              ],
            ),
          ),
          Obx(
                () => Switch(
                  value: switchValue.value,
                  onChanged: (value) => onToggle(),
                  activeColor: theme.primaryColor,           // Primary color when the switch is ON
                  inactiveThumbColor: Colors.white,           // Thumb color when switch is OFF
                  inactiveTrackColor: Color(0xffE0E0E0),      // Track color when switch is OFF
                  trackOutlineColor: WidgetStateProperty.resolveWith<Color?>(
                        (states) {
                      if (states.contains(WidgetState.selected)) {
                        return Colors.transparent;                  // Outline color when the switch is ON
                      }
                      return Color(0xffE0E0E0);                    // Outline color when the switch is OFF
                    },
                  ),
                ),


          ),
        ],
      ),
    );
  }
}
