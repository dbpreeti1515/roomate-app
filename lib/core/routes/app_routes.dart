import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:roomate/core/routes/route_constant.dart';
import 'package:roomate/data/models/flat_overall_model.dart';
import 'package:roomate/data/models/overrall_model.dart';
import 'package:roomate/data/services/location_rk/address_pickup_screen.dart';
import 'package:roomate/features/chat/views/screen/chat_screen.dart';
import 'package:roomate/features/chateDetailScreen/views/chate_detail_screen_view.dart';
import 'package:roomate/features/explore/view/screen/explore_screen.dart';
import 'package:roomate/features/explore/widget/custom_bottom_bar.dart';
import 'package:roomate/features/flat_personal_profile_screen/view/screen/flat_detail_screen.dart';
import 'package:roomate/features/flat_personal_profile_screen/view/screen/flat_personal_profile_screen.dart';
import 'package:roomate/features/lifestyle_fit/view/lifestyle_fit_screen.dart';
import 'package:roomate/features/list_your_flat_screen/view/screen/list_your_flat_screen.dart';
import 'package:roomate/features/otp_screen/view/otp_screen.dart';
import 'package:roomate/features/profile_multi_screen/account_settings/view/screen/accounts_settings.dart';
import 'package:roomate/features/profile_multi_screen/get_in_touch/view/get_in_touch_screen.dart';
import 'package:roomate/features/profile_multi_screen/instagram_verification/view/screen/instagram_verification_screen.dart';
import 'package:roomate/features/profile_multi_screen/lifestyle_fit_update/controller/lifestyle_fit_update_controller.dart';
import 'package:roomate/features/profile_multi_screen/list_your_flat/view/screen/new_list_your_flat_screen.dart';
import 'package:roomate/features/profile_multi_screen/list_your_flat/view/screen/relist_your_flat_screen.dart';
import 'package:roomate/features/profile_multi_screen/notifications/view/screen/notification_screen.dart';
import 'package:roomate/features/profile_multi_screen/profile_details/view/screen/profile_detail_screen.dart';
import 'package:roomate/features/profile_multi_screen/reset_password_screen/view/screen/reset_password_screen.dart';
import 'package:roomate/features/profile_multi_screen/roomie_preferences_update/view/screen/roomie_preferences_update.dart';
import 'package:roomate/features/profile_multi_screen/set_password/view/screen/set_new_password_screen.dart';
import 'package:roomate/features/roomie_preference/view/roomie_preference_screen.dart';
import 'package:roomate/features/sign_in/view/screen/otp_user_exist_screen.dart';

import 'package:roomate/features/signup_contact/view/screen/signup_contact_screen.dart';
import 'package:roomate/features/splash_screen/view/splash_screen.dart';
import 'package:roomate/features/tell_us_about_yourself/view/screen/tell_us_about_ur_screen.dart';
import 'package:roomate/features/upload_your_profile_pic/view/screen/upload_your_profile_picture_screen.dart';
import 'package:roomate/features/what_are_you_looking_for/view/what_are_you_looking_for_screen.dart';
import 'package:roomate/features/what_are_you_looking_for/view/what_are_you_looking_update.dart';

import '../../features/onboarding_screen/view/onboarding_screen.dart';
import '../../features/privacy_policy/privacy_policy.dart';
import '../../features/profile_multi_screen/gallery/view/screen/gallery_screen.dart';
import '../../features/profile_multi_screen/lifestyle_fit_update/screen/lifestyle_fit_update.dart';
import '../../features/profile_multi_screen/list_your_flat/view/screen/list_your_flat_update.dart';
import '../../features/sign_in/view/screen/apple_name_email_screen.dart';
import '../../features/sign_in/view/screen/signin_screen.dart';
import '../../features/sign_up/view/screen/signup_screen.dart';

