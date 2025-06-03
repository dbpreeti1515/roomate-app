
import 'dart:developer';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/data/models/overrall_model.dart';

import '../commonModals/commentModel.dart';
import '../commonModals/hobbiesModel.dart';
import '../commonModals/user_model/matchPreferencesModel.dart';
import '../commonModals/user_model/userModel.dart';
import '../core/snackBar/mySncakBar.dart';

import 'auth_repository.dart';


class UserRepository {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;
  final FirebaseAuth _auth = FirebaseAuth.instance;


  Future<void> updateIsOnCall(String userId, bool isOnCall) async {
    try {
      // Reference to the user document in Firestore
      DocumentReference userRef = _firestore.collection('users').doc(userId);

      // Update the 'isOnCall' field
      await userRef.update({
        'isOnCall': isOnCall,
      });

      print("User's isOnCall status updated to: $isOnCall");
    } catch (e) {
      print("Failed to update isOnCall: $e");
    }
  }

  Future<bool> getIsOnCallStatusForCurrentUser() async {
    try {
      // Get the current user from FirebaseAuth
      User? currentUser = _auth.currentUser;

      // Check if the user is logged in
      if (currentUser != null) {
        // Fetch the user's document from Firestore
        DocumentSnapshot userDoc = await _firestore.collection('users').doc(currentUser.uid).get();

        // Check if the document exists
        if (userDoc.exists) {
          // Get the 'isOnCall' field value
          bool isOnCall = userDoc.get('isOnCall') ?? false;  // Default to false if the field is null
          return isOnCall;
        } else {
          print('User not found');
          return false;
        }
      } else {
        print('No current user logged in');
        return false;
      }
    } catch (e) {
      print('Failed to get isOnCall status: $e');
      return false;
    }
  }

  Future<OverallModel?> getCurrentUser(BuildContext context) async {
    try {
      String? currentUserId = _auth.currentUser?.uid;
      if (currentUserId == null) {
        MySnackBar.showError(message: 'No user is currently logged in.', context: context);
        return null;
      }
      // Fetch the user data by userId using the existing getUserById function
      return await fetchUserById(currentUserId, context);
      return null;
    } catch (e) {
      MySnackBar.showError(message: 'Error fetching current user: $e', context: context);
      return null;
    }
  }






  Future<List<Hobby>> fetchHobbiesFromFirestore() async {
    List<Hobby> hobbiesList = [];

    try {
      // Fetching hobbies from the "hobbies" collection and "user_hobbies" document
      DocumentSnapshot hobbiesDocument = await FirebaseFirestore.instance
          .collection('hobbies')
          .doc('user_hobbies')
          .get();

      if (hobbiesDocument.exists) {
        print("______________________***********///////");
        Map<String, dynamic> data = hobbiesDocument.data() as Map<String, dynamic>;
        if (data.containsKey('Hobbies')) {
          List<dynamic> hobbiesArray = data['Hobbies'];
          for (var hobbyMap in hobbiesArray) {
            hobbiesList.add(Hobby.fromFirestore(hobbyMap));
          }
        }
      }
    } catch (e) {
      print("Error fetching hobbies: $e");
    }
print(hobbiesList);
    return hobbiesList;
  }

  // // Function to fetch user data by userId and map it to UserModel
  // Future<UserModel?> getUserById(String userId,BuildContext context) async {
  //   try {
  //     DocumentSnapshot userDoc = await _firestore.collection('Users').doc(userId).get();
  //
  //     if (userDoc.exists) {
  //       Map<String, dynamic> userData = userDoc.data() as Map<String, dynamic>;
  //       UserModel userModel ;
  //       return UserModel.fromMap(userData); // Convert Firestore document to UserModel
  //     } else {
  //       MySnackBar.showError(message: 'User not found', context: context);
  //       return null;
  //     }
  //   } on FirebaseException catch (e) {
  //     // Firebase-specific exceptions
  //     if (e.code == 'permission-denied') {
  //       MySnackBar.showError(message: 'Permission denied. You do not have access to this data.',context:context);
  //     } else if (e.code == 'not-found') {
  //       MySnackBar.showError(message: 'User data not found.', context: context);
  //     } else {
  //       MySnackBar.showError(message: 'An error occurred while fetching user data: ${e.message}', context: context);
  //     }
  //     return null;
  //   } catch (e) {
  //     // General exceptions
  //     MySnackBar.showError(message: 'Unexpected error: $e', context: context);
  //     return null;
  //   }
  // }


