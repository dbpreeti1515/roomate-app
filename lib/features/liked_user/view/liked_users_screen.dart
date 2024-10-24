import 'package:flutter/material.dart';
import '../widget/liked_users_profile_widget.dart';

class LikedUsersScreen extends StatelessWidget {
  const LikedUsersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Liked Profiles',
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          children: [
            // Header or description
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
              child: Text(
                'Explore the profiles of users interested in sharing a space with you.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16, color: Colors.grey),
              ),
            ),
            // Grid of liked profiles
            Expanded(
              child: GridView.builder(
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, // 2 columns in grid
                  crossAxisSpacing: 10.0, // space between columns
                  mainAxisSpacing: 10.0,  // space between rows
                  childAspectRatio: 0.7,   // adjust to control card height/width
                ),
                itemCount: 4, // For demonstration purposes, adjust this to match the number of profiles
                itemBuilder: (context, index) {
                  return const LikedUserProfileWidget(
                    borderRadius: 15.0,     // Rounder corners
                    nameFontSize: 18.0,     // Font size optimized for smaller card
                    locationFontSize: 14.0, // Location font size
                    detailsFontSize: 12.0,  // Details font size
                    buttonSize: 50.0,       // Adjust button size to match grid
                    buttonIconSize: 24.0,   // Adjust button icon size
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
