import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/routes/route_constant.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/lifestyle_fit_controller.dart';

class LifestyleFitBottomNav extends StatelessWidget {
  final LifestyleFitController controller = Get.find();

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Obx(() {
      bool isFormComplete = controller.isFormComplete;

      return InkWell(
        onTap: isFormComplete
            ? () async {
          // Navigate to the next screen when the form is complete
           await controller.saveLifestyleData(context);

        }
            : null, // Disable tap if form is incomplete
        child: Container(
          color: Colors.white,
          height: height * 0.1,
          child: Container(
            margin: EdgeInsets.only(right: width * 0.05, bottom: width * 0.06),
            child: Align(
              alignment: Alignment.bottomRight,
              child: Obx(
                   ()=> CircleAvatar(
                  backgroundColor: isFormComplete ? theme.primaryColor : Colors.black87,
                  radius: width * 0.06,
                  child: controller.isSaved.value ?  const Padding(
                    padding: EdgeInsets.all(12.0),
                    child: CircularProgressIndicator(color: Colors.white,strokeWidth: 2,),
                  ): const Icon(
                    Icons.arrow_forward_ios,
                    color: Colors.white ,
                  ),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }

}
