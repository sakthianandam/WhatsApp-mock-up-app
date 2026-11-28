import 'package:flutter/material.dart';
import 'package:whats_app/constants/Colors.dart';
import 'package:whats_app/constants/data.dart';
import '../individual_chat.dart';

//display contact list

Widget buildChatTile(BuildContext context, Map<String, dynamic> contact) {
  final bool isOnline = contact['isOnline'] ?? false;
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
            backgroundImage: NetworkImage(contact['profile']),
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
        color: colors.icon_color,
        fontWeight: FontWeight.w600,
        fontSize: 16,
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
          width: 90,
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
                  radius: 32,
                  backgroundImage: NetworkImage(widget.profileImage),
                ),
              ),

              const SizedBox(height: 8),
              Text(
                widget.name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(color: Colors.white, fontSize: 13),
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
