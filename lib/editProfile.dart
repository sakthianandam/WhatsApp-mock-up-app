import 'dart:typed_data';

import 'package:whats_app/constants/Colors.dart';
import 'package:whats_app/constants/data.dart';
import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

class editProfile extends StatefulWidget {
  const editProfile({super.key});

  @override
  State<editProfile> createState() => _editProfileState();
}

class _editProfileState extends State<editProfile> {
  Uint8List? selectedImageBytes;
  final ImagePicker picker = ImagePicker();

  bool isLocalImage(String path) {
    return path.isNotEmpty && !path.startsWith('http');
  }

  // Pick image from gallery
  Future<void> pickProfileImage() async {
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 85,
    );

    if (image != null) {
      final bytes = await image.readAsBytes();

      user.value = {...user.value, 'profileBytes': bytes};
    }
  }

  // Edit username or description
  void editField(String key, String title) {
    final controller = TextEditingController(text: user.value[key] ?? '');
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: colors.bg_color,
          title: Text(
            'Edit $title',
            style: TextStyle(color: colors.icon_color,fontSize: 15),
          ),
          content: TextField(
            controller: controller,
            autofocus: true,
            maxLines: key == 'desc' ? 2 : 1,
            style: TextStyle(color: colors.icon_color),
            decoration: const InputDecoration(
              enabledBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.teal),
              ),
              focusedBorder: UnderlineInputBorder(
                borderSide: BorderSide(color: Colors.teal),
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text('Cancel', style: TextStyle(color: colors.icon_color)),
            ),
            TextButton(
              style: TextButton.styleFrom(
                backgroundColor: WhatsAppColors.primaryGreen,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                user.value = {...user.value, key: controller.text.trim()};

                Navigator.pop(context);
              },
              child: const Text('Save'),
            ),
          ],
        );
      },
    );
  }

  // Profile image widget
  Widget profileImage() {
    return getProfileImage(radius: 58);
  }

  // Reusable information tile
  Widget profileTile({
    required IconData icon,
    required String title,
    required String value,
    required VoidCallback onEdit,
  }) {
    return GestureDetector(
      onTap: onEdit,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: colors.icon_color,
              size: 20,
            ),

            const SizedBox(width: 25),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: colors.icon_color,
                      fontSize: 14,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    value,
                    style: const TextStyle(
                      color: WhatsAppColors.greyTextAndTicks,
                      fontSize: 14,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colors.bg_color,

      appBar: AppBar(
        backgroundColor: colors.bg_color,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: colors.icon_color),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Profile',
          style: TextStyle(
            color: colors.icon_color,
            fontSize: 20,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),

      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 35),

            // Profile photo
            Center(
              child: Stack(
                children: [
                  profileImage(),

                  Positioned(
                    bottom: 2,
                    right: 2,
                    child: GestureDetector(
                      onTap: pickProfileImage,
                      child: Container(
                        padding: const EdgeInsets.all(8),
                        decoration: const BoxDecoration(
                          color: WhatsAppColors.primaryGreen,
                          shape: BoxShape.circle,
                        ),
                        child: Icon(
                          Icons.camera_alt,
                          color: colors.bg_color,
                          size: 19,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 35),

            // Username
            profileTile(
              icon: Icons.person_outline,
              title: 'Name',
              value: user.value['username'],
              onEdit: () => editField('username', 'Name'),
            ),

            const SizedBox(height: 25),

            // About
            profileTile(
              icon: Icons.info_outline,
              title: 'About',
              value: user.value['desc'] ?? '',
              onEdit: () => editField('desc', 'About'),
            ),

            const SizedBox(height: 25),
            //username
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.alternate_email_outlined,
                    color: WhatsAppColors.greyTextAndTicks,
                    size: 20,
                  ),
                  const SizedBox(width: 25),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Username',
                          style: TextStyle(
                            color: colors.icon_color,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Reserve username',
                          style: TextStyle(
                            color: WhatsAppColors.primaryGreen,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            // Phone
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Icon(Icons.phone, color: colors.icon_color, size: 20),
                  const SizedBox(width: 25),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Phone',
                          style: TextStyle(
                            color: colors.icon_color,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          user.value['number'],
                          style: TextStyle(
                            color: WhatsAppColors.greyTextAndTicks,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 25),
            //links
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const Icon(
                    Icons.link_outlined,
                    color: WhatsAppColors.greyTextAndTicks,
                    size: 20,
                  ),
                  const SizedBox(width: 25),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          ' Links',
                          style: TextStyle(
                            color: colors.icon_color,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'Add links',
                          style: TextStyle(
                            color: WhatsAppColors.primaryGreen,
                            fontSize: 14,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
