
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:get/get_core/src/get_main.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_rx/src/rx_types/rx_types.dart';
import 'package:get/get_state_manager/src/simple/get_controllers.dart';
import 'package:intl/intl.dart';
import 'package:roomate/core/common/controller/current_user_controller.dart';
import 'package:roomate/core/routes/route_constant.dart';

import '../../../commonModals/chatRoomModel.dart';
import '../../../commonModals/user_model/userModel.dart';
import '../../../data/models/overrall_model.dart';
import '../../../repository/chatRepo.dart';
import '../../../repository/userRepository.dart';

class ChatController extends GetxController {
  BuildContext context ;
  ChatController(this.context) ;

  // RxList<UserModel> newConnectionList = <UserModel>[].obs;
  RxList<OverallModel> newConnectionList = <OverallModel>[].obs;
  CurrentUserController currentUserController = Get.put(CurrentUserController());
  RxBool isLoading = false.obs;
  RxBool isInitilized = false.obs;

  Future getNewConnections(BuildContext context) async{
    isLoading.value = true;
    ChatRepository().getMatchedUserListStream().listen((matchesList) async {
      try {
        newConnectionList.clear();
        // print('------------length---${matchesList.length}');

        for (String matchedUserId in matchesList) {
          print('88888888');
           OverallModel? matchedUser = await UserRepository().fetchUserById(matchedUserId, context);
          if (matchedUser != null) {
            newConnectionList.value.add(matchedUser);
          }
        }
        // newConnectionList.add(currentUserController.currentUserData.value!);

        // print('New connections list  : ${newConnectionList.length} users found ');
        newConnectionList.refresh();
        if (newConnectionList.isNotEmpty) {
          // print('First new connection: ${newConnectionList[0].tellUsAboutYourself.fullName}');
        }
      } catch (e,stackTrace) {
        print('Error fetching new connections: $e $stackTrace');
      }
      isLoading.value = false;
    }).onError((error,stackTrace) {
      print('Failed to get new connection list: $error $stackTrace');
      isLoading.value = false;
    });
  }

  // Future<void> getNewConnections() async {
  //   isLoading.value = true;
  //   try {
  //     newConnectionList.clear();
  //     UserRepository().getCurrentUser().then((currentUser) async {
  //       if (currentUser != null) {
  //         List<String> matchesList = currentUser.matchedUserList;
  //
  //         for (String matchedUserId in matchesList) {
  //           UserModel? matchedUser =
  //               await UserRepository().getUserById(matchedUserId);
  //           if (matchedUser != null) {
  //             newConnectionList.value.add(matchedUser);
  //           }
  //         }
  //         print(
  //             'New connections list: ${newConnectionList.length} users found');
  //         if (newConnectionList.isNotEmpty) {
  //           print('First new connection: ${newConnectionList[0].name}');
  //         }
  //         isLoading.value = false;
  //       } else {
  //         print('Current user is null');
  //         isLoading.value = false;
  //       }
  //     }).catchError((error) {
  //       print('Failed to get new connection list: $error');
  //       isLoading.value = false;
  //     });
  //   } catch (e) {
  //     print('Error fetching new connections: $e');
  //     isLoading.value = false;
  //   }
  // }
  // var oppositeUsers = <UserModel>[].obs;

  var chatsRoom = <ChatRoomModel>[].obs;
  final ChatRepository chatRepository = ChatRepository();
  final UserRepository userRepository = UserRepository();
  RxList<ChatRoomDisplayModel> chatRoomDisplayList =
      <ChatRoomDisplayModel>[].obs;