class AppRouter {
  static GoRouter router = GoRouter(
      onException: (context, state, router) {
        final uri = state.uri.toString();

        // Ignore the Firebase auth callback route
        if (uri.contains('firebaseauth')) {
          debugPrint('Ignoring Firebase auth redirect: $uri');
          return null; // Returning null prevents navigation error
        }

        // Handle other exceptions
        // return router.go('/');
      },
      routes: [
        // GoRoute(
        //   name: RouteConstants.tell_us_about_ur_screen,
        //   path: AppRoutes.initialRoute,
        //   builder: (context, state) =>   TellMeAboutUrScreen(),
        // ),
        //

        GoRoute(
          name: RouteConstants.splash_screen,
          path: AppRoutes.initialRoute,
          builder: (context, state) => SplashScreen(),
        ),

        GoRoute(
          name: RouteConstants.tell_us_about_ur_screen,
          path: AppRoutes.tell_us_about_ur_screen,
          builder: (context, state) => TellMeAboutUrScreen(),
        ),

        GoRoute(
          name: RouteConstants.onboarding,
          path: AppRoutes.onBoarding,
          builder: (context, state) => const OnboardingScreen(),
        ),

        GoRoute(
          name: RouteConstants.signup,
          path: AppRoutes.signup,
          builder: (context, state) => SignupScreen(),
        ),

        GoRoute(
          name: RouteConstants.signup_contact,
          path: AppRoutes.signup_contact,
          builder: (context, state) => SignupContactScreen(),
        ),

        GoRoute(
          name: RouteConstants.signin_screen,
          path: AppRoutes.signin_screen,
          builder: (context, state) => SigninScreen(),
        ),

        // GoRoute(
        //   name: RouteConstants.tell_us_about_ur_screen,
        //   path: AppRoutes.tell_us_about_ur_screen,
        //   builder: (context, state) =>  TellMeAboutUrScreen(),
        // ),

        GoRoute(
          name: RouteConstants.upload_your_profile_picture_screen,
          path: AppRoutes.upload_your_profile_picture_screen,
          builder: (context, state) => UploadYourProfilePictureScreen(),
        ),

        GoRoute(
          name: RouteConstants.lifestyle_fit_screen,
          path: AppRoutes.lifestyle_fit_screen,
          builder: (context, state) => LifestyleFitScreen(),
        ),

        GoRoute(
          name: RouteConstants.what_are_you_looking_for_screen,
          path: AppRoutes.what_are_you_looking_for_screen,
          builder: (context, state) => WhatAreYouLookingForScreen(),
        ),

        GoRoute(
          name: RouteConstants.list_your_flat_screen,
          path: AppRoutes.list_your_flat_screen,
          builder: (context, state) => ListYourFlatScreen(),
        ),

        GoRoute(
          name: RouteConstants.room_preference_screen,
          path: AppRoutes.room_preference_screen,
          builder: (context, state) => RoomiePreferenceScreen(),
        ),

        GoRoute(
          name: RouteConstants.explore_screen,
          path: AppRoutes.explore_screen,
          builder: (context, state) => ExploreScreen(),
        ),

        GoRoute(
          name: RouteConstants.custom_bottom_bar,
          path: AppRoutes.custom_bottom_bar,
          builder: (context, state) => CustomBottomNavBar(),
        ),

        GoRoute(
          name: RouteConstants.chat_screen,
          path: AppRoutes.chat_screen,
          builder: (context, state) => ChatScreen(),
        ),

        GoRoute(
          name: RouteConstants.profile_detail_screen,
          path: AppRoutes.profile_detail_screen,
          builder: (context, state) => ProfileDetailScreen(),
        ),

        GoRoute(
          name: RouteConstants.gallery_screen,
          path: AppRoutes.gallery_screen,
          builder: (context, state) => GalleryScreen(),
        ),

        // GoRoute(
        //   name: RouteConstants.list_your_flat_profile_screen,
        //   path: AppRoutes.list_your_flat_profile_screen,
        //   builder: (context, state) => ListYourFlatProfileScreen(),
        // ),

        GoRoute(
          name: RouteConstants.notification_screen,
          path: AppRoutes.notification_screen,
          builder: (context, state) => NotificationScreen(),
        ),

        GoRoute(
          name: RouteConstants.account_settings,
          path: AppRoutes.account_settings,
          builder: (context, state) => AccountSettingsScreen(),
        ),

        GoRoute(
          name: RouteConstants.reset_password_screen,
          path: AppRoutes.reset_password_screen,
          builder: (context, state) => ResetPasswordScreen(),
        ),

        GoRoute(
          name: RouteConstants.set_new_password_screen,
          path: AppRoutes.set_new_password_screen,
          builder: (context, state) => SetNewPasswordScreen(),
        ),

        GoRoute(
          name: RouteConstants.get_in_touch_screen,
          path: AppRoutes.get_in_touch_screen,
          builder: (context, state) => GetInTouchScreen(),
        ),

        GoRoute(
          name: RouteConstants.instagram_verification_screen,
          path: AppRoutes.instagram_verification_screen,
          // builder: (context, state) => InstagramVerificationScreen(),
          builder: (context, state) => InstagramVerificationScreen(),
        ),

        GoRoute(
          name: RouteConstants.relist_your_flat_screen,
          path: AppRoutes.relist_your_flat_screen,
          builder: (context, state) => RelistYourFlatScreen(),
        ),

        // GoRoute(
        //     name: RouteConstants.flat_personal_profile_screen,
        //     path: AppRoutes.flat_personal_profile_screen,
        //     builder: (context, state) {
        //       // Check if state.extra is of type OverallModel
        //       if (state.extra is OverallModel) {
        //         final likeProfileData = state.extra as OverallModel;
        //         return FlatPersonalProfileScreen(likeProfileData: likeProfileData);
        //       } else {
        //         // Handle the case where state.extra is not an OverallModel
        //         return Center(
        //             child: Text(
        //           'Error',
        //           style: TextStyle(color: Colors.red, fontSize: 30),
        //         )); // Or any error handling widget
        //       }
        //     }),

        GoRoute(
          name: RouteConstants.flat_personal_profile_screen,
          path: AppRoutes.flat_personal_profile_screen,
          builder: (context, state) {
            // Check if state.extra is a Map with the expected structure
            if (state.extra is Map<String, dynamic>) {
              final extra = state.extra as Map<String, dynamic>;

              // Extract OverallModel and fromScreen from the map
              final likeProfileData = extra['user'] as OverallModel?;
              final fromScreen = extra['fromScreen'] as String?;

              // Validate the extracted values
              if (likeProfileData != null && fromScreen != null) {
                return FlatPersonalProfileScreen(
                  likeProfileData: likeProfileData,
                  fromScreen: fromScreen,
                );
              }
            }

            // Handle the error case if parameters are missing or invalid
            return Center(
              child: Text(
                'Error',
                style: TextStyle(color: Colors.red, fontSize: 30),
              ),
            );
          },
        ),

        // GoRoute(
        //     name: RouteConstants.flat_detail_screen,
        //     path: AppRoutes.flat_detail_screen,
        //     builder: (context, state) {
        //       // Check if state.extra is of type OverallModel
        //       if (state.extra is FlatOverallModel) {
        //         final likeProfileData = state.extra as FlatOverallModel;
        //         return FlatDetailScreen(
        //           flatOverallModel: likeProfileData,
        //         );
        //       } else {
        //         // Handle the case where state.extra is not an OverallModel
        //         return Center(
        //             child: Text(
        //           'Error',
        //           style: TextStyle(color: Colors.red, fontSize: 30),
        //         )); // Or any error handling widget
        //       }
        //     }),

        GoRoute(
          name: RouteConstants.otp_screen,
          path: AppRoutes.otp_screen,
          builder: (context, state) => OtpScreen(),
        ),

        GoRoute(
          name: RouteConstants.otp_user_exist_screen,
          path: AppRoutes.otp_user_exist_screen,
          builder: (context, state) => OtpUserExistScreen(),
        ),

        GoRoute(
          name: RouteConstants.lifestyle_fit_update,
          path: AppRoutes.lifestyle_fit_update,
          builder: (context, state) => LifestyleFitUpdate(),
        ),

        GoRoute(
          name: RouteConstants.roomie_preferences_update,
          path: AppRoutes.roomie_preferences_update,
          builder: (context, state) => RoomiePreferencesUpdate(),
        ),

        GoRoute(
          name: RouteConstants.what_are_you_looking_update,
          path: AppRoutes.what_are_you_looking_update,
          builder: (context, state) => WhatAreYouLookingUpdate(),
        ),

        GoRoute(
          path: AppRoutes.list_your_flat_update,
          name: RouteConstants.list_your_flat_update,
          builder: (context, state) {
            return ListYourFlatUpdateScreen();
          },
        ),

        GoRoute(
          name: RouteConstants.new_list_your_flat_screen,
          path: AppRoutes.new_list_your_flat_screen,
          builder: (context, state) => NewListYourFlatScreen(),
        ),
        // GoRoute(
        //   name: RouteConstants.apple_name_email_screen,
        //   path: AppRoutes.apple_name_email_screen,
        //   builder: (context, state) => AppleNameEmailScreen(),
        // ),

        GoRoute(
          name: RouteConstants.chate_detail_screen_view,
          path: AppRoutes
              .chate_detail_screen_view, // You can define the path for the route here
          builder: (context, state) {
            // Extract parameters from state.extra
            final Map<String, dynamic> arguments =
                state.extra as Map<String, dynamic>;

            final chatRoom = arguments['Value'];
            final userName = arguments['UserName'];
            final myName = arguments['myName'];
            final overallModel = arguments['overallModel'];
            final isUserBlockedYou = arguments['isUserBlockedYou'];
            final areYouBlockedUser = arguments['areYouBlockedUser'];
            return ChateDetailScreenView(
              chatRoom: chatRoom, //
              userName: userName,
              myName: myName,
              overallModel: overallModel, isUserBlockedYou: isUserBlockedYou,
              areYouBlockedUser: areYouBlockedUser,
            );
          },
        ),

        GoRoute(
          name: RouteConstants.privacyPolicy,
          path: AppRoutes.privacyPolicy,
          builder: (context, state) {
            final page_name =
                state.extra is Map ? (state.extra as Map)['page_name'] : '';
            final description =
                state.extra is Map ? (state.extra as Map)['description'] : '';

            return PrivacyPolicy(
              page_name: page_name ?? 'Details',
              description: description ?? '',
            );
          },
        ),
        //     GoRoute(
//       name: RouteConstants.login,
//       path: AppRoutes.login,
//       builder: (context, state) => LoginScreen(),
//     ),
//     // A
//     GoRoute(
//       name: RouteConstants.forgetPassword,
//       path: AppRoutes.forgetPassword,
//       builder: (context, state) => ForgetPasswordScreen(),
//     ),
//     GoRoute(
//       name: RouteConstants.resetPassword,
//       path: AppRoutes.resetPassword,
//       builder: (context, state) => ResetPasswordScreen(),
//     ),
//     GoRoute(
//       path: '/',
//       redirect: (context, state) => '/home',
//     ),
//     GoRoute(
//       path: '/home',
//       name: RouteConstants.bottomNavigation,
//       pageBuilder: (context, state) {
//         // Extract the tab index from query parameters (default to 0 if not present)
//         final tabIndex = int.parse(state.queryParameters['index'] ?? '0') ;
//         return MaterialPage(child: NavigationMenuScreen(initialTabIndex: tabIndex));
//       },
//     ),
//
//
//     GoRoute(
//       name: RouteConstants.serviceScreen,
//       path: AppRoutes.serviceScreen,
//       builder: (context, state) => ServicesScreen(),
//     ),
//     GoRoute(
//       name: RouteConstants.serviceScreenList,
//       path: AppRoutes.serviceScreenList,
//       builder: (context, state) {
//         final services = state.extra as ServiceModal;
//         return ServiceListScreen( services:services,);
//       },
//     ),
//     GoRoute(
//       name: RouteConstants.profileDetailsScreen,
//       path: AppRoutes.profileDetailsScreen,
//       builder: (context, state) => ProfileDetailsScreen(),
//     ),
//     GoRoute(
//       name: RouteConstants.personalInformationScreen,
//       path: AppRoutes.personalInformationScreen,
//       builder: (context, state) => PersonalInformationScreen(),
//     ),
//     GoRoute(
//       name: RouteConstants.postJobScreen,
//       path: AppRoutes.postJobScreen,
//       builder: (context, state) => PostJobScreen(),
//     ),
//
//     GoRoute(
//       name: RouteConstants.upcomingJobsScreen,
//       path: AppRoutes.upcomingJobsScreen,
//       builder: (context, state) => UpcomingJobsScreen(),
//     ),
//     GoRoute(
//       name: RouteConstants.jobRequestScreen,
//       path: AppRoutes.jobRequestScreen,
//       builder: (context, state) => JobsRequestScreen(),
//     ),
//     GoRoute(
//       name: RouteConstants.jobDetailsScreen,
//       path: AppRoutes.jobDetailsScreen,
//       builder: (context, state) => JobDetailsScreen(),
//     ),
//     GoRoute(
//       name: RouteConstants.notificationSettingScreen,
//       path: AppRoutes.notificationSettingScreen,
//       builder: (context, state) => NotificationSettingScreen(),
//     ),
//     GoRoute(
//       name: RouteConstants.ratingScreen,
//       path: AppRoutes.ratingScreen,
//       builder: (context, state) => RatingScreen(),
//     ),
//     GoRoute(
//       name: RouteConstants.servicePartnerScreen,
//       path: AppRoutes.servicePartnerScreen,
//       builder: (context, state) => ServicePartnerScreen(),
//     ),
//     GoRoute(
//       name: RouteConstants.listingScreen,
//       path: AppRoutes.listingScreen,
//       builder: (context, state) => ListingScreen(),
//     ),
//     GoRoute(
//       name: RouteConstants.helpCenterScreen,
//       path: AppRoutes.helpCenterScreen,
//       builder: (context, state) => HelpCenterScreen(),
//     ),
//     GoRoute(
//       name: RouteConstants.contactUsScreen,
//       path: AppRoutes.contactUsScreen,
//       builder: (context, state) => ContactUsScreen(),
//     ),
//     GoRoute(
//       name: RouteConstants.howGastaWorksScreen,
//       path: AppRoutes.howGastaWorksScreen,
//       builder: (context, state) => HowGastaWorksScreen(),
//     ),
//     GoRoute(
//       name: RouteConstants.privacyPolicyScreen,
//       path: AppRoutes.privacyPolicyScreen,
//       builder: (context, state) => PrivacyPolicyScreen(),
//     ),
//
//     GoRoute(
//       name: RouteConstants.termsOfServiceScreen,
//       path: AppRoutes.termsOfServiceScreen,
//       builder: (context, state) => TermsOfServiceScreen(),
//     ),
// GoRoute(
//       name: RouteConstants.giveUsFeedbackScreen,
//       path: AppRoutes.giveUsFeedbackScreen,
//       builder: (context, state) => GiveUsFeedbackScreen(),
//     ),
//     GoRoute(
//       name: RouteConstants.registrationScreen,
//       path: AppRoutes.registrationScreen,
//       builder: (context, state) =>  RegistrationScreen(),
//     ),
//     GoRoute(
//       name: RouteConstants.subscriptionScreen,
//       path: AppRoutes.subscriptionScreen,
//       builder: (context, state) =>  SubscriptionScreen(),
//     ),
//     GoRoute(
//       name: RouteConstants.subscriptionPlanScreen,
//       path: AppRoutes.subscriptionPlanScreen,
//       builder: (context, state) =>  SubscriptionPlanScreen(),
//     ),
//     GoRoute(
//       name: RouteConstants.requestQuoteScreen,
//       path: AppRoutes.requestQuoteScreen,
//       builder: (context, state) =>  RequestQuoteScreen(),
//     ),
      ]);
}