  /// Fetch the current user's data, including liked profiles, and add user data for each liked profile
  Future<OverallModel?> fetchUserById(String userId,BuildContext context) async {
    // await printJson(context);

    try {
      User? currentUser = FirebaseAuth.instance.currentUser;
      if (currentUser == null) {
        MySnackBar.showError(message:"User is not authenticated", context: context);
        return null;
      }


        // Fetch liked user data
        DocumentSnapshot docSnapshot = await FirebaseFirestore.instance
            .collection('Users')
            .doc(userId)
            .get();

        if (docSnapshot.exists) {
          Map<String, dynamic> userData = docSnapshot.data() as Map<String, dynamic>;

          // // Add the user data to the liked profile
          // likedProfile['userData'] = likedUserData;
          Map<String, dynamic> jsonEncodableData = _convertToJsonEncodable(userData);

          // print("--------------------------------------------");
          // log("${jsonEncodableData}");
          // print("--------------------------------------------");

          OverallModel parsedLikedProfile = OverallModel.fromJson(jsonEncodableData);

          if(parsedLikedProfile.deactivate ?? false){return null;}
          return parsedLikedProfile;
        }

    } on FirebaseException catch (e) {
      // Firebase-specific exceptions
      if (e.code == 'permission-denied') {
        MySnackBar.showError(message: 'Permission denied. You do not have access to this data.',context:context);
      } else if (e.code == 'not-found') {
        MySnackBar.showError(message: 'User data not found.', context: context);
      } else {
        MySnackBar.showError(message: 'An error occurred while fetching user data: ${e.message}', context: context);
      }
      return null;
    } catch (e) {
      // General exceptions
      MySnackBar.showError(message: 'Unexpected error: $e', context: context);
      return null;
    }

  }

  /// Helper function to recursively convert Timestamp objects to DateTime strings
  Map<String, dynamic> _convertToJsonEncodable(Map<String, dynamic> data) {
    return data.map((key, value) {
      if (value != null && value is Timestamp) {
        // Convert Timestamp to ISO8601 string
        return MapEntry(key, value.toDate().toIso8601String());
      } else if (value is Map) {
        // Cast value to Map<String, dynamic> before calling the function recursively
        return MapEntry(key, _convertToJsonEncodable(value as Map<String, dynamic>));
      } else if (value is List) {
        // Handle list items that might contain Timestamp objects or other nested maps
        return MapEntry(key, value.map((item) {
          if (item is Timestamp) {
            return item.toDate().toIso8601String();
          } else if (item is Map) {
            // Cast item to Map<String, dynamic> before calling recursively
            return _convertToJsonEncodable(item as Map<String, dynamic>);
          } else {
            return item;
          }
        }).toList());
      } else {
        // Return the value as is if no conversion is needed
        return MapEntry(key, value);
      }
    });
  }



  // Function to save or update user data
  Future<void> saveUser(UserModel userModel, String userId,BuildContext context) async {
    try {
      await _firestore.collection('users').doc(userId).set(userModel.toMap());
      MySnackBar.showSuccess(message: 'User data saved successfully', context: context);
    } on FirebaseException catch (e) {
      // Firebase-specific exceptions
      if (e.code == 'permission-denied') {
        MySnackBar.showError(message: 'Permission denied. You do not have access to save this data.', context: context);
      } else if (e.code == 'resource-exhausted') {
        MySnackBar.showError(message: 'Quota exceeded. Try again later.', context: context);
      } else {
        MySnackBar.showError(message: 'Error saving user data: ${e.message}', context: context);
      }
    } catch (e) {
      // General exceptions
      MySnackBar.showError(message: 'Unexpected error: $e', context: context);
    }
  }

  // Function to update specific user fields
  Future<void> updateUser(String userId, Map<String, dynamic> updatedData,BuildContext context) async {
    try {
      await _firestore.collection('users').doc(userId).update(updatedData);
      MySnackBar.showSuccess(message: 'User data updated successfully', context: context);
    } on FirebaseException catch (e) {
      // Firebase-specific exceptions
      if (e.code == 'not-found') {
        MySnackBar.showError(message: 'User not found.', context: context);
      } else if (e.code == 'permission-denied') {
        MySnackBar.showError(message: 'Permission denied. You cannot update this data.', context: context);
      } else {
        MySnackBar.showError(message: 'Error updating user data: ${e.message}', context: context);
      }
    } catch (e) {
      // General exceptions
      MySnackBar.showError(message: 'Unexpected error: $e', context: context);
    }
  }

