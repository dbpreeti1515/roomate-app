import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/components/appbar/inner_app_bar.dart';
import 'package:roomate/core/components/text/my_textfont.dart';
import 'package:roomate/theme/theme_helper.dart';

import '../../../core/constant/app_colors.dart';
import '../../../core/constant/app_sizer.dart';
import '../../../core/utils/utils.dart';
import 'address_card.dart';
import 'address_pickup_controller.dart';
import 'my_text_field.dart';

class AddressPickupScreen extends StatefulWidget {
  // final VoidCallback onTap;
  final String? selectedAddress;
  const AddressPickupScreen({
    super.key,
    // required this.onTap,
    this.selectedAddress,
  });
  @override
  State<AddressPickupScreen> createState() => _AddressPickupScreenState();
}
class _AddressPickupScreenState extends State<AddressPickupScreen> {
  late AddressPickupController controller;
  @override
  void initState() {
    controller = Get.put(AddressPickupController());
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.selectedAddress != null && widget.selectedAddress != "") {
        controller.setSelectedAdress(context, widget.selectedAddress!);
      }
    });
    super.initState();
  }
  @override
  Widget build(BuildContext context) {
    final height = MediaQuery.sizeOf(context).height;
    final width = MediaQuery.sizeOf(context).width;
    return Scaffold(
      appBar: PreferredSize(
        preferredSize: Size.fromHeight(height* 0.1),
        child:  InnerAppBar(title: "Pick Address"),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: width * 0.045,
          vertical: height * 0.02,
        ),
        child: SingleChildScrollView(
          child:  Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Brife Heading of for user to pick the pickup location
              // Container(
              //   width: width,
              //   padding: EdgeInsets.symmetric(
              //     horizontal: width * 0.04,
              //     vertical: height * 0.01,
              //   ),
              //   decoration: BoxDecoration(
              //     color: AppColor.lightBlue,
              //     borderRadius: BorderRadius.circular(10),
              //   ),
              //   child: AppTextPoppins(
              //     text:
              //         "Choose your pickup point by entering the address below, So that riders can select the nearest point to them.",
              //     fontSize: AppSizer.fontSize11,
              //     fontWeight: FontWeight.w500,
              //     color: AppColor.black.withOpacity(0.8),
              //     maxLines: 10,
              //   ),
              // ),
              // SizedBox(height: height * 0.014),
              MyTextField(
                controller: controller.addressController,
                hintText: "Search for nearest location",
                isBorder: true,
                borderColor: const Color.fromARGB(255, 228, 227, 227),
                fillColor: const Color(0xFFFCFCFC),
              ),
              SizedBox(height: height * 0.02),
              Obx(
                    () => Visibility(
                  visible: controller.addressList.isNotEmpty,
                  child: SizedBox(height: height * 0.02),
                ),
              ),
              Obx(
                    () => Visibility(
                  visible: controller.addressList.isNotEmpty,
                  child: MySubHeadingPoppinsText(
                    text: "  Suggested Address",
                    fontSize: width * 0.03,
                    fontWeight: FontWeight.w500,
                    color: AppColor.black.withOpacity(0.4),
                  ),
                ),
              ),
              SizedBox(height: height * 0.01),
              SingleChildScrollView(
                child: Obx(
                      () =>  Visibility(
                    visible: controller.addressList.isNotEmpty,
                    child: ListView.builder(
                      padding: EdgeInsets.zero,
                      shrinkWrap: true,
                      itemCount: controller.addressList.length,
                      itemBuilder: (context, index) {
                        final address =
                        controller.addressList[index]['description'];
                        Utils.getCordinates(address);
                        return AddressCard(
                          address: address,
                          onTap: () {
                            controller.setSelectedAdress(context, address);
                            GoRouter.of(context).pop();
                          },
                        );
                      },
                    ),
                  ),

                ),
              ),

            ],
          ),
        )
      ),
    );
  }
}