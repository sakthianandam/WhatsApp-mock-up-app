import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:whats_app/constants/Colors.dart';

final ValueNotifier<Map<String, dynamic>> user =
    ValueNotifier<Map<String, dynamic>>({
      'username': null,
      'email': null,
      'number': null,
      'profile': '',
      'profileBytes': null,
      'desc': '',
    });

List<Map<String, dynamic>> contacts = [
  {
    'name': 'Sankar',
    'number': "+91 00000 11111",
    'status': 'Available',
    'profile': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRv93nbfyGKrWWBKTUYslGHB4tHVwL3CiRpY8uoZEPZBE7qUoQUvId7MP0&s=10",
    'lastMessage': 'See you tomorrow!',
    'time': '09:30 AM',
    'unreadCount': 0,
    'isOnline': true,
    'messages': [
      {
        'message': 'Hey bro!',
        'isMe': false,
        'time': '09:25 AM',
        'status': 'received',
      },
      {
        'message': 'Vanakkam bro!',
        'isMe': true,
        'time': '09:26 AM',
        'status': 'read',
      },
    ],
    'isFavorite': false,
    'isGroup': false,
  },
  {
    'name': 'Rasapa',
    'number': "+91 77777 88888",
    'status': 'Hey there! I am using WhatsApp.',
    'profile': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQxHjOep3MivcOcIG0di37bqtS3h0e76qSqyK0CrMDJ2w&s=10",
    'lastMessage': '',
    'time': '09:30 AM',
    'unreadCount': 0,
    'isOnline': false,
    'messages': [],
    'isFavorite': true,
    'isGroup': false,
  },
  {
    'name': 'Rajesh',
    'number': "+91 12345 67890",
    'status': '👋',
    'profile': "https://gbaike-image.cdn.bcebos.com/9358d109b3de9c82d1584df861dd970a19d8bc3ee50a/9358d109b3de9c82d1584df861dd970a19d8bc3ee50a_3_4?x-bce-process=image/format,f_auto",
    'lastMessage': 'When do we schedule it ?',
    'time': '09:30 AM',
    'unreadCount': 0,
    'isOnline': false,
    'messages': [],
    'isFavorite': true,
    'isGroup': false,
  },
  {
    'name': '',
    'number': "+91 22222 33333",
    'status': 'Available',
    'profile': "https://brightpfp.com/wp-content/uploads/2026/06/Funny-Profile-Picture-Meme-3.webp",
    'lastMessage': 'Good morning',
    'time': '09:30 AM',
    'unreadCount': 0,
    'isOnline': false,
    'messages': [],
    'isFavorite': false,
    'isGroup': false,
  },
  {
    'name': '',
    'number': "+91 23231 23231",
    'status': 'Hey there! I am using WhatsApp.',
    'profile': "https://aestheticpfps.com/wp-content/uploads/2026/06/Meme-Pfp-Pinterest.jpg",
    'lastMessage': "yes you may proceed",
    'time': '09:30 AM',
    'unreadCount': 0,
    'isOnline': false,
    'messages': [],
    'isFavorite': true,
    'isGroup': false,
  },
  {
    'name': "Henry",
    'number': "+91 25364 01235",
    'status': ':)',
    'profile': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRopmTqvf2AyxqLKMV8Dp1wzBf7VjSxEpQCCoopQ_9yKtrtcgRylBcX-Wg&s=10",
    'lastMessage': 'could you send that document.....',
    'time': '09:30 AM',
    'unreadCount': 0,
    'isOnline': true,
    'messages': [],
    'isFavorite': false,
    'isGroup': false,
  },
  {
    'name': 'Kim Shin',
    'number': "+91 56823 12354",
    'status': 'lumos.....',
    'profile': "https://static.wikia.nocookie.net/p__/images/7/72/Goblin04-00018.jpg/revision/latest/scale-to-width-down/1200?cb=20201002133247&path-prefix=protagonist",
    'lastMessage': 'Good night, see you tomorrow',
    'time': '09:30 AM',
    'unreadCount': 0,
    'isOnline': true,
    'messages': [],
    'isFavorite': false,
    'isGroup': false,
  },
  {
    'name': 'Harry',
    'number': "+91 64783 85453",
    'status': '11:11',
    'profile': "",
    'lastMessage': 'avada kedavra',
    'time': '09:30 AM',
    'unreadCount': 0,
    'isOnline': true,
    'messages': [],
    'isFavorite': false,
    'isGroup': false,
  },
];
final ValueNotifier<List<Map<String, dynamic>>> contactsNotifier =
    ValueNotifier<List<Map<String, dynamic>>>(contacts);

void addNewGroup(Map<String, dynamic> group) {
  contacts.insert(0, group);

  contactsNotifier.value = List<Map<String, dynamic>>.from(contacts);
}

// Display username
Widget getUsername({TextStyle? style}) {
  return ValueListenableBuilder<Map<String, dynamic>>(
    valueListenable: user,
    builder: (context, data, child) {
      return Text(data['username'] ?? '', style: style);
    },
  );
}

// Display description
Widget getDescription({TextStyle? style}) {
  return ValueListenableBuilder<Map<String, dynamic>>(
    valueListenable: user,
    builder: (context, data, child) {
      return Text(data['desc'] ?? '', style: style);
    },
  );
}

// Display profile image
Widget getProfileImage({double radius = 25}) {
  return ValueListenableBuilder<Map<String, dynamic>>(
    valueListenable: user,
    builder: (context, data, child) {
      final bytes = data['profileBytes'];
      final path = data['profile'] ?? '';

      ImageProvider? image;

      if (bytes != null) {
        image = MemoryImage(bytes);
      } else if (path.startsWith('http')) {
        image = NetworkImage(path);
      }

      return CircleAvatar(
        radius: radius,
        backgroundImage: image,
        backgroundColor: const Color(0xFF37474F),
        child: image == null
            ? const Icon(Icons.person, color: Colors.white)
            : null,
      );
    },
  );
}

List<String> cat = ["All", "Unread", "Favorites", "Groups", "+"];

final ValueNotifier<List<Map<String, dynamic>>> callHistory =
ValueNotifier<List<Map<String, dynamic>>>([  {
    'number': '+91 00000 11111',
    'callType': 'incoming',
    'isVideo': false,
    'date': DateTime(2026, 11, 27, 9, 30),
  },
  {
    'number': '+91 77777 88888',
    'callType': 'outgoing',
    'isVideo': true,
    'date': DateTime(2026, 11, 26, 18, 45),
  },
  {
    'number': '+91 12345 67890',
    'callType': 'missed',
    'isVideo': false,
    'date': DateTime(2026, 11, 25, 12, 15),
  },
]);

class CallPerson {
  final String id;
  final String name;
  final String number;
  final String status;
  final String profile;
  final Uint8List? profileBytes;
  final bool isCurrentUser;

  const CallPerson({
    required this.id,
    required this.name,
    required this.number,
    this.status = '',
    this.profile = '',
    this.profileBytes,
    this.isCurrentUser = false,
  });

  // Shows name if available, otherwise phone number (never blank)
  String get displayName {
    final cleanName = name.trim();
    if (cleanName.isNotEmpty) return cleanName;
    final cleanNumber = number.trim();
    return cleanNumber.isNotEmpty ? cleanNumber : 'Unknown';
  }

  // Builds a CallPerson from a contact map in `contacts`
  factory CallPerson.fromContactMap(Map<String, dynamic> map, int index) {
    final rawBytes = map['profileBytes'];
    return CallPerson(
      id: 'contact_${index}_${map['number'] ?? ''}',
      name: (map['name'] ?? '').toString(),
      number: (map['number'] ?? '').toString(),
      status: (map['status'] ?? '').toString(),
      profile: (map['profile'] ?? '').toString(),
      profileBytes: rawBytes is Uint8List ? rawBytes : null,
      isCurrentUser: false,
    );
  }

  // Builds a CallPerson from your `user` ValueNotifier (replaces "Lorem ipsum")
  factory CallPerson.fromCurrentUser(Map<String, dynamic> userMap) {
    final rawBytes = userMap['profileBytes'];
    final rawName = (userMap['username'] ?? '').toString().trim();
    return CallPerson(
      id: 'current_user',
      name: rawName.isNotEmpty ? '$rawName (You)' : 'You',
      number: (userMap['number'] ?? '').toString(),
      status: (userMap['desc'] ?? '').toString(),
      profile: (userMap['profile'] ?? '').toString(),
      profileBytes: rawBytes is Uint8List ? rawBytes : null,
      isCurrentUser: true,
    );
  }
}

class CallArgs {
  final List<CallPerson> participants;
  final CallPerson caller;
  final bool isVideo;

  const CallArgs({
    required this.participants,
    required this.caller,
    this.isVideo = false,
  });
}
void addGroupCallToHistory({
  required List<CallPerson> participants,
  required bool isVideo,
}) {
  callHistory.value = [
    {
      'participants': participants,
      'number': participants.first.number,
      'callType': 'outgoing',
      'date': DateTime.now(),
      'isVideo': isVideo,
      'isGroup': participants.length > 1,
    },
    ...callHistory.value,
  ];
}
