import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import '../constant/app_svg.dart';

class Upload1VideoWidget extends StatelessWidget {
  final RxString personalVideo; // Accept RxString

  Upload1VideoWidget({required this.personalVideo});

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.height;

    return Obx(() => GestureDetector(
      onTap: () {
        // Implement video picker functionality
      },
      child: Card(
        elevation: 2,
        child: Container(
          height: height * 0.2,
          width: width * 0.82,
          decoration: BoxDecoration(
            color: Colors.grey.withOpacity(0.1),
            border: Border.all(color: Colors.white),
            borderRadius: BorderRadius.circular(8),
          ),
          child: personalVideo.value.isNotEmpty
              ? Stack(
            children: [
              Image.network(
                personalVideo.value,
                fit: BoxFit.cover,
                width: double.infinity,
                height: double.infinity,
              ),
              Align(
                alignment: Alignment.topRight,
                child: IconButton(
                  icon: Icon(Icons.close, color: Colors.red),
                  onPressed: () {
                    personalVideo.value = ''; // Clear the video URL
                  },
                ),
              ),
            ],
          )
              : Padding(
            padding: EdgeInsets.symmetric(
                horizontal: width * 0.25, vertical: width * 0.163),
            child: SvgPicture.asset(AppSvg.upload_videos),
          ),
        ),
      ),
    ));
  }
}
