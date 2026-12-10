import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'package:whats_app/constants/Colors.dart';
import 'package:whats_app/constants/data.dart';

import 'camera access.dart';

class IndividualChat extends StatefulWidget {
  final Map<String, dynamic> contact;

  const IndividualChat({super.key, required this.contact});

  @override
  State<IndividualChat> createState() => _IndividualChatState();
}

class _IndividualChatState extends State<IndividualChat> {
  final TextEditingController messageController = TextEditingController();

  final ScrollController scrollController = ScrollController();

  // Temporary local message storage
  late List<Map<String, dynamic>> messages;

  @override
  void initState() {
    super.initState();

    messages = List<Map<String, dynamic>>.from(
      widget.contact['messages'] ?? [],
    );

    // Mark this conversation as read
    widget.contact['unreadCount'] = 0;
  }

  @override
  void dispose() {
    messageController.dispose();
    scrollController.dispose();
    super.dispose();
  }

  // Send message
  void sendMessage() {
    String text = messageController.text.trim();

    if (text.isEmpty) return;

    setState(() {
      messages.add({
        'message': text,
        'isMe': true,
        'time': TimeOfDay.now().format(context),
        'status': 'sent',
      });

      widget.contact['messages'] = messages;
      widget.contact['lastMessage'] = text;
      widget.contact['time'] = TimeOfDay.now().format(context);
      int index = contacts.indexWhere(
        (c) => c['name'] == widget.contact['name'],
      );

      if (index == -1) {
        contacts.insert(0, widget.contact);
      } else {
        contacts[index] = widget.contact;
      }
    });
    messageController.clear();

    scrollToBottom();
  }

