import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whats_app/constants/Colors.dart';
import 'package:whats_app/constants/data.dart';

import '../individual_chat.dart';
import '../router/route name,path.dart';

//display contact list

Widget buildChatTile(BuildContext context, Map<String, dynamic> contact) {
  //final bool isOnline = contact['isOnline'] ?? false;
  final int unreadCount = contact['unreadCount'] ?? 0;

  return ListTile(
    contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
    leading: Stack(
      children: [
        Container(
          padding: const EdgeInsets.all(3),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: contact['status'] == 'Available'
                  ? Colors.green
                  : Colors.transparent,
              width: 2.5,
            ),
          ),
          child: CircleAvatar(
            radius: 26,
            backgroundColor: colors.button_color,
            backgroundImage: contact['profileBytes'] != null
                ? MemoryImage(contact['profileBytes'])
                : (contact['profile']?.toString().isNotEmpty == true
                      ? NetworkImage(contact['profile'])
                      : null),
            child:
                contact['profileBytes'] == null &&
                    contact['profile']?.toString().isNotEmpty != true
                ? const Icon(Icons.group)
                : null,
          ),
        ),

        /*if (isOnline)
          Positioned(
            right: 2,
            bottom: 2,
            child: Container(
              width: 13,
              height: 13,
              decoration: BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
                border: Border.all(
                  color: Colors.white,
                  width: 2,
                ),
              ),
            ),
          ),*/
      ],
    ),

    title: Text(
      (contact['name']?.toString().trim().isNotEmpty ?? false)
          ? contact['name']
          : contact['number'],
      style: TextStyle(
        overflow: TextOverflow.ellipsis,
        color: colors.icon_color,
        fontWeight: FontWeight.w600,
        fontSize: 15,
      ),
    ),

    subtitle: Padding(
      padding: const EdgeInsets.only(top: 5),
      child: Text(
        contact['lastMessage'] ?? '',
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
        style: const TextStyle(fontSize: 13, color: Colors.grey),
      ),
    ),

    trailing: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          contact['time'] ?? '',
          style: TextStyle(
            fontSize: 11,
            color: unreadCount > 0 ? Colors.green : Colors.grey,
          ),
        ),

        const SizedBox(height: 6),

        if (unreadCount > 0)
          Container(
            padding: const EdgeInsets.all(5),
            decoration: const BoxDecoration(
              color: Colors.green,
              shape: BoxShape.circle,
            ),
            child: Text(
              '$unreadCount',
              style: const TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
      ],
    ),

    onTap: () {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (context) => IndividualChat(contact: contact),
        ),
      );
    },
  );
}

//chat tile generator
Widget chatsec(List<Map<String, dynamic>> chatContacts) {
  return ListView.builder(
    shrinkWrap: true,
    physics: const NeverScrollableScrollPhysics(),
    itemCount: chatContacts.length,
    itemBuilder: (context, index) {
      return buildChatTile(context, chatContacts[index]);
    },
  );
}

//normal icon button
Widget iconbutton(IconData icon, VoidCallback onTap) {
  return IconButton(
    onPressed: onTap,
    icon: Icon(icon, color: colors.icon_color),
  );
}

//status bar

class StatusBlock extends StatefulWidget {
  final String name;
  final String profileImage;
  final bool initiallyWatched;

  const StatusBlock({
    super.key,
    required this.name,
    required this.profileImage,
    this.initiallyWatched = false,
  });

  @override
  State<StatusBlock> createState() => _StatusBlockState();
}

class _StatusBlockState extends State<StatusBlock> {
  late bool isWatched;