  // Function to delete user data
  Future<void> deleteUser(String userId,BuildContext context) async {
    try {
      await _firestore.collection('users').doc(userId).delete();
      MySnackBar.showSuccess(message: 'User data deleted successfully', context: context);
    } on FirebaseException catch (e) {
      // Firebase-specific exceptions
      if (e.code == 'not-found') {
        MySnackBar.showError(message: 'User not found. Cannot delete.', context: context);
      } else if (e.code == 'permission-denied') {
        MySnackBar.showError(message: 'Permission denied. Cannot delete this data.', context: context);
      } else {
        MySnackBar.showError(message: 'Error deleting user data: ${e.message}', context: context);
      }
    } catch (e) {
      // General exceptions
      MySnackBar.showError(message: 'Unexpected error: $e', context: context);
    }
  }
  // New function to fetch all users and store them in a list
  Future<List<UserModel>> getAllUsersWithCompletedProfiles(BuildContext context) async {
    List<UserModel> userList = [];
    try {
      final String? currentUserId = FirebaseAuth.instance.currentUser?.uid;
     var u =  FirebaseAuthService().getCurrentUser();
      print('Current user ID: $currentUserId');

      if (currentUserId == null) {
        MySnackBar.showError(message: 'Error: Unable to retrieve current user.', context: context);
        return userList;
      }
      QuerySnapshot querySnapshot = await _firestore
          .collection('users')
          .where('profileComplete', isEqualTo: true) // Only query completed profiles
          .get();

      for (var doc in querySnapshot.docs) {
        Map<String, dynamic> userData = doc.data() as Map<String, dynamic>;
        print(userData['uid']);
        print('Document ID: ${doc.id}');
        if (doc.id != currentUserId) { // Filter out current user manually
          userList.add(UserModel.fromMap(userData));
          print('-----------------------------------------');

        }
      }

      return userList;
    } on FirebaseException catch (e) {
      if (e.code == 'permission-denied') {
        MySnackBar.showError(message: 'Permission denied. You do not have access to fetch users.', context: context);
      } else {
        MySnackBar.showError(message: 'Error fetching users: ${e.message}', context: context);
      }
      return userList; // Return an empty list in case of error
    } catch (e) {


      print(StackTrace.fromString(e.toString()));
      MySnackBar.showError(message: 'Unexpected error: $e', context: context);
      return userList; // Return an empty list in case of error
    }
  }

  Future<void> addCommentToImage({
    required String targetUserId, // The ID of the user whose post/image you're commenting on
    required String imageId,
    required String imageUrl,
    required String comment,
    required BuildContext context
  }) async {
    try {
      String? currentUserId = _auth.currentUser?.uid;
      if (currentUserId == null) {
        MySnackBar.showError(message: 'Error: Unable to retrieve current user.', context: context);
        return;
      }
      DocumentReference userCommentDoc = _firestore.collection('comments').doc(targetUserId);
      var serverTimestamp = await _firestore.collection('serverTime').add({ 'timestamp': FieldValue.serverTimestamp() });
      var serverTimestampValue = (await serverTimestamp.get()).data()?['timestamp'];
      CommentModel newComment = CommentModel(
        commenterId: currentUserId,
        commentText: comment,
        timestamp: (serverTimestampValue as Timestamp).toDate(),

      );
      DocumentSnapshot docSnapshot = await userCommentDoc.get();
      if (docSnapshot.exists) {
        Map<String, dynamic> data = docSnapshot.data() as Map<String, dynamic>;
        List<dynamic> images = data['images'] ?? [];
        bool imageFound = false;
        for (var image in images) {
          if (image['imageId'] == imageId) {
            (image['comments'] as List<dynamic>).add(newComment.toMap());
            image['isSeen'] = false;
            imageFound = true;
            break;
          }
        }
        if (!imageFound) {
          images.add(ImageCommentModel(
            imageId: imageId,
            imageUrl: imageUrl,
            comments: [newComment],
            isSeen: false, // Set isSeen to false for the new image
          ).toMap());
        }
        await userCommentDoc.update({'images': images});
      } else {
        await userCommentDoc.set({
          'images': [
            ImageCommentModel(
              imageId: imageId,
              imageUrl: imageUrl,
              comments: [newComment],
            ).toMap()
          ]
        });
      }
      MySnackBar.showSuccess(message: 'Comment added successfully.', context: context);
    } catch (e) {
      print('Error adding comment: $e');
      MySnackBar.showError(message: 'Error adding comment: $e', context: context);
    }
  }



