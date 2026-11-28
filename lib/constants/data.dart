import 'package:flutter/material.dart';
import 'package:whats_app/constants/Colors.dart';

final ValueNotifier<Map<String, dynamic>> user =
ValueNotifier<Map<String, dynamic>>({
  'username': 'sakthi',
  'number': '+91 12345 67890',
  'profile':
  'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSwUHYE7vo0WSXXbHCqW3Zj0dfGktM0bhXZS61tTMPpBiq9UfiKrusKLdg&s=10',
  'profileBytes': null,
  'desc': 'thani can poda vanda vro',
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
    'messages': [{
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
      }],
    'isFavorite': false,
    'isGroup': false,
  },
  {
    'name': 'Rasapa',
    'number': "+91 77777 88888",
    'status': 'Hey there! I am using WhatsApp.',
    'profile': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQxHjOep3MivcOcIG0di37bqtS3h0e76qSqyK0CrMDJ2w&s=10",
    'lastMessage': 'ahn malik toda sa galti hogayi',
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
    'lastMessage': 'ahn kalaila enna saptinga madam..',
    'time': '09:30 AM',
    'unreadCount': 0,
    'isOnline': false,
    'messages': [],
    'isFavorite': true,
    'isGroup': true,
  },
  {
    'name': '',
    'number': "+91 22222 33333",
    'status': 'Available',
    'profile': "https://brightpfp.com/wp-content/uploads/2026/06/Funny-Profile-Picture-Meme-3.webp",
    'lastMessage': 'unga card mela irukura 16 digit number sollunga..',
    'time': '09:30 AM',
    'unreadCount': 0,
    'isOnline': false,
    'messages': [],
    'isFavorite': false,
    'isGroup': true,
  },
  {
    'name': '',
    'number': "+91 23231 23231",
    'status': 'Hey there! I am using WhatsApp.',
    'profile': "https://aestheticpfps.com/wp-content/uploads/2026/06/Meme-Pfp-Pinterest.jpg",
    'lastMessage': "go kylie, go kylie, you're doing amazing sweety",
    'time': '09:30 AM',
    'unreadCount': 0,
    'isOnline': false,
    'messages': [],
    'isFavorite': true,
    'isGroup': false,
  },
  {
    'name': "aaruchamy",
    'number': "+91 00000 11111",
    'status': 'fahh....!!!',
    'profile': "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRopmTqvf2AyxqLKMV8Dp1wzBf7VjSxEpQCCoopQ_9yKtrtcgRylBcX-Wg&s=10",
    'lastMessage': 'say my name',
    'time': '09:30 AM',
    'unreadCount': 0,
    'isOnline': true,
    'messages': [],
    'isFavorite': false,
    'isGroup': false,
  },
  {
    'name': 'madasamy',
    'number': "+91 00000 11111",
    'status': 'Thani can poda vanda vro',
    'profile': "",
    'lastMessage': 'samy samy nee yaru nu ennaku theriyum',
    'time': '09:30 AM',
    'unreadCount': 0,
    'isOnline': true,
    'messages': [],
    'isFavorite': false,
    'isGroup': false,
  },
  {
    'name': 'Harry',
    'number': "+91 00000 11111",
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

// Display username
Widget getUsername({
  TextStyle? style,
}) {
  return ValueListenableBuilder<Map<String, dynamic>>(
    valueListenable: user,
    builder: (context, data, child) {
      return Text(
        data['username'] ?? '',
        style: style,
      );
    },
  );
}

// Display description
Widget getDescription({
  TextStyle? style,
}) {
  return ValueListenableBuilder<Map<String, dynamic>>(
    valueListenable: user,
    builder: (context, data, child) {
      return Text(
        data['desc'] ?? '',
        style: style,
      );
    },
  );
}

// Display profile image
Widget getProfileImage({
  double radius = 25,
}) {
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
