// Updated OTP Screen
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/routes/route_constant.dart';
import 'package:roomate/features/signup_contact/controller/signup_contact_controller.dart';
import '../../../../../core/components/appbar/inner_app_bar.dart';
import '../../../core/common/common_method.dart';
import '../controller/otp_controller.dart';

class OtpScreen extends StatelessWidget {
  final OtpController controller = Get.put(OtpController());
  final signupController = Get.put(SignupContactController());

  OtpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final theme = Theme.of(context);

    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(screenHeight * 0.08),
        child: InnerAppBar(
          title: 'Enter OTP',
          isBack: true,
          arrowColor: Colors.black,
          centerTitle: true,
          onTap: () => Navigator.pop(context),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.01),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SizedBox(height: screenHeight * 0.02),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.1),
              child: Text(
                'Enter the 6-digit code sent to your phone number',
                textAlign: TextAlign.center,
                style: theme.textTheme.bodyLarge?.copyWith(
                    fontSize: screenWidth * 0.041,
                    color: Colors.black.withOpacity(0.8)),
              ),
            ),
            SizedBox(height: screenHeight * 0.1),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(6, (index) {
                  return Obx(
                    () => Row(
                      children: [
                        SizedBox(
                          width: screenWidth * 0.12,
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
                            onChanged: (value) =>
                                controller.onInputChange(index, value),
                          ),
                        ),
                        const SizedBox(
                          width: 6,
                        )
                      ],
                    ),
                  );
                }),
              ),
            ),
            SizedBox(height: screenHeight * 0.05),
            Obx(
              () => controller.isVerifing.value
                  ? CircularProgressIndicator()
                  : ElevatedButton(
                      onPressed: () async {
                        controller.isVerifing.value = true;
                        await signupController.verifyOtpAndSignUp(
                            context: context,
                            alreadyExist: false,
                            otp: controller.codeControllers
                                .map((controller) => controller.text)
                                .join());
                        controller.isVerifing.value = false;
                      },
                      style: ElevatedButton.styleFrom(
                        fixedSize:
                            Size(screenWidth * 0.85, screenHeight * 0.049),
                        backgroundColor: theme.primaryColor,
                        // padding: EdgeInsets.symmetric(
                        //     vertical: screenHeight * 0.032,
                        //     horizontal: screenWidth * 0.34
                        //     ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: Text(
                        'Verify',
                        textAlign: TextAlign.center,
                        style: theme.textTheme.bodyLarge?.copyWith(
                            color: Colors.white,
                            fontSize: screenWidth * 0.041,
                            fontWeight: FontWeight.bold),
                      ),
                    ),
            ),
            SizedBox(height: screenHeight * 0.015),
            Text(
              'Didn’t receive any code?',
              style: theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.black.withOpacity(0.8),
                  fontSize: screenWidth * 0.034),
            ),
            Obx(
              () => InkWell(
                onTap: () async {
                  controller.isResendCode.value = true;
                  try {
                    // Logic to resend the code
                    await signupController.sendOtp(context: context);

                    CM.showSnackBar(
                        message: 'A new verification code has been sent.',
                        context: context);
                  } catch (e) {
                    CM.showSnackBar(
                        message: 'Failed to resend code. Please try again.',
                        context: context);
                  } finally {
                    controller.isResendCode.value = false;
                  }
                },
                child: controller.isResendCode.value
                    ? CircularProgressIndicator()
                    : Text(
                        'Resend a New Code',
                        style: theme.textTheme.bodyMedium?.copyWith(
                            color: theme.primaryColor,
                            fontWeight: FontWeight.w500,
                            fontSize: screenWidth * 0.038),
                      ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
