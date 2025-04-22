import 'dart:io';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:roomate/core/constant/app_sizer.dart';

import '../controller/profile_screen_controller.dart';

class ImagePreviewDialog extends StatelessWidget {
  final String imagePath;
  final VoidCallback onSave;
  final VoidCallback onReplace;
  final BuildContext context;

  ImagePreviewDialog({
    super.key,
    required this.imagePath,
    required this.onSave,
    required this.onReplace,
    required this.context,
  });

  @override
  Widget build(BuildContext context) {
    final ProfileScreenController profileScreenController = Get.put(ProfileScreenController(context));

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              "Preview Profile Picture",
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            ClipRRect(
              borderRadius: BorderRadius.circular(100),
              child: Image.file(
                File(imagePath),
                width: 150,
                height: 150,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                ElevatedButton(
                  onPressed: (){
                    Navigator.pop(context);
                    profileScreenController.isLoading.value = false;
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey[300],
                    minimumSize: const Size(140, 60), // Set width and height//
                  ),
                  child: Text("Cancel"),
                ),
                Obx(
                        () {
                      return ElevatedButton(
                        onPressed: onSave,
                        style: ElevatedButton.styleFrom(//
                          minimumSize: const Size(140, 60), // Set width and height//
                        ),
                        child: profileScreenController.isLoading.value ? CircularProgressIndicator( color: Colors.white,strokeWidth: 4,) :  Text("Save", style: TextStyle(color: Colors.white)),
                      );
                    }
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
