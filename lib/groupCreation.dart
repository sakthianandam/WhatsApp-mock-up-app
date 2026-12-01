import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';
import 'constants/Colors.dart';
import 'constants/data.dart';
import 'dart:typed_data';
import 'package:go_router/go_router.dart';

class groupCreation extends StatefulWidget {
  final Function(Map<String, dynamic>)? onGroupCreated;

  const groupCreation({super.key, this.onGroupCreated});

  @override
  State<groupCreation> createState() => _groupCreationState();
}

class _groupCreationState extends State<groupCreation> {
  Uint8List? groupImageBytes;

  final ImagePicker imagePicker = ImagePicker();
  final TextEditingController searchController = TextEditingController();

  final TextEditingController groupNameController = TextEditingController();


  final Set<int> selectedContacts = {};

  bool showGroupDetails = false;

  Future<void> pickGroupImage() async {
    try {
      final XFile? pickedFile = await imagePicker.pickImage(
        source: ImageSource.gallery,
        imageQuality: 85,
      );

      if (pickedFile == null) return;

      final bytes = await pickedFile.readAsBytes();

      if (!mounted) return;

      setState(() {
        groupImageBytes = bytes;
      });
    } catch (e) {
      if (!mounted) return;

      ScaffoldMessenger.of(
        context,
      ).showSnackBar(const SnackBar(content: Text('Unable to select image')));
    }
  }

  List<int> get filteredContactIndexes {
    final query = searchController.text.trim().toLowerCase();

    return List.generate(contacts.length, (index) => index).where((index) {
      final contact = contacts[index];

      if (contact['isGroup'] == true) return false;

      final name = (contact['name'] ?? '').toString().toLowerCase();
      final number = (contact['number'] ?? '').toString().toLowerCase();

      if (query.isEmpty) return true;

      return name.contains(query) || number.contains(query);
    }).toList();
  }

  List<Map<String, dynamic>> get selectedParticipants {
    return selectedContacts.map((index) => contacts[index]).toList();
  }

  void toggleContact(int index) {
    setState(() {
      if (selectedContacts.contains(index)) {
        selectedContacts.remove(index);
      } else {
        selectedContacts.add(index);
      }
    });
  }