  Future<void> loadChatRoomsInRealTime(BuildContext context) async {

    try {
      chatRepository
          .streamChatRoomsForCurrentUser()
          .listen((fetchedChats) async {
            // print("-----..--- ${fetchedChats.length} ----");
        // UserModel? currentUser = await userRepository.getCurrentUser(context);
        OverallModel? currentUser =  currentUserController.currentUserData.value;

        if (currentUser == null) {
          print('Current user is null');
          return;
        }

        // Process each chat room in the stream
        for (var chatRoom in fetchedChats) {
          // Find the opposite participant
          var oppositeParticipant = chatRoom.participants!.firstWhere(
              (participant) => participant.userId != currentUser.userData.userId);

          // Fetch the opposite user's details
          OverallModel? oppositeUser =
              await userRepository.fetchUserById(oppositeParticipant.userId,context);
          if (oppositeUser != null) {
            // Calculate unread message count
            int unreadCount = await chatRepository.getUnreadMessageCount(
                chatRoom.chatRoomId!, currentUser.userData.userId);

            // Check if the chat room already exists in the display list
            int existingIndex = chatRoomDisplayList.indexWhere((display) =>
                display.chatRoom.chatRoomId == chatRoom.chatRoomId);

            ChatRoomDisplayModel updatedChatDisplay = ChatRoomDisplayModel(
              chatRoom: chatRoom, // Passing the full ChatRoomModel
              userName: oppositeUser.tellUsAboutYourself.fullName,
              userProfileUrl: oppositeUser.profilePic ?? oppositeUser.userData.userImage ??
                   'https://via.placeholder.com/150',
              unreadCount: unreadCount,
              overallModel: oppositeUser,
            );

            if (existingIndex != -1) {
              // If the chat room exists, update the necessary fields
              var existingChatDisplay = chatRoomDisplayList[existingIndex];

              // Only update the last message and unread count if they are different
              if (existingChatDisplay.lastMessage !=
                      updatedChatDisplay.lastMessage ||
                  existingChatDisplay.unreadCount !=
                      updatedChatDisplay.unreadCount ||
                  existingChatDisplay.lastMessageTime !=
                      updatedChatDisplay.lastMessageTime) {
                chatRoomDisplayList[existingIndex] = updatedChatDisplay;
              }
            } else {
              // If the chat room does not exist, add it
              chatRoomDisplayList.add(updatedChatDisplay);
            }
          }
        }

        chatRoomDisplayList.sort((a, b) {
          DateTime aTime =
              DateTime.tryParse(a.lastMessageTime) ?? DateTime(1970);
          DateTime bTime =
              DateTime.tryParse(b.lastMessageTime) ?? DateTime(1970);
          return bTime.compareTo(aTime); // Latest message first
        });
      });
    } catch (e) {
      print('Error loading chat rooms in real-time: $e');
    }
  }

  // void loadChatRoomsInRealTime() {
  //   try {
  //     chatRepository.streamChatRoomsForCurrentUser().listen((fetchedChats) async {
  //       UserModel? currentUser = await userRepository.getCurrentUser();
  //       if (currentUser == null) {
  //         print('Current user is null');
  //         return;
  //       }
  //       chatRoomDisplayList.clear();
  //       fetchedChats.sort((a, b) {
  //               DateTime aTime = DateTime.tryParse(a.lastMessage?.createdAt ?? '') ?? DateTime(1970);
  //               DateTime bTime = DateTime.tryParse(b.lastMessage?.createdAt ?? '') ?? DateTime(1970);
  //               return bTime.compareTo(aTime); // Latest message first
  //             });
  //       for (var chatRoom in fetchedChats) {
  //         var oppositeParticipant = chatRoom.participants!.firstWhere(
  //             (participant) => participant.userId != currentUser.uid);
  //         UserModel? oppositeUser =
  //             await userRepository.getUserById(oppositeParticipant.userId);
  //         if (oppositeUser != null) {
  //           int unreadCount = await chatRepository.getUnreadMessageCount(chatRoom.chatRoomId!, currentUser.uid);
  //           ChatRoomDisplayModel chatDisplay = ChatRoomDisplayModel(
  //             chatRoom: chatRoom, // Passing the full ChatRoomModel
  //             userName: oppositeUser.name,
  //             userProfileUrl: oppositeUser.profilePhotoUrls.isNotEmpty
  //                 ? oppositeUser.profilePhotoUrls.first
  //                 : 'https://via.placeholder.com/150',
  //             unreadCount:
  //                 unreadCount, // Fetch unread message count from repository
  //           );
  //
  //           chatRoomDisplayList.add(chatDisplay);
  //         }
  //       }
  //
  //       // Sort the display list by the latest message time
  //       chatRoomDisplayList.sort((a, b) {
  //         DateTime aTime =
  //             DateTime.tryParse(a.lastMessageTime) ?? DateTime(1970);
  //         DateTime bTime =
  //             DateTime.tryParse(b.lastMessageTime) ?? DateTime(1970);
  //         return bTime.compareTo(aTime); // Latest message first
  //       });
  //     });
  //   } catch (e) {
  //     print('Error loading chat rooms in real-time: $e');
  //   }
  // }

  // void loadChatRooms() async {
  //   try {
  //     UserModel? currentUser = await userRepository.getCurrentUser();
  //     if (currentUser == null) {
  //       print('Current user is null');
  //       return;
  //     }
  //     // Fetch the current user's chat rooms
  //     List<ChatRoomModel> fetchedChats = await chatRepository.getChatRoomsForCurrentUser();
  //     fetchedChats.sort((a, b) {
  //       DateTime aTime = DateTime.tryParse(a.lastMessage?.createdAt ?? '') ?? DateTime(1970);
  //       DateTime bTime = DateTime.tryParse(b.lastMessage?.createdAt ?? '') ?? DateTime(1970);
  //       return bTime.compareTo(aTime); // Latest message first
  //     });
  //     chatRoomDisplayList.clear(); // Clear the existing list before updating
  //     for (var chatRoom in fetchedChats) {
  //       // Find the opposite participant (the other user in the chat room)
  //       var oppositeParticipant = chatRoom.participants!
  //           .firstWhere((participant) => participant.userId != currentUser.uid);
  //
  //       // Fetch the opposite user's details
  //       UserModel? oppositeUser = await userRepository.getUserById(oppositeParticipant.userId);
  //
  //       if (oppositeUser != null) {
  //         // Determine if the last message was seen by the current user
  //         bool isSeen = chatRoom.lastMessage?.senderID == currentUser.uid;
  //
  //         // Calculate unread message count (you will need logic to fetch the actual unread count)
  //         int unreadCount = 5;
  //
  //         ChatRoomDisplayModel chatDisplay = ChatRoomDisplayModel(
  //           chatRoom: chatRoom, // Passing the full ChatRoomModel
  //           userName: oppositeUser.name,
  //           userProfileUrl: oppositeUser.profilePhotoUrls.isNotEmpty
  //               ? oppositeUser.profilePhotoUrls.first
  //               : 'https://via.placeholder.com/150',
  //           unreadCount: unreadCount, // Fetch unread message count from repository
  //         );
  //
  //         // Add the display model to the list
  //         chatRoomDisplayList.add(chatDisplay);
  //       }
  //     }
  //     chatRoomDisplayList.sort((a, b) {
  //       DateTime aTime = DateTime.tryParse(a.lastMessageTime) ?? DateTime(1970);
  //       DateTime bTime = DateTime.tryParse(b.lastMessageTime) ?? DateTime(1970);
  //       return bTime.compareTo(aTime); // Latest message first
  //     });
  //   } catch (e) {
  //     print('Error loading chat rooms: $e');
  //   }
  // }

  Future createChatRoom(String userID, String UserName) async {
    try {
      ChatRepository().createChatRoom(userID).then((value) {
        print('Chat Room created successfully with ID: $value');
        // Get.toNamed(
        //   RouteConstants.CHATE_DETAIL_SCREEN,
        //   arguments: {'Value': value, 'UserName': UserName},
        // );
      }).catchError((e) {
        print('Error creating chat room with participants: $e');
      });
    } catch (e) {
      print('Error creating chat room with participants: $e');
    }
  }

  String formatMessageDateTime(String messageDateTime) {
    DateTime now = DateTime.now();
    DateTime messageDate = DateTime.parse(messageDateTime);

    // Check if the message is today
    if (now.day == messageDate.day &&
        now.month == messageDate.month &&
        now.year == messageDate.year) {
      return DateFormat.jm().format(messageDate); // Show only time, e.g., 12:47 PM
    }

    // Check if the message is from yesterday
    DateTime yesterday = now.subtract(Duration(days: 1));
    if (yesterday.day == messageDate.day &&
        yesterday.month == messageDate.month &&
        yesterday.year == messageDate.year) {
      return "Yesterday";
    }

    // Check if the message is within this week
    if (now.difference(messageDate).inDays < 7 &&
        now.weekday >= messageDate.weekday) {
      return DateFormat.EEEE().format(messageDate); // Show day name, e.g., Monday, Tuesday
    }

    // If older than a week, show date in 'MM/dd/yyyy' format
    return DateFormat.yMMMd().format(messageDate); // Show date, e.g., Oct 3, 2024
  }

