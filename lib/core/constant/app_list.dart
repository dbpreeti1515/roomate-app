// import 'package:flutter/material.dart';
// import 'package:get/get.dart';
//
//
// class AppList {
//   // -- Bottom Bar Items
//   static List<BottomBarItemModel> bottomBarItems = [
//     BottomBarItemModel(
//       title: "Home",
//       selectedIcon: AppSvg.home,
//       unselectedIcon: AppSvg.home_active,
//     ),
//     BottomBarItemModel(
//       title: "Advertise",
//       selectedIcon: AppSvg.advertise,
//       unselectedIcon: AppSvg.advertise_active,
//     ),
//     BottomBarItemModel(
//       title: "Bookings",
//       selectedIcon: AppSvg.booking,
//       unselectedIcon: AppSvg.booking_active,
//     ),
//     BottomBarItemModel(
//       title: "Active Jobs",
//       selectedIcon: AppSvg.active_job,
//       unselectedIcon: AppSvg.active_job_active,
//     ),
//     BottomBarItemModel(
//       title: "Profile",
//       selectedIcon: AppSvg.profile,
//       unselectedIcon: AppSvg.profile_active,
//     ),
//   ];
//
//
//   static var services = [
//     {'title': 'Air Conditioning', 'icon': AppSvg.ac},
//     {'title': 'Architect', 'icon': AppSvg.architect},
//     {'title': 'Bathroom Fitter', 'icon': AppSvg.bathroom},
//     {'title': 'BER Assessor', 'icon': AppSvg.ber_assessor},
//     {'title': 'Brick Layer', 'icon': AppSvg.brickLayer},
//     {'title': 'Builders', 'icon': AppSvg.builders},
//     {'title': 'Carpenter', 'icon': AppSvg.carpenter},
//     {'title': 'CCTV/Satellite/Alarms', 'icon': AppSvg.cctv},
//     {'title': 'Cleaner', 'icon': AppSvg.clean},
//     {'title': 'Curtains', 'icon': AppSvg.curtains},
//     {'title': 'Mobility Service', 'icon': AppSvg.mobilityService},
//     {'title': 'Drainage Specialist', 'icon': AppSvg.drainageSpecialist},
//     {'title': 'Driveway', 'icon': AppSvg.driveway},
//     {'title': 'Electrician', 'icon': AppSvg.electrician},
//     {'title': 'Electrical Installation', 'icon': AppSvg.electricalInstallation},
//     {'title': 'Energy Efficiency', 'icon': AppSvg.energyEfficiency},
//     {'title': 'Fire Systems', 'icon': AppSvg.fireSystem},
//     {'title': 'Flooring', 'icon': AppSvg.flooring},
//     {'title': 'Future Assembly', 'icon': AppSvg.futureAssembly},
//     {'title': 'Gardener', 'icon': AppSvg.gardening},
//     {
//       'title': 'Installation & Maintenance',
//       'icon': AppSvg.installationMaintainence
//     },
//     {'title': 'Handyman', 'icon': AppSvg.handyman},
//     {'title': 'Heat Pump', 'icon': AppSvg.heatPump},
//     {'title': 'Heating', 'icon': AppSvg.heating},
//     {'title': 'Home Accessibility', 'icon': AppSvg.homeAccessibility},
//     {'title': 'Home Safety', 'icon': AppSvg.houseSafety},
//     {'title': 'Interior Designer', 'icon': AppSvg.interiorDesigner},
//     {'title': 'Kitchen Specialist', 'icon': AppSvg.kitchenSpecialist},
//     {'title': 'Locksmith', 'icon': AppSvg.locksmith},
//     {'title': 'Loft Conversion Specialist', 'icon': AppSvg.loftConversion},
//     {'title': 'Metal Fabricator', 'icon': AppSvg.metalFabricator},
//     {'title': 'Packers & Movers', 'icon': AppSvg.packersMovers},
//     {'title': 'Painting', 'icon': AppSvg.painter},
//     {'title': 'Personal Security', 'icon': AppSvg.personalSecurity},
//     {'title': 'Pest Control', 'icon': AppSvg.pestControl},
//   ].obs;
//
//   static var jobRequests =[
//     {
//       'title': 'Installation of ceiling fans in the living area 150-250 sq. ft',
//       'price': '50',
//       'schedule': 'Aug 29, 2024 | 11:00 AM',
//       'location': '12 Oak Avenue, Dublin, Ireland',
//     },
//     {
//       'title': 'Repair Faulty Electrical Outlets',
//       'price': '90',
//       'schedule': 'Aug 30, 2024 | 01:30 PM',
//       'location': '56 Maple Street, Cork, Ireland',
//     },
//   ].obs;
//
//   static List<Tab> profileDetailsTabs = [
//     const Tab(text: 'Services'),
//     const Tab(text: 'About'),
//     const Tab(text: 'Photos'),
//     const Tab(text: 'Reviews'),
//   ];
//   static var profileDetailsServices = [
//     {
//       'title': 'Circuit Breaker Replacement',
//       'price': '€80/hr',
//       'time': '1hr',
//       'description': 'Professional circuit breaker replacement.',
//       'image': AppImage.circuit, // Placeholder
//     },
//
//     {
//       'title': 'Circuit Breaker Replacement',
//       'price': '€80/hr',
//       'time': '1hr',
//       'description':
//
//       'Professional circuit breaker replacement.',
//       'image': AppImage.circuit, // Placeholder
//     },  {
//       'title': 'Circuit Breaker Replacement',
//       'price': '€80/hr',
//       'time': '1hr',
//       'description': 'Professional circuit breaker replacement.',
//       'image': AppImage.circuit, // Placeholder
//     },
//     // Add more services here
//   ].obs;
//   static List<String>  servicesList = [
//     'Electrical',
//     'Plumbing',
//
//     'Painting',
//     'Heaters & Boilers'
//
//   ];
//   static List<String> rating = [
//     "Recent Review",
//     "Oldest review",
//     "Ratings (highest to lowest)",
//    " Rating (lowest to highest)"
//
//   ];
//   static List<Review>  reviews = [
//   Review(
//   reviewerName: 'Aditi N.',
//   date: 'Jul 21, 2024 • 11:59 am',
//   reviewText: 'Great service, quick response time, and the electrician was very professional. Will definitely use their services again.',
//   rating: 4.5,
//
//   profileImageUrl: AppImage.user_image,
//   ),
//   Review(
//   reviewerName: 'Aditi N.',
//   date: 'Jul 21, 2024 • 11:59 am',
//   reviewText: 'Great service, quick response time, and the electrician was very professional. Will definitely use their services again.',
//   rating: 4.1,
//
//   profileImageUrl: AppImage.user_image,
//   ),
//   // Add more reviews here...
//   ];
//
// }