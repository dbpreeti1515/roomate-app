
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:roomate/data/models/flat_overall_model.dart';
import 'package:roomate/data/models/overrall_model.dart';
import 'package:roomate/features/liked_user/controller/liked_user_controller.dart';
import 'package:roomate/features/liked_user/widget/liked_flats_card_widget.dart';
import '../../../core/components/text/my_textfont.dart';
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
    controller.fetchUserDataUid(context) ;
  }

  RefreshController _refreshController =
  RefreshController(initialRefresh: false);

  void _onRefresh() async{

    controller.fetchUserDataUid(context) ;

    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use refreshFailed()
    _refreshController.refreshCompleted();
  }

  void _onLoading() async{
    // monitor network fetch
    await Future.delayed(Duration(milliseconds: 1000));
    // if failed,use loadFailed(),if no data return,use LoadNodata()

    if(mounted)
      setState(() {

      });
    _refreshController.loadComplete();
  }

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    final height = MediaQuery.of(context).size.width;
    return Scaffold(
      appBar: AppBar(
        title: Container(
          margin: EdgeInsets.only(top: 30),
          child: Center(
            child: RichText(
              text: TextSpan(
                children: [
                  const TextSpan(
                    text: 'Liked ',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: Colors.black, // Default text color
                    ),
                  ),
                  TextSpan(
                    text: 'Roomie',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      color: theme.primaryColor, // Highlighted color
                    ),
                  ),
                ],
              ),
            ),
          ),
        )
        ,
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: SmartRefresher(
        enablePullDown: true,
        enablePullUp: true,
        // header: WaterDropHeader(),
        controller: _refreshController,
        onRefresh: _onRefresh,
        onLoading: _onLoading,

        child: Padding(
          padding: EdgeInsets.all(8.0),
          child: Column(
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
                    :controller.likeProfile.value.isEmpty ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: height * 0.3,
                    ),
                    Center(
                      child: SvgPicture.asset(
                        'assets/svg/icons/empty-box.svg',
                        width: width * 0.3,
                      ),
                    ),
                    MySubHeadingText(
                      text: 'No Profile available' ,
                      fontSize: width * 0.036,
                      fontWeight: FontWeight.w600,
                      color: Colors.black,
                    ),
                  ],
                ) : Expanded(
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
                        imageUrl: overallModel.profilePic  ??overallModel.tellUsAboutYourself.personalImages.first ?? user_data.userImage ?? 'https://lh3.googleusercontent.com/a/ACg8ocKShIEQMlOjJ1F9mZMdsMDVNfNqOviKSWWSL5IRUxTB3X5tovU=s96-c',
                        likedOverallModel : overallModel,
                      );
                    },
                  ),
                ),
              ),
            ],
          ) ,
        ),
      ),
    );
  }
}