  // Future<void> addCommentToImage({
  //   required String targetUserId, // The ID of the user whose post/image you're commenting on
  //   required String imageId,
  //   required String imageUrl,
  //   required String comment,
  // }) async {
  //   try {
  //     String? currentUserId = _auth.currentUser?.uid;
  //
  //     if (currentUserId == null) {
  //       MySnackBar.showError(message: 'Error: Unable to retrieve current user.');
  //       return;
  //     }
  //     DocumentReference userCommentDoc = _firestore.collection('comments').doc(targetUserId);
  //     var serverTimestamp = await _firestore.collection('serverTime').add({ 'timestamp': FieldValue.serverTimestamp() });
  //     var serverTimestampValue = (await serverTimestamp.get()).data()?['timestamp'];
  //     Map<String, dynamic> newComment = {
  //       'commentText': comment,
  //       'commenterId': currentUserId,
  //       'timestamp': serverTimestampValue,
  //     };
  //     DocumentSnapshot docSnapshot = await userCommentDoc.get();
  //     if (docSnapshot.exists) {
  //       Map<String, dynamic> data = docSnapshot.data() as Map<String, dynamic>;
  //       List<dynamic> images = data['images'] ?? [];
  //       bool imageFound = false;
  //       for (var image in images) {
  //         if (image['imageId'] == imageId) {
  //           (image['comments'] as List<dynamic>).add(newComment);
  //           imageFound = true;
  //           break;
  //         }
  //       }
  //       if (!imageFound) {
  //         images.add({
  //           'imageId': imageId,
  //           'imageURL': imageUrl,
  //           'comments': [newComment],
  //         });
  //       }
  //       await userCommentDoc.update({'images': images});
  //     } else {
  //       await userCommentDoc.set({
  //         'images': [
  //           {
  //             'imageId': imageId,
  //             'imageURL': imageUrl,
  //             'comments': [newComment]
  //           }
  //         ]
  //       });
  //     }
  //
  //     MySnackBar.showSuccess(message: 'Comment added successfully.');
  //   } catch (e) {
  //     print('Error adding comment: $e');
  //     MySnackBar.showError(message: 'Error adding comment: $e');
  //   }
  // }






  Future<void> likeUser(String likedUserId) async {
    try {
      String? currentUserId = _auth.currentUser?.uid;
      if (currentUserId == null) {
        throw Exception("Current user not logged in.");
      }
      DocumentReference currentUserDoc = _firestore.collection('users').doc(currentUserId);
      DocumentReference likedUserDoc = _firestore.collection('users').doc(likedUserId);
      WriteBatch batch = _firestore.batch();
      batch.update(currentUserDoc, {
        'likedUsers': FieldValue.arrayUnion([likedUserId]),
      });
      batch.update(likedUserDoc, {
        'likedBy': FieldValue.arrayUnion([currentUserId]),
      });
      await batch.commit();
      print("User liked successfully.");
    } catch (e) {
      print("Error liking user: $e");
    }
  }



  Future<void> superLikeUser(String superLikedUserId) async {
    try {
      // Get the current user's ID
      String? currentUserId = _auth.currentUser?.uid;
      if (currentUserId == null) {
        throw Exception("Current user not logged in.");
      }

      // Get the current user and superliked user documents
      DocumentReference currentUserDoc = _firestore.collection('users').doc(currentUserId);
      DocumentReference superLikedUserDoc = _firestore.collection('users').doc(superLikedUserId);

      // Perform both updates in a batch to ensure atomicity
      WriteBatch batch = _firestore.batch();

      // Update the current user's superLike list
      batch.update(currentUserDoc, {
        'superLike': FieldValue.arrayUnion([superLikedUserId]),
      });

      // Update the superliked user's superLikeBy list
      batch.update(superLikedUserDoc, {
        'superLikeBy': FieldValue.arrayUnion([currentUserId]),
      });

      // Commit the batch
      await batch.commit();

      print("User superliked successfully.");
    } catch (e) {
      print("Error superliking user: $e");
    }
  }