  @override
  void initState() {
    super.initState();
    isWatched = widget.initiallyWatched;
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10),
      child: GestureDetector(
        onTap: () {
          setState(() {
            isWatched = true;
          });
        },
        child: Container(
          padding: EdgeInsets.all(5),
          width: 75,
          height: 150,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(15),
            image: DecorationImage(
              image: NetworkImage(
                "https://media.istockphoto.com/id/2193552623/photo/man-silhouette-fog-in-forest.jpg?s=612x612&w=0&k=20&c=REvcjjdlvqTXcz5p9rTd_pQCtfUUnkewAPQRjDJ0TIg=",
              ),
              fit: BoxFit.cover,
            ),
          ),
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.all(3),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: isWatched ? Colors.grey : Colors.green,
                    width: 3,
                  ),
                ),
                child: CircleAvatar(
                  radius: 25,
                  backgroundImage: NetworkImage(widget.profileImage),
                ),
              ),

              const SizedBox(height: 8),
              Text(
                widget.name,
                maxLines: 2,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

//call page buttons
Widget circbutton(IconData icon, String? name, VoidCallback onTap) {
  return Padding(
    padding: const EdgeInsets.all(10),
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        width: 90,
        height: 100,
        decoration: BoxDecoration(color: Colors.transparent),
        child: Column(
          children: [
            Container(
              width: 50,
              height: 50,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: colors.button_color,
              ),
              child: Center(child: Icon(icon, color: colors.icon_color)),
            ),
            const SizedBox(height: 8),
            if (name != null)
              Text(
                name,
                maxLines: 2,
                style: TextStyle(color: colors.text_color, fontSize: 13),
              ),
          ],
        ),
      ),
    ),
  );
}

//to retrieve contact info using phone no
Map<String, dynamic>? getCallContact(Map<String, dynamic> call) {
  try {
    return contacts.firstWhere(
      (contact) => contact['number'] == call['number'],
    );
  } catch (e) {
    return null;
  }
}

Widget callTile(BuildContext context, Map<String, dynamic> call) {
  final participants =
      (call['participants'] as List<CallPerson>?) ?? [];

  final isGroup = call['isGroup'] == true;

  final contact = isGroup ? null : getCallContact(call);

  final name = isGroup
      ? participants.map((p) => p.displayName).join(', ')
      : contact != null &&
      contact['name'].toString().trim().isNotEmpty
      ? contact['name']
      : call['number'];

  final callType = call['callType'];

  final date = call['date'] as DateTime;

  final formattedDate =
      '${date.day} ${date.month}, ${date.hour}:${date.minute.toString().padLeft(2, '0')} ${date.hour >= 12 ? 'pm' : 'am'}';

  ImageProvider? profileImage;

  if (!isGroup) {
    final bytes = contact?['profileBytes'];
    final profile = contact?['profile']?.toString() ?? '';

    if (bytes != null) {
      profileImage = MemoryImage(bytes);
    } else if (profile.trim().startsWith('http')) {
      profileImage = NetworkImage(profile);
    }
  }

  return ListTile(
    contentPadding: const EdgeInsets.symmetric(
      horizontal: 16,
      vertical: 5,
    ),

    // PROFILE IMAGE
    leading: isGroup
        ? groupProfileAvatar(participants)
        : CircleAvatar(
      radius: 26,
      backgroundColor: colors.button_color,
      backgroundImage: profileImage,
      child: profileImage == null
          ? Icon(Icons.person, color: colors.icon_color)
          : null,
    ),

    // NAME
    title: Text(
      name,
      maxLines: 1,
      overflow: TextOverflow.ellipsis,
      style: TextStyle(
        color: colors.icon_color,
        fontWeight: FontWeight.w600,
        fontSize: 16,
      ),
    ),

    // CALL DETAILS
    subtitle: Row(
      children: [
        Icon(
          callType == 'incoming'
              ? Icons.call_received
              : callType == 'outgoing'
              ? Icons.call_made
              : Icons.call_missed,
          size: 16,
          color: callType == 'missed'
              ? Colors.red
              : WhatsAppColors.greyTextAndTicks,
        ),
        const SizedBox(width: 5),
        Expanded(
          child: Text(
            formattedDate,
            style: TextStyle(
              color: WhatsAppColors.greyTextAndTicks,
              fontSize: 12,
            ),
          ),
        ),
      ],
    ),

    // CALL AGAIN
    trailing: IconButton(
      icon: Icon(
        call['isVideo'] == true
            ? Icons.videocam_outlined
            : Icons.call_outlined,
        color: colors.icon_color,
      ),
      onPressed: () {
        List<CallPerson> callParticipants;

        if (isGroup) {
          callParticipants = participants;
        } else {
          final number = (call['number'] ?? '').toString().trim();

          final idx = contacts.indexWhere(
                (c) => (c['number'] ?? '').toString().trim() == number,
          );

          final person = idx != -1
              ? CallPerson.fromContactMap(contacts[idx], idx)
              : CallPerson(
            id: 'call_$number',
            name: '',
            number: number,
          );

          callParticipants = [person];
        }

        if (callParticipants.isEmpty) return;

        context.pushReplacement(
          RoutePaths.Callui,
          extra: CallArgs(
            participants: callParticipants,
            caller: CallPerson.fromCurrentUser(user.value),
            isVideo: call['isVideo'] == true,
          ),
        );
      },
    ),

    onTap: () {
      // Open call details here.
    },
  );
}
Widget callSec(String searchQuery) {
  return ValueListenableBuilder<List<Map<String, dynamic>>>(
    valueListenable: callHistory,
    builder: (context, calls, child) {
      final query = searchQuery.toLowerCase().trim();

      final filteredCalls = calls.where((call) {
        if (query.isEmpty) return true;

        final contact = getCallContact(call);

        final name = (contact?['name'] ?? '').toString().toLowerCase();

        final number = (call['number'] ?? '').toString().toLowerCase();

        return name.contains(query) || number.contains(query);
      }).toList();

      if (filteredCalls.isEmpty) {
        return Center(
          child: Text(
            'No recent calls',
            style: TextStyle(color: colors.text_color),
          ),
        );
      }

      return ListView.builder(
        itemCount: filteredCalls.length,
        itemBuilder: (context, index) {
          return callTile(context, filteredCalls[index]);
        },
      );
    },
  );
}

