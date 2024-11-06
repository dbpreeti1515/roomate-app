import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/routes/route_constant.dart';
import '../../../../../core/components/appbar/inner_app_bar.dart';
import '../../controller/reset_password_controller.dart';

class ResetPasswordScreen extends StatelessWidget {
  final ResetPasswordController controller = Get.put(ResetPasswordController());

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final theme = Theme.of(context);

    return Scaffold(
      appBar:  PreferredSize(
        preferredSize: Size.fromHeight(screenHeight * 0.08),
        child: InnerAppBar(
          title: 'Reset Password',
          isBack: true,
          arrowColor: Colors.black,
          centerTitle: true,
          onTap: () => Navigator.pop(context),

        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.1),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: screenHeight * 0.02),
            Text(
              'Enter the 4-digit code sent to your linked Email to reset your password.',
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyLarge?.copyWith(
                  fontSize : screenWidth*0.041 ,
                  color: Colors.black.withOpacity(0.8)),
            ),
            SizedBox(height: screenHeight * 0.1),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: List.generate(4, (index) {
                return Obx(
                      () => SizedBox(
                    width: screenWidth * 0.15,
                    child: TextField(
                      controller: controller.codeControllers[index],
                      focusNode: controller.focusNodes[index],
                      textAlign: TextAlign.center,
                      style: theme.textTheme.bodyLarge,
                      keyboardType: TextInputType.number,
                      maxLength: 1,
                      decoration: InputDecoration(
                        counterText: '',

                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      onChanged: (value) => controller.onInputChange(index, value),
                    ),
                  ),
                );
              }),
            ),
            SizedBox(height: screenHeight * 0.05),
            ElevatedButton(
              onPressed: (){
                context.pushNamed(RouteConstants.set_new_password_screen);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: theme.primaryColor,
                padding: EdgeInsets.symmetric(vertical: screenHeight * 0.032, horizontal: screenWidth * 0.34),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: Text(
                'Verify',
                style: theme.textTheme.bodyLarge?.copyWith(color: Colors.white,fontSize: screenWidth*0.041, fontWeight: FontWeight.bold),
              ),
            ),
            SizedBox(height: screenHeight * 0.015),
            Text(
                'Didnt you received any code?',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.black.withOpacity(0.8),
                  fontSize: screenWidth*0.034
                  // fontWeight: FontWeight.w500,
                ),
              ),
            InkWell(
              onTap: (){
              },
              child: Text(
                'Resend a New Code',
                style: theme.textTheme.bodyMedium?.copyWith(
                  color: theme.primaryColor,
                  fontWeight: FontWeight.w500,
                  fontSize: screenWidth*0.038
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