  Future<void> dislikeUser(String dislikedUserId) async {
    try {
      // Get the current user's ID
      String? currentUserId = _auth.currentUser?.uid;
      if (currentUserId == null) {
        throw Exception("Current user not logged in.");
      }

      // Get the current user document
      DocumentReference currentUserDoc = _firestore.collection('users').doc(currentUserId);

      // Fetch current user data
      DocumentSnapshot currentUserSnapshot = await currentUserDoc.get();
      Map<String, dynamic> currentUserData = currentUserSnapshot.data() as Map<String, dynamic>;

      // Check if dislikedUserId exists in likedBy or superLikeBy
      List<String> likedBy = List<String>.from(currentUserData['likedBy'] ?? []);
      List<String> superLikeBy = List<String>.from(currentUserData['superLikeBy'] ?? []);

      // Prepare updates for Firestore
      Map<String, dynamic> updates = {};

      if (likedBy.contains(dislikedUserId)) {
        updates['likedBy'] = FieldValue.arrayRemove([dislikedUserId]);
      }

      if (superLikeBy.contains(dislikedUserId)) {
        updates['superLikeBy'] = FieldValue.arrayRemove([dislikedUserId]);
      }

      // Add to disLikedUsers list
      updates['disLikedUsers'] = FieldValue.arrayUnion([dislikedUserId]);

      // Apply the updates to the current user document
      await currentUserDoc.update(updates);

      print("User disliked successfully and removed from likedBy/superLikeBy if they existed.");
    } catch (e) {
      print("Error disliking user: $e");
    }
  }



  // Future<void> dislikeUser(String dislikedUserId) async {
  //   try {
  //     // Get the current user's ID
  //     String? currentUserId = _auth.currentUser?.uid;
  //     if (currentUserId == null) {
  //       throw Exception("Current user not logged in.");
  //     }
  //     // Get the current user document
  //     DocumentReference currentUserDoc = _firestore.collection('users').doc(currentUserId);
  //     // Update the current user's disLikedUsers list
  //     await currentUserDoc.update({
  //       'disLikedUsers': FieldValue.arrayUnion([dislikedUserId]),
  //     });
  //
  //     print("User disliked successfully.");
  //   } catch (e) {
  //     print("Error disliking user: $e");
  //   }
  // }




  Future<void> undoActionWithoutTracking(String targetUserId) async {
    try {
      // Get the current user's ID
      String? currentUserId = _auth.currentUser?.uid;
      if (currentUserId == null) {
        throw Exception("Current user not logged in.");
      }

      // Get the current user document
      DocumentReference currentUserDoc = _firestore.collection('users').doc(currentUserId);
      // Get the target user document
      DocumentReference targetUserDoc = _firestore.collection('users').doc(targetUserId);

      // Perform updates in a batch to ensure atomicity
      WriteBatch batch = _firestore.batch();

      // Attempt to remove the target user from the current user's likedUsers, superLike, and disLikedUsers lists
      batch.update(currentUserDoc, {
        'likedUsers': FieldValue.arrayRemove([targetUserId]),
        'superLike': FieldValue.arrayRemove([targetUserId]),
        'disLikedUsers': FieldValue.arrayRemove([targetUserId]),
      });

      // Attempt to remove the current user from the target user's likedBy and superLikeBy lists
      batch.update(targetUserDoc, {
        'likedBy': FieldValue.arrayRemove([currentUserId]),
        'superLikeBy': FieldValue.arrayRemove([currentUserId]),
      });

      // Commit the batch
      await batch.commit();

      print("Undo action completed successfully.");
    } catch (e) {
      print("Error undoing action: $e");
    }
  }

  Future<MatchPreferenceModel?> fetchMatchPreferences(BuildContext context) async {
    try {
      // Get the current user ID
      String userId = _auth.currentUser!.uid;

      // Fetch the document from the match_preferences collection
      DocumentSnapshot doc = await _firestore
          .collection('match_preferences')
          .doc(userId)
          .get();

      // Check if the document exists
      if (doc.exists) {
        // Convert the document data to MatchPreferenceModel
        return MatchPreferenceModel.fromMap(doc.data() as Map<String, dynamic>);
      } else {
        // If the document does not exist, return null or handle accordingly
        MySnackBar.showError(message: 'Match preferences not found', context: context);
        return null;
      }
    } catch (e) {
      print('Error fetching match preferences: $e');
      MySnackBar.showError(message: 'Error fetching match preferences: $e', context: context);
      return null;
    }
  }

  Future<void> updateMatchPreferences(MatchPreferenceModel preferences,BuildContext context) async {
    try {
      // Get the current user ID
      String userId = _auth.currentUser!.uid;

      // Convert MatchPreferenceModel to a map for Firestore
      Map<String, dynamic> preferencesMap = preferences.toMap();

      // Update the Firestore document in the match_preferences collection
      await _firestore.collection('match_preferences').doc(userId).update(preferencesMap);

      MySnackBar.showSuccess(message: 'Match preferences updated successfully', context: context);
    } catch (e) {
      print('Error updating match preferences: $e');
      MySnackBar.showError(message: 'Error updating match preferences: $e', context: context);
    }
  }

}