  // @override
  // Future<void> onInit() async {
  //
  //   super.onInit();
  //  // initialisation();
  //
  // }

  Future<void> initialisation()async {
    isInitilized.value = false;
    await getNewConnections(context);
    await loadChatRoomsInRealTime(context);
    await Get.delete<CurrentUserController>();
    await currentUserController.fetchUserDataUid(context);
    Future.delayed(Duration(seconds: 1),(){
      isInitilized.value = true;
    });
    log("--------------------------controller intitiliazation");
  }
//

  var connections = List.generate(
    7,
    (index) => 'assets/images/new_connection_user.png',
  ).obs;
}

// void loadChatRooms() async {
//   try {
//     UserModel? currentUser = await userRepository.getCurrentUser();
//     if (currentUser == null) {
//       print('Current user is null');
//       return;
//     }
//
//     List<ChatRoomModel> fetchedChats = await chatRepository.getChatRoomsForCurrentUser();
//     chatsRoom.assignAll(fetchedChats);
//
//     // Fetch opposite user details for each chat room
//     for (var chatRoom in chatsRoom) {
//       var oppositeParticipant = chatRoom.participants!
//           .firstWhere((participant) => participant.userId != currentUser.uid);
//
//       UserModel? oppositeUser = await userRepository.getUserById(oppositeParticipant.userId);
//       if (oppositeUser != null) {
//         oppositeUsers.add(oppositeUser);  // Store opposite user details
//       }
//     }
//   } catch (e) {
//     print('Error loading chat rooms: $e');
//   }
// }
// void loadChatRooms() async {
//   try {
//     List<ChatRoomModel> fetchedChats =
//     await chatRepository.getChatRoomsForCurrentUser();
//     chatsRoom.assignAll(fetchedChats);
//   } catch (e) {
//     print('Error loading chat rooms: $e');
//   }
// }
// Future<void> getNewConnections() async {
//   isLoading.value = true;
//   try {
//     newConnectionList.clear();
//     UserRepository().getCurrentUser().then((currentUser) async {
//       if (currentUser != null) {
//         List<String> allLikedUsers = currentUser.likedUsers;
//         List<String> allSuperLikedUsers = currentUser.superLike;
//         for (String likedUserId in allLikedUsers) {
//           if (currentUser.likedBy.contains(likedUserId)) {
//             UserModel? likedUser =
//                 await UserRepository().getUserById(likedUserId);
//             if (likedUser != null) {
//               newConnectionList.value.add(likedUser);
//             }
//           }
//         }
//         for (String superLikedUserId in allSuperLikedUsers) {
//           if (currentUser.superLikeBy.contains(superLikedUserId)) {
//             UserModel? superLikedUser =
//                 await UserRepository().getUserById(superLikedUserId);
//             if (superLikedUser != null) {
//               newConnectionList.value.add(superLikedUser);
//             }
//           }
//         }
//         print(
//             'New connections list: ${newConnectionList.length} users found');
//         print('New connections list: ${newConnectionList[0].name}');
//         isLoading.value = false;
//       } else {
//         print('Current user is null');
//         isLoading.value = false;
//       }
//     }).catchError((error) {
//       print('Failed to get new connection list: $error');
//       isLoading.value = false;
//     });
//   } catch (e) {
//     print('Error fetching new connections: $e');
//     isLoading.value = false;
//   }
// }
// var chats = <Chat>[
//   Chat(
//       name: 'Margaret',
//       message: 'Haha, yes I\'ve seen your profile...',
//       time: '09:41',
//       imageUrl: 'assets/images/chat_user.png',
//       unreadCount: 1),
//   Chat(
//       name: 'Aurora',
//       message: 'Wow, this is really epic 🔥',
//       time: '08:54',
//       imageUrl: 'assets/images/chat_user.png',
//       unreadCount: 5),
//   Chat(
//       name: 'Victoria',
//       message: 'Thank you so much andrew🔥',
//       time: '01:27',
//       imageUrl: 'assets/images/chat_user.png',
//       unreadCount: 0),
//   Chat(
//       name: 'Victoria',
//       message: 'Wow love it! ❤️',
//       time: 'Yesterday',
//       imageUrl: 'assets/images/chat_user.png',
//       unreadCount: 1),
// ].obs;