void addCallToHistory({
  required Map<String, dynamic> contact,
  required bool isVideo,
}) {
  callHistory.value = [
    {
      'number': contact['number'],
      'callType': 'outgoing',
      'date': DateTime.now(),
      'isVideo': isVideo,
    },
    ...callHistory.value,
  ];
}

Widget actionTile({
  required IconData icon,
  required String title,
  required VoidCallback onTap,
}) {
  return InkWell(
    onTap: onTap,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      child: Row(
        children: [
          CircleAvatar(
            radius: 18,
            backgroundColor: WhatsAppColors.primaryGreen,
            child: Icon(icon, color: Colors.black, size: 21),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                color: colors.icon_color,
                fontSize: 14,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
          if (title == "New contact")
            const Icon(Icons.qr_code, size: 17, color: Color(0xFF008F72)),
        ],
      ),
    ),
  );
}

Widget call_block(String name) {
  return Container(
    child: Column(
      children: [
        Center(
          child: Column(
            children: [
              Stack(
                children: [
                  CircleAvatar(backgroundColor: Colors.lightGreenAccent),
                  Align(
                    alignment: AlignmentGeometry.center,
                    child: Icon(
                      Icons.multitrack_audio,
                      color: colors.icon_color,
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    ),
  );
}
Widget groupProfileAvatar(
    List<CallPerson> participants, {
      double radius = 26,
    }) {
  final people = participants.take(4).toList();

  Widget profile(CallPerson person) {
    ImageProvider? image;

    if (person.profileBytes != null) {
      image = MemoryImage(person.profileBytes!);
    } else if (person.profile.trim().startsWith('http')) {
      image = NetworkImage(person.profile.trim());
    }

    return Container(
      decoration: BoxDecoration(
        color: colors.button_color,
        border: Border.all(
          color: colors.bg_color,
          width: 0.5,
        ),
      ),
      child: image != null
          ? Image(
        image: image,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
      )
          : Center(
        child: Icon(
          Icons.person,
          color: colors.icon_color,
        ),
      ),
    );
  }

  return CircleAvatar(
    radius: radius,
    backgroundColor: colors.button_color,
    child: ClipOval(
      child: SizedBox(
        width: radius * 2,
        height: radius * 2,
        child: GridView.builder(
          padding: EdgeInsets.zero,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: people.length,
          gridDelegate:
          const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 1,
            mainAxisSpacing: 1,
          ),
          itemBuilder: (context, index) {
            return profile(people[index]);
          },
        ),
      ),
    ),
  );
}