import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/rx_flutter/rx_obx_widget.dart';
import 'package:roomate/data/services/image_picker/file_picker.dart';

import '../../../core/constant/app_svg.dart';


class Upload2PhotosFlatWidget extends StatelessWidget {
  final RxList<String> personalImages;

  Upload2PhotosFlatWidget({required this.personalImages});
  FlatFilePickerController controller = Get.put(FlatFilePickerController());
  // FilePickerController controller = FilePickerController.instance;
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
              onTap: () async {
                if (personalImages.length > index) {
                  // If an image already exists at this index, show options to replace or delete
                  _showImageOptions(context, index);
                } else {
                  // Pick a new image
                  await controller.pickImage();
                  if (controller.image != null) {
                    personalImages.add(controller.image!.path);
                  }
                }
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
                              ? Image.file(
                            File(personalImages[index]),
                            fit: BoxFit.cover,
                          )
                              : Padding(
                            padding: EdgeInsets.all(width * 0.12),
                            child: SvgPicture.asset(AppSvg.upload_photos),
                          ),
                        ),
                        if (personalImages.length > index)
                          Align(
                            alignment: Alignment.topRight,
                            child: GestureDetector(
                              onTap: () {
                                // Remove the image at this index
                                personalImages.removeAt(index);
                              },
                              child: const Icon(Icons.close, color: Colors.red),
                            ),
                          ),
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

  void _showImageOptions(BuildContext context, int index) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Container(
          padding: EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(Icons.delete, color: Colors.red),
                title: const Text('Remove Image'),
                onTap: () {
                  personalImages.removeAt(index);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: Icon(Icons.image, color: Colors.blue),
                title: Text('Replace Image'),
                onTap: () async {
                  await controller.pickImage();
                  if (controller.image != null) {
                    personalImages[index] = controller.image!.path;
                  }
                  Navigator.of(context).pop();
                },
              ),
            ],
          ),
        );
      },
    );
  }

}
