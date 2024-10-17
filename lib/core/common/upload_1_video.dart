import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import '../constant/app_svg.dart';
import '../../features/tell_us_about_yourself/controller/tell_us_about_ur_controller.dart';



class Upload1VideoWidget extends StatelessWidget {
  List<String> personalVideo ;
  Upload1VideoWidget({required this.personalVideo});

  @override
  Widget build(BuildContext context) {
    // final TellMeAboutUrController controller = Get.put(TellMeAboutUrController());
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;
    return Column(
        children : [
          Obx(() => Row(
            children: List.generate(
              1,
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
                        width: width * 0.82,
                        child: Stack(
                          children: [
                            Container(
                              height: height * 0.2,
                              width: width * 0.82,
                              decoration: BoxDecoration(
                                color: Colors.grey.withOpacity(0.1),
                                border: Border.all(color: Colors.white),
                                borderRadius: BorderRadius.circular(8),
                              ),
                              child: personalVideo.length > index
                                  ? Image.network(personalVideo[index])
                                  : Padding(padding: EdgeInsets.symmetric(horizontal : width*0.25 , vertical: width *0.163),child: SvgPicture.asset(AppSvg.upload_videos),),
                            ),
                            Align(alignment: Alignment.topRight,  child: Icon(Icons.more_vert, color: Colors.grey,))
                          ],
                        ),
                      )
                  ),
                ),
              ),
            ),
          )),
        ]
    );
  }
}
