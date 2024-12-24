import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import '../../data/services/image_picker/file_picker.dart';
import '../constant/app_svg.dart';

class Upload2PhotosWidget extends StatelessWidget {
  final RxList<String> personalImages;

  Upload2PhotosWidget({super.key, required this.personalImages});

  final FilePickerController controller = Get.put(FilePickerController());
  // FilePickerController controller = FilePickerController.instance;

  // ----- update -------
  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Column(
      children: [
        Obx(() => Row(
          mainAxisAlignment: MainAxisAlignment.center,  //added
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
                                _removeImageAt(index);            //added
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

  // ----- update -------
  void _removeImageAt(int index) {
    // Safely remove the image at the specified index
    if (index >= 0 && index < personalImages.length) {
      personalImages.removeAt(index);
    }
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
                title: Text('Remove Image'),
                onTap: () {
                  _removeImageAt(index);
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

// class Upload2PhotosProfileUpdateWidget extends StatelessWidget {
//   final RxList<String> personalImages;
//   final RxList<String> personalImagesUrls;
//
//   Upload2PhotosProfileUpdateWidget({super.key, required this.personalImages, required this.personalImagesUrls});
//   FilePickerController controller = Get.put(FilePickerController());
//   // FilePickerController controller = FilePickerController.instance;
//   @override
//   Widget build(BuildContext context) {
//     final width = MediaQuery.of(context).size.width;
//     final height = MediaQuery.of(context).size.height;
//
//     return Column(
//       children: [
//         Obx(() => Row(
//           children: List.generate(
//             2,
//                 (index) => GestureDetector(
//               onTap: () async {
//                 if (personalImages.length > index || personalImagesUrls.length > index ) {
//                   // If an image already exists at this index, show options to replace or delete
//                   _showImageOptions(context, index);
//                 } else {
//                   // Pick a new image
//                   await controller.pickImage();
//                   if (controller.image != null) {
//                     personalImages.add(controller.image!.path);
//                   }
//                 }
//               },
//               child: Padding(
//                 padding: EdgeInsets.symmetric(horizontal: width * 0.02),
//                 child: Card(
//                   elevation: 2,
//                   child: Container(
//                     height: height * 0.2,
//                     width: width * 0.37,
//                     child: Stack(
//                       children: [
//                         Container(
//                           height: height * 0.2,
//                           width: width * 0.37,
//                           decoration: BoxDecoration(
//                             color: Colors.grey.withOpacity(0.1),
//                             border: Border.all(color: Colors.white),
//                             borderRadius: BorderRadius.circular(8),
//                           ),
//                           child: personalImages.length > index
//                               ? Image.file(
//                             File(personalImages[index]),
//                             fit: BoxFit.cover,
//                           ): personalImagesUrls.length > index
//                               ? Image.network(
//                             personalImagesUrls[index],
//                             fit: BoxFit.cover,
//                           )
//                               : Padding(
//                             padding: EdgeInsets.all(width * 0.12),
//                             child: SvgPicture.asset(AppSvg.upload_photos),
//                           ),
//                         ),
//                         if (personalImages.length > index)
//                           Align(
//                             alignment: Alignment.topRight,
//                             child: GestureDetector(
//                               onTap: () {
//                                 // Remove the image at this index
//                                 personalImages.removeAt(index);
//                               },
//                               child: const Icon(Icons.close, color: Colors.red),
//                             ),
//                           ),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           ),
//         )),
//       ],
//     );
//   }
//
//   void _showImageOptions(BuildContext context, int index) {
//     showModalBottomSheet(
//       context: context,
//       builder: (_) {
//         return Container(
//           padding: EdgeInsets.all(16),
//           child: Column(
//             mainAxisSize: MainAxisSize.min,
//             children: [
//               ListTile(
//                 leading: Icon(Icons.delete, color: Colors.red),
//                 title: Text('Remove Image'),
//                 onTap: () {
//                   personalImages.removeAt(index);
//                   personalImagesUrls.clear();
//                   Navigator.of(context).pop();
//                 },
//               ),
//               ListTile(
//                 leading: Icon(Icons.image, color: Colors.blue),
//                 title: Text('Replace Image'),
//                 onTap: () async {
//                   await controller.pickImage();
//                   if (controller.image != null) {
//                     personalImages[index] = controller.image!.path;
//                   }
//                   Navigator.of(context).pop();
//                 },
//               ),
//             ],
//           ),
//         );
//       },
//     );
//   }
//
// }


class Upload2PhotosProfileUpdateWidget extends StatelessWidget {
  final RxList<String> personalImages;
  final RxList<String> personalImagesUrls;

  Upload2PhotosProfileUpdateWidget({
    super.key,
    required this.personalImages,
    required this.personalImagesUrls,
  });

  final FilePickerController controller = Get.put(FilePickerController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Column(
      children: [
        Obx(
              () => Row(
            children: List.generate(
              2,
                  (index) => GestureDetector(
                onTap: () async {
                  if (personalImages.length > index || personalImagesUrls.length > index) {
                    // If an image exists at this index, show options to replace or delete
                    _showImageOptions(context, index);
                  } else {
                    // Pick a new image if no image exists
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
                            child: _buildImage(index),
                          ),
                          if (personalImages.length > index || personalImagesUrls.length > index)
                            Align(
                              alignment: Alignment.topRight,
                              child: GestureDetector(
                                onTap: () => _handleRemoveImage(index),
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
          ),
        ),
      ],
    );
  }

  /// Builds the image to display based on the available lists.
  Widget _buildImage(int index) {
    if (personalImages.length > index) {
      // Display local image if available
      return Image.file(
        File(personalImages[index]),
        fit: BoxFit.cover,
      );
    } else if (personalImagesUrls.length > index) {
      // Display remote image if no local image is available
      return Image.network(
        personalImagesUrls[index],
        fit: BoxFit.cover,
      );
    } else {
      // Default placeholder if no image is available
      return Padding(
        padding: EdgeInsets.all(40),
        child: SvgPicture.asset(AppSvg.upload_photos),
      );
    }
  }

  /// Shows options to remove or replace the image.
  void _showImageOptions(BuildContext context, int index) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: const Text('Remove Image'),
                onTap: () {
                  _handleRemoveImage(index);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.image, color: Colors.blue),
                title: const Text('Replace Image'),
                onTap: () async {
                  await controller.pickImage();
                  if (controller.image != null) {
                    if (personalImages.length > index) {
                      personalImages[index] = controller.image!.path;
                    } else {
                      personalImages.add(controller.image!.path);
                    }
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

  /// Handles the removal of images with the specified logic.
  void _handleRemoveImage(int index) {
    if (personalImages.length > index) {
      // Remove the local image at this index
      personalImages.removeAt(index);
    } else if (personalImagesUrls.length > index) {
      // Clear all remote images if removing from personalImagesUrls
      personalImagesUrls.clear();
    }
  }
}

class Upload2PhotosFlatUpdateWidget extends StatelessWidget {
  final RxList<String> personalImages ;
  final RxList<String> personalImagesUrls ;

  Upload2PhotosFlatUpdateWidget({
    super.key,
    required this.personalImages,
    required this.personalImagesUrls,
  });

  final FlatFilePickerController controller = Get.put(FlatFilePickerController());

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Column(
      children: [
        Obx(
              () => Row(
            children: List.generate(
              2,
                  (index) => GestureDetector(
                onTap: () async {
                  if (personalImages.length > index || personalImagesUrls.length > index) {
                    // If an image exists at this index, show options to replace or delete
                    _showImageOptions(context, index);
                  } else {
                    // Pick a new image if no image exists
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
                            child: _buildImage(index),
                          ),
                          if (personalImages.length > index || personalImagesUrls.length > index)
                            Align(
                              alignment: Alignment.topRight,
                              child: GestureDetector(
                                onTap: () => _handleRemoveImage(index),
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
          ),
        ),
      ],
    );
  }

  /// Builds the image to display based on the available lists.
  Widget _buildImage(int index) {
    if (personalImages.length > index) {
      // Display local image if available
      return Image.file(
        File(personalImages[index]),
        fit: BoxFit.cover,
      );
    } else if (personalImagesUrls.length > index) {
      // Display remote image if no local image is available
      return Image.network(
        personalImagesUrls[index],
        fit: BoxFit.cover,
      );
    } else {
      // Default placeholder if no image is available
      return Padding(
        padding: EdgeInsets.all(40),
        child: SvgPicture.asset(AppSvg.upload_photos),
      );
    }
  }

  /// Shows options to remove or replace the image.
  void _showImageOptions(BuildContext context, int index) {
    showModalBottomSheet(
      context: context,
      builder: (_) {
        return Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: const Icon(Icons.delete, color: Colors.red),
                title: const Text('Remove Image'),
                onTap: () {
                  _handleRemoveImage(index);
                  Navigator.of(context).pop();
                },
              ),
              ListTile(
                leading: const Icon(Icons.image, color: Colors.blue),
                title: const Text('Replace Image'),
                onTap: () async {
                  await controller.pickImage();
                  if (controller.image != null) {
                    if (personalImages.length > index) {
                      personalImages[index] = controller.image!.path;
                    } else {
                      personalImages.add(controller.image!.path);
                    }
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

  /// Handles the removal of images with the specified logic.
  void _handleRemoveImage(int index) {
    if (personalImages.length > index) {
      // Remove the local image at this index
      personalImages.removeAt(index);
    } else if (personalImagesUrls.length > index) {
      // Clear all remote images if removing from personalImagesUrls
      personalImagesUrls.clear();
    }
  }
}