  // Scroll to latest message
  void scrollToBottom() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (scrollController.hasClients) {
        scrollController.animateTo(
          scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  // Contact name
  String get contactName {
    String name = widget.contact['name'] ?? '';

    if (name.trim().isEmpty) {
      return widget.contact['number'] ?? 'Unknown';
    }

    return name;
  }

  Future<void> openChatCamera() async {
    final imagePath = await CameraScreen.openCamera();

    if (imagePath != null && mounted) {
      setState(() {
        messages.add({
          'message': '',
          'image': imagePath,
          'isMe': true,
          'time': TimeOfDay.now().format(context),
          'status': 'sent',
        });

        widget.contact['messages'] = messages;
        widget.contact['lastMessage'] = '📷 Photo';
        widget.contact['time'] = TimeOfDay.now().format(context);

        int index = contacts.indexWhere(
          (c) => c['name'] == widget.contact['name'],
        );

        if (index == -1) {
          contacts.insert(0, widget.contact);
        } else {
          contacts[index] = widget.contact;
        }
      });

      scrollToBottom();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colors.bg_color,

      appBar: AppBar(
        backgroundColor: colors.bg_color,
        elevation: 0,

        leadingWidth: 35,

        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: Icon(Icons.arrow_back, color: colors.icon_color),
        ),

        titleSpacing: 5,

        title: Row(
          children: [
            CircleAvatar(
              radius: 19,
              backgroundImage:
                  (widget.contact['profile'] ?? '').toString().startsWith(
                    'http',
                  )
                  ? NetworkImage(widget.contact['profile'])
                  : null,
              child: (widget.contact['profile'] ?? '').toString().isEmpty
                  ? const Icon(Icons.person)
                  : null,
            ),

            const SizedBox(width: 10),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    contactName,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: colors.text_color,
                      fontSize: 16,
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Text(
                    widget.contact['isOnline'] == true
                        ? 'online'
                        : 'tap here for contact info',

                    style: const TextStyle(color: Colors.grey, fontSize: 11),
                  ),
                ],
              ),
            ),
          ],
        ),

        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.videocam_outlined, color: colors.icon_color),
          ),

          IconButton(
            onPressed: () {},
            icon: Icon(Icons.call_outlined, color: colors.icon_color),
          ),

          PopupMenuButton(
            color: colors.bg_color,
            iconColor: colors.icon_color,
            itemBuilder: (context) => [
              PopupMenuItem(
                value: 'view',
                child: Text(
                  'View contact',
                  style: TextStyle(color: colors.icon_color),
                ),
              ),
              PopupMenuItem(
                value: 'search',
                child: Text(
                  'Search',
                  style: TextStyle(color: colors.icon_color),
                ),
              ),
              PopupMenuItem(
                value: 'mute',
                child: Text(
                  'Mute notifications',
                  style: TextStyle(color: colors.icon_color),
                ),
              ),
              PopupMenuItem(
                value: 'wallpaper',
                child: Text(
                  'Wallpaper',
                  style: TextStyle(color: colors.icon_color),
                ),
              ),
              PopupMenuItem(
                value: 'more',
                child: Text('More', style: TextStyle(color: colors.icon_color)),
              ),
            ],
          ),
        ],
      ),

      body: SafeArea(
        child: Column(
          children: [
            // Messages
            Expanded(
              child: Container(
                width: double.infinity,

                decoration: BoxDecoration(color: colors.bg_color),

                child: messages.isEmpty
                    ? Center(
                        child: Container(
                          padding: const EdgeInsets.all(15),

                          decoration: BoxDecoration(
                            color: colors.form_color,
                            borderRadius: BorderRadius.circular(12),
                          ),

                          child: const Text(
                            'No messages yet.\nStart a conversation!',
                            textAlign: TextAlign.center,
                            style: TextStyle(color: Colors.grey, fontSize: 13),
                          ),
                        ),
                      )
                    : ListView.builder(
                        controller: scrollController,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 15,
                        ),

                        itemCount: messages.length,

                        itemBuilder: (context, index) {
                          final message = messages[index];

                          return messageBubble(message);
                        },
                      ),
              ),
            ),
            // Message input
            messageInput(),
          ],
        ),
      ),
    );
  }

  // Message bubble
  Widget messageBubble(Map<String, dynamic> message) {
    bool isMe = message['isMe'] ?? false;

    return Align(
      alignment: isMe ? Alignment.centerRight : Alignment.centerLeft,

      child: Container(
        constraints: BoxConstraints(
          maxWidth: MediaQuery.of(context).size.width * 0.78,
        ),

        margin: const EdgeInsets.symmetric(vertical: 4),

        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),

        decoration: BoxDecoration(
          color: isMe ? WhatsAppColors.darkTeal : colors.form_color,

          borderRadius: BorderRadius.only(
            topLeft: const Radius.circular(15),
            topRight: const Radius.circular(15),

            bottomLeft: Radius.circular(isMe ? 15 : 0),
            bottomRight: Radius.circular(isMe ? 0 : 15),
          ),
        ),

        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,

          children: [
            if (message['image'] != null)
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: Image.file(
                  File(message['image']),
                  width: 220,
                  height: 220,
                  fit: BoxFit.cover,
                ),
              )
            else
              Text(
                message['message'] ?? '',
                style: const TextStyle(color: Colors.white, fontSize: 15),
              ),

            const SizedBox(height: 4),

            Row(
              mainAxisSize: MainAxisSize.min,

              children: [
                Text(
                  message['time'] ?? '',
                  style: const TextStyle(color: Colors.white70, fontSize: 10),
                ),

                if (isMe) ...[
                  const SizedBox(width: 4),

                  Icon(
                    message['status'] == 'read' ? Icons.done_all : Icons.done,

                    size: 15,

                    color: message['status'] == 'read'
                        ? Colors.lightBlueAccent
                        : Colors.white70,
                  ),
                ],
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Input field
  Widget messageInput() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        // Keeps send button at bottom when text wraps
        children: [
          Expanded(
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
              decoration: BoxDecoration(
                color: colors.form_color,
                borderRadius: BorderRadius.circular(28),
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  IconButton(
                    onPressed: () {},
                    constraints: const BoxConstraints(),
                    // Removes default 48x48 minimum size
                    padding: const EdgeInsets.all(8),
                    icon: const Icon(
                      Icons.emoji_emotions_outlined,
                      color: Colors.grey,
                    ),
                  ),

                  Expanded(
                    child: TextField(
                      controller: messageController,
                      minLines: 1,
                      maxLines: 4,
                      style: TextStyle(color: colors.icon_color),
                      decoration: const InputDecoration(
                        hintText: 'Message',
                        hintStyle: TextStyle(color: Colors.grey),
                        border: InputBorder.none,
                        isDense: true,
                        // Reduces internal vertical padding
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 4,
                          vertical: 10,
                        ),
                      ),
                      onSubmitted: (_) => sendMessage(),
                    ),
                  ),

                  IconButton(
                    onPressed: () {},
                    constraints: const BoxConstraints(),
                    padding: const EdgeInsets.all(8),
                    icon: const Icon(Icons.attach_file, color: Colors.grey),
                  ),

                  IconButton(
                    onPressed: openChatCamera,
                    padding: const EdgeInsets.all(8),
                    icon: const Icon(
                      Icons.camera_alt_outlined,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
          ),

          const SizedBox(width: 5),

          CircleAvatar(
            radius: 22,
            backgroundColor: Colors.green,
            child: IconButton(
              onPressed: sendMessage,
              icon: const Icon(Icons.send, color: Colors.white, size: 20),
            ),
          ),
        ],
      ),
    );
  }
}
