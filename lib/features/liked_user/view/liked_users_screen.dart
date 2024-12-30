
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:roomate/data/models/flat_overall_model.dart';
import 'package:roomate/data/models/overrall_model.dart';
import 'package:roomate/features/liked_user/controller/liked_user_controller.dart';
import 'package:roomate/features/liked_user/widget/liked_flats_card_widget.dart';
import '../../../theme/theme_helper.dart';
import '../widget/liked_users_profile_widget.dart';

class LikedUsersScreen extends StatefulWidget {
  const LikedUsersScreen({super.key});

  @override
  State<LikedUsersScreen> createState() => _LikedUsersScreenState();
}

class _LikedUsersScreenState extends State<LikedUsersScreen> {
  LikedUserController controller = Get.put(LikedUserController());

  @override
  void initState() {
    super.initState();
    controller.isRoomie.value ?
    controller.fetchUserDataUid(context) : controller.fetchEntireFlatData(context);
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        leading: SizedBox(),
        title: Container(
          margin: EdgeInsets.only(top: 40),
          child: GestureDetector(
            onTap: () async {
              String? selectedValue = await showMenu<String>(
                context: context,
                position: RelativeRect.fromLTRB(100, 100, 100, 100),

                items: [
                  PopupMenuItem(
                    value: "Roomie",
                    child: Text(
                      "Roomie",
                      style: theme.textTheme.bodyLarge?.copyWith(
                        color:controller.isRoomie.value
                            ? theme.primaryColor
                            : Colors.black45,
                        fontWeight: FontWeight.w500,
                        decoration: TextDecoration.underline, // Underline added
                      ),
                    ),
                  ),
                  PopupMenuItem(
                    value: "Flat",
                    child: Text(
                      "Flat",
                      style:  theme.textTheme.bodyLarge?.copyWith(
                        color: !controller.isRoomie.value
                            ? theme.primaryColor
                            : Colors.black45,
                        fontWeight: FontWeight.w500,
                        decoration: TextDecoration.underline, // Underline added
                      ),
                    ),
                  ),
                ],
              );

              // Update the controller value based on selection
              if (selectedValue != null) {
                controller.isRoomie.value = (selectedValue == "Roomie");
                setState(() { });
              }
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Liked ',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text(
                  controller.isRoomie.value ? "Roomie" : "Flat",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: theme.primaryColor, // Text color
                    decoration: TextDecoration.underline, // Underline decoration
                    decorationColor: Colors.black, // Set the underline color to black
                  ),
                ),
                Icon(
                  Icons.arrow_drop_down,
                  color: theme.primaryColor,
                ),
              ],
            ),
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: EdgeInsets.all(8.0),
        child: Obx(
            () => controller.isRoomie.value ? Column(
            children: [
              // Header or description
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                child: Text(
                  'Explore the profiles of users interested in sharing a space with you.',
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
                ),
              ),
              SizedBox(
                height: height * 0.01,
              ),
              // Grid of liked profiles
              Obx(
                () => controller.isLoading.value
                    ?   const Center(child: CircularProgressIndicator())
                    : Expanded(
                        child: GridView.builder(
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2, // 2 columns in grid
                            crossAxisSpacing: 10.0, // space between columns
                            mainAxisSpacing: 10.0, // space between rows
                            childAspectRatio:
                                0.7, // adjust to control card height/width
                          ),
                          itemCount : controller.likeProfile.length, // For demonstration purposes, adjust this to match the number of profiles
                          itemBuilder: (context, index) {
                            OverallModel overallModel = controller.likeProfile[index];
                            var user_data = overallModel.userData;

                            return LikedUserProfileWidget(
                              borderRadius: 15.0, // Rounder corners
                              nameFontSize:
                                  14.0, // Font size optimized for smaller card
                              locationFontSize: 10.0, // Location font size
                              detailsFontSize: 10.0, // Details font size
                              buttonSize:
                                  50.0, // Adjust button size to match grid
                              buttonIconSize: 24.0, // Adjust button icon size
                              name: user_data.name?? 'unknown',  // Accessing user data
                              location: user_data.address?? 'unknown',
                              details:  user_data.email?? 'unknown',
                              imageUrl: user_data.userImage ?? 'https://lh3.googleusercontent.com/a/ACg8ocKShIEQMlOjJ1F9mZMdsMDVNfNqOviKSWWSL5IRUxTB3X5tovU=s96-c',
                              likedOverallModel : overallModel,
                            );
                          },
                        ),
                      ),
              ),
            ],
          ) :  Column(
              children: [
                // Header or description
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
                  child: Text(
                    'Explore the Flats of users',
                    textAlign: TextAlign.center,
                    style: theme.textTheme.bodyMedium?.copyWith(color: Colors.grey),
                  ),
                ),
                SizedBox(
                  height: height * 0.01,
                ),
                // Grid of liked profiles
                Obx(
                      () => controller.isLoadingFlat.value
                      ?   const Center(child: CircularProgressIndicator())
                      : Expanded(
                    child: GridView.builder(
                      gridDelegate:
                      const SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2, // 2 columns in grid
                        crossAxisSpacing: 10.0, // space between columns
                        mainAxisSpacing: 10.0, // space between rows
                        childAspectRatio:
                        0.7, // adjust to control card height/width
                      ),
                      itemCount : controller.flatsOverallModels.length, // For demonstration purposes, adjust this to match the number of profiles
                      itemBuilder: (context, index) {
                        FlatOverallModel flatOverallModels = controller.flatsOverallModels[index];


                        return LikedFlatsCardWidget(
                          borderRadius: 15.0, // Rounder corners
                          flatTypeFontSize:
                          14.0, // Font size optimized for smaller card
                          locationFontSize: 10.0, // Location font size
                          rentFontSize: 10.0, // Details font size
                          buttonSize:
                          50.0, // Adjust button size to match grid
                          buttonIconSize: 24.0, // Adjust button icon size
                          flatType: flatOverallModels.listYourFlat.flatType?? 'unknown',  // Accessing user data
                          location: flatOverallModels.overrallModel.tellUsAboutYourself.location?? 'unknown',
                          rent:  flatOverallModels.listYourFlat.rentPerPerson?? 'unknown',
                          listedBy:  flatOverallModels.overrallModel.tellUsAboutYourself.fullName?? 'unknown',
                          imageUrl: flatOverallModels.listYourFlat.personalImages?[0] ?? 'https://lh3.googleusercontent.com/a/ACg8ocKShIEQMlOjJ1F9mZMdsMDVNfNqOviKSWWSL5IRUxTB3X5tovU=s96-c',
                          flatOverallModel : flatOverallModels,
                        );
                      },
                    ),
                  ),
                ),
              ],
            ),
        ),
      ),
    );
  }
}