  void createGroup() {
    final groupName = groupNameController.text.trim();

    if (groupName.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter a group name'),
        ),
      );
      return;
    }

    if (selectedContacts.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please select at least one contact'),
        ),
      );
      return;
    }

    final newGroup = <String, dynamic>{
      'name': groupName,
      'number': '',
      'username': '',
      'status': '',
      'profile': '',
      'profileBytes': groupImageBytes,
      'lastMessage': 'Group created',
      'time': TimeOfDay.now().format(context),
      'unreadCount': 0,
      'isOnline': false,
      'isGroup': true,
      'participants': selectedParticipants,
      'disappearingMessages': false,
      'groupPermissions': {
        'onlyAdminsCanEditInfo': false,
        'onlyAdminsCanSendMessages': false,
      },
      'messages': [],
    };
    addNewGroup(newGroup);

    widget.onGroupCreated?.call(newGroup);

    if (mounted) {
      context.pop();
    }
  }
  @override
  void dispose() {
    searchController.dispose();
    groupNameController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: AppTheme.isDark,
      builder: (context, isDark, child) {
        return Scaffold(
          backgroundColor: colors.bg_color,
          appBar: showGroupDetails
              ? null
              : PreferredSize(
                  preferredSize: const Size.fromHeight(65),
                  child: AppBar(
                    backgroundColor: colors.bg_color,
                    surfaceTintColor: Colors.transparent,
                    elevation: 0,
                    automaticallyImplyLeading: false,
                    toolbarHeight: 65,
                    titleSpacing: 0,
                    title: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      child: TextField(
                        controller: searchController,
                        autofocus: false,
                        style: TextStyle(color: colors.heading_color),
                        onChanged: (_) => setState(() {}),
                        decoration: InputDecoration(
                          hintText: 'Name, number, @username',
                          hintStyle: TextStyle(
                            color: colors.text_color,
                            fontSize: 14,
                          ),
                          prefixIcon: IconButton(
                            icon: Icon(
                              Icons.arrow_back_outlined,
                              color: colors.icon_color,
                            ),
                            onPressed: () => Navigator.pop(context),
                          ),
                          suffixIcon: Icon(
                            Icons.dialpad,
                            color: colors.icon_color,
                          ),
                          filled: false,
                          border: InputBorder.none,
                          enabledBorder: InputBorder.none,
                          focusedBorder: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            vertical: 12,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
          body: AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: showGroupDetails
                ? buildGroupDetails()
                : buildContactSelection(),
          ),
          floatingActionButton: FloatingActionButton(
            backgroundColor: WhatsAppColors.primaryGreen,
            foregroundColor: Colors.white,
            elevation: 2,
            onPressed: () {
              if (showGroupDetails) {
                createGroup();
              } else if (selectedContacts.isNotEmpty) {
                setState(() {
                  showGroupDetails = true;
                });
              }
            },
            child: Icon(showGroupDetails ? Icons.check : Icons.arrow_forward),
          ),
        );
      },
    );
  }

  Widget buildContactSelection() {
    final contactIndexes = filteredContactIndexes;
    return Column(
      key: const ValueKey('contacts'),
      children: [
        if (selectedContacts.isNotEmpty)
          SizedBox(
            height: 95,
            child: ListView(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 12),
              children: selectedContacts.map((index) {
                final contact = contacts[index];

                return Padding(
                  padding: const EdgeInsets.only(right: 15),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 27,
                        backgroundImage: contact['profile'] != null
                            ? NetworkImage(contact['profile'])
                            : null,
                        child: contact['profile'] == null
                            ? const Icon(Icons.person)
                            : null,
                      ),
                      const SizedBox(height: 5),
                      SizedBox(
                        width: 65,
                        child: Text(
                          contact['name'],
                          textAlign: TextAlign.center,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 11,
                            color: colors.heading_color,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              }).toList(),
            ),
          ),

        Divider(color: WhatsAppColors.darkDividerGrey),

        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Align(
            alignment: Alignment.centerLeft,
            child: Text(
              'Frequently contacted',
              style: TextStyle(
                color: colors.text_color,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),

        Expanded(
          child: contactIndexes.isEmpty
              ? Center(
                  child: Text(
                    'No contacts found',
                    style: TextStyle(color: colors.text_color),
                  ),
                )
              : ListView.builder(
                  itemCount: contactIndexes.length,
                  itemBuilder: (context, index) {
                    final originalIndex = contactIndexes[index];

                    final contact = contacts[originalIndex];

                    final isSelected = selectedContacts.contains(originalIndex);

                    final profile = contact['profile']?.toString() ?? '';

                    return ListTile(
                      onTap: () => toggleContact(originalIndex),

                      leading: CircleAvatar(
                        radius: 23,
                        backgroundImage: profile.isNotEmpty
                            ? NetworkImage(profile)
                            : null,
                        child: profile.isEmpty
                            ? const Icon(Icons.person)
                            : null,
                      ),

                      title: Text(
                        (contact['name'] ?? '').toString().trim().isNotEmpty
                            ? contact['name'].toString()
                            : (contact['number'] ?? '').toString(),
                        style: TextStyle(
                          color: colors.heading_color,
                          fontWeight: FontWeight.w500,
                        ),
                      ),

                      subtitle: Text(
                        (contact['status'] ?? '').toString(),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: colors.text_color,
                          fontSize: 13,
                        ),
                      ),

                      trailing: AnimatedContainer(
                        duration: const Duration(milliseconds: 180),
                        width: 23,
                        height: 23,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: isSelected
                                ? WhatsAppColors.primaryGreen
                                : colors.text_color,
                            width: 2,
                          ),
                          color: isSelected
                              ? WhatsAppColors.primaryGreen
                              : Colors.transparent,
                        ),
                        child: isSelected
                            ? const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 15,
                              )
                            : null,
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }

  Widget buildGroupDetails() {
    return SingleChildScrollView(
      key: const ValueKey('details'),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Align(
            alignment: Alignment.centerLeft,
            child: IconButton(
              onPressed: () {
                setState(() {
                  showGroupDetails = false;
                });
              },
              icon: Icon(Icons.arrow_back, color: colors.icon_color),
            ),
          ),

          const SizedBox(height: 20),
          // Camera + Group Name + Emoji
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              GestureDetector(
                onTap: pickGroupImage,
                child: Stack(
                  alignment: Alignment.bottomRight,
                  children: [
                    CircleAvatar(
                      radius: 29,
                      backgroundColor: colors.button_color,
                      backgroundImage: groupImageBytes != null
                          ? MemoryImage(groupImageBytes!)
                          : null,
                      child: groupImageBytes == null
                          ? Icon(
                              Icons.group,
                              size: 27,
                              color: colors.icon_color,
                            )
                          : null,
                    ),

                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: WhatsAppColors.primaryGreen,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.camera_alt,
                        color: Colors.white,
                        size: 13,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 15),
              // Group name
              Expanded(
                child: TextField(
                  controller: groupNameController,
                  autofocus: true,
                  maxLength: 25,
                  style: TextStyle(color: colors.heading_color, fontSize: 15),
                  decoration: InputDecoration(
                    counterText: '',
                    hintText: 'Group name',
                    hintStyle: TextStyle(
                      color: colors.text_color,
                      fontSize: 14,
                    ),
                    enabledBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: WhatsAppColors.primaryGreen,
                      ),
                    ),
                    focusedBorder: const UnderlineInputBorder(
                      borderSide: BorderSide(
                        color: WhatsAppColors.primaryGreen,
                        width: 2,
                      ),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 15),
              //emoji
              IconButton(
                onPressed: () {
                  // Open emoji picker here
                },
                icon: Icon(
                  Icons.emoji_emotions_outlined,
                  color: colors.icon_color,
                  size: 25,
                ),
              ),
            ],
          ),
          const SizedBox(height: 25),
          // Disappearing Messages
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(
              Icons.timer_outlined,
              color: colors.icon_color,
              size: 24,
            ),
            title: Text(
              'Disappearing messages',
              style: TextStyle(color: colors.heading_color, fontSize: 15),
            ),
            subtitle: Text(
              'Off',
              style: TextStyle(color: colors.text_color, fontSize: 13),
            ),
            trailing: Icon(Icons.chevron_right, color: colors.text_color),
            onTap: () {
              // Open disappearing messages settings
            },
          ),

          Divider(color: WhatsAppColors.darkDividerGrey, height: 1),

          // Group Permissions
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: Icon(
              Icons.admin_panel_settings_outlined,
              color: colors.icon_color,
              size: 24,
            ),
            title: Text(
              'Group permissions',
              style: TextStyle(color: colors.heading_color, fontSize: 15),
            ),
            subtitle: Text(
              'Edit group settings and send messages',
              style: TextStyle(color: colors.text_color, fontSize: 13),
            ),
            trailing: Icon(Icons.chevron_right, color: colors.text_color),
            onTap: () {
              // Open group permissions settings
            },
          ),
          const SizedBox(height: 25),

          Text(
            'Members : ${selectedParticipants.length}',
            style: TextStyle(
              color: colors.heading_color,
              fontSize: 15,
              fontWeight: FontWeight.w600,
            ),
          ),

          const SizedBox(height: 15),

          SizedBox(
            height: 85,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: selectedParticipants.length,
              itemBuilder: (context, index) {
                final participant = selectedParticipants[index];

                final profile =
                    participant['profile']?.toString() ?? '';

                return Padding(
                  padding: const EdgeInsets.only(right: 18),
                  child: Column(
                    children: [
                      CircleAvatar(
                        radius: 25,
                        backgroundColor: colors.button_color,
                        backgroundImage: profile.isNotEmpty
                            ? NetworkImage(profile)
                            : null,
                        child: profile.isEmpty
                            ? Icon(
                          Icons.person,
                          color: colors.icon_color,
                        )
                            : null,
                      ),

                      const SizedBox(height: 6),

                      SizedBox(
                        width: 60,
                        child: Text(
                          participant['name']?.toString().isNotEmpty == true
                              ? participant['name'].toString()
                              : participant['number'].toString(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: TextStyle(overflow: TextOverflow.ellipsis,
                            color: colors.text_color,
                            fontSize: 11,
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
