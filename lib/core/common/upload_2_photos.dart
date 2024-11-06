import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../constant/app_svg.dart';

class Upload2PhotosWidget extends StatelessWidget {
  final List<String> personalImages;

  // Observable to track which menu is visible by its index
  final RxInt visibleMenuIndex = (-1).obs;

  Upload2PhotosWidget({required this.personalImages});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Column(
      children: [
        Obx(() => Row(
          children: List.generate(
            2,
                (index) => GestureDetector(
              onTap: () {
                // Implement image picker functionality
              },
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: width * 0.02),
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
                          child: personalImages.length > index
                              ? Image.network(personalImages[index])
                              : Padding(
                            padding: EdgeInsets.all(width * 0.12),
                            child: SvgPicture.asset(AppSvg.upload_photos),
                          ),
                        ),
                        Align(
                          alignment: Alignment.topRight,
                          child: GestureDetector(
                            onTap: () {
                              // Toggle the visibility of the menu for this specific index
                              visibleMenuIndex.value =
                              visibleMenuIndex.value == index ? -1 : index;
                            },
                            child: Icon(Icons.more_vert, color: Colors.grey),
                          ),
                        ),
                        // Custom menu container that stays within the bounds of the image
                        Obx(() => Visibility(
                          visible: visibleMenuIndex.value == index,
                          child: Center(
                            child: Container(
                              width: width * 0.15,
                              padding: EdgeInsets.all(8),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 5,
                                    offset: Offset(0, 3),
                                  ),
                                ],
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  IconButton(
                                    icon: SvgPicture.asset(
                                      AppSvg.delete_bucket, // Replace with actual delete icon path in AppSvg
                                      color: Colors.red,
                                      height: 24,
                                    ),
                                    onPressed: () {
                                      // Implement delete functionality
                                      visibleMenuIndex.value = -1;
                                    },
                                  ),
                                  IconButton(
                                    icon: SvgPicture.asset(
                                      AppSvg.upload, // Replace with actual upload icon path in AppSvg
                                      color: Colors.grey,
                                      height: 24,
                                    ),
                                    onPressed: () {
                                      // Implement upload functionality
                                      visibleMenuIndex.value = -1;
                                    },
                                  ),
                                ],
                              ),
                            ),
                          ),
                        )),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        )),
      ],
    );
  }
}
