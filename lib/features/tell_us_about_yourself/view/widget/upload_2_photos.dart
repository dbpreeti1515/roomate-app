import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';

import '../../../../core/constant/app_svg.dart';
import '../../../../theme/theme_helper.dart';
import '../../controller/tell_us_about_ur_controller.dart';

class Upload2PhotosTellMeScreenWidget extends StatelessWidget {

  @override
  Widget build(BuildContext context) {
    final TellMeAboutUrController controller = Get.put(TellMeAboutUrController());
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Column(
      children : [
        Obx(() => Row(
          children: List.generate(
            2,
                (index) => GestureDetector(
              onTap: () {
                // Implement image picker functionality
              },
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width*0.02),
                child: Card(
                    elevation: 2,
                    child: Container(
                      height: height * 0.2,
                      width: width * 0.37,
                      child: Stack(
                        children: [
                          Container(
                            height: height * 0.2,
                            width: width * 0.37,
                            decoration: BoxDecoration(
                              color: Colors.grey.withOpacity(0.1),
                              border: Border.all(color: Colors.white),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: controller.personalImages.length > index
                                ? Image.network(controller.personalImages[index])
                                : Padding(padding: EdgeInsets.all(width*0.12),child: SvgPicture.asset(AppSvg.upload_photos),),
                          ),
                          Align(alignment: Alignment.topRight,  child: Icon(Icons.more_vert, color: Colors.grey,))
                        ],
                      ),
                    )
                ),
              ),
            ),
          ),
        )),]
    );
  }
}
