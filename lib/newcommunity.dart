import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whats_app/constants/Colors.dart';
import 'package:whats_app/constants/widgets.dart';

import 'dart:typed_data';

import 'package:image_picker/image_picker.dart';

class newCommunity extends StatelessWidget {
  const newCommunity({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colors.bg_color,
      appBar: AppBar(
        leading: iconbutton(Icons.close_rounded, () {
          context.pop();
        }),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Center(
            child: Column(
              children: [
                Image(
                  image: AssetImage('assets/icons/community.png'),fit: BoxFit.contain,
                  height: 200,
                  width: 200,
                ),
                Text(
                  'Create a new \n community',
                  style: TextStyle(
                    color: colors.icon_color,
                    fontWeight: FontWeight.w800,
                    fontSize: 22,
                  ),
                ),SizedBox(height: 10,),
                Text(
                  'Bring together a \nneighbourhood, school or \nmore. Create topic-based \ngroups for members, and \neasily send them admin\nannouncements.',
                  style: TextStyle(
                    fontSize: 15,
                    color: WhatsAppColors.greyTextAndTicks,
                    fontWeight: FontWeight.bold,
                  ),textAlign: TextAlign.center,
                ),SizedBox(height: 10,),
                GestureDetector(
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Column(
                        children: [
                          Text(
                            "See example",
                            style: TextStyle(
                              color: WhatsAppColors.primaryGreen,
                              fontWeight: FontWeight.w800,
                              fontSize: 15
                            ),
                          ),
                          Text(
                            "communities",
                            style: TextStyle(
                              color: WhatsAppColors.primaryGreen,
                              fontWeight: FontWeight.w800,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                      Icon(
                        Icons.chevron_right,
                        color: WhatsAppColors.primaryGreen,
                      ),
                    ],
                  ),
                  onTap: () {},
                ),SizedBox(height: 10,),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.only(
          bottom: 20,
          top: 10,
          left: 30,
          right: 30,
        ),
        child: SizedBox(
          width: MediaQuery.of(context).size.width,
          height: 40,
          child: TextButton(
            style: TextButton.styleFrom(
              backgroundColor: WhatsAppColors.primaryGreen,
            ),
            onPressed: () {
              Navigator.push(
                context,
                PageRouteBuilder(
                  pageBuilder: (context, animation, secondaryAnimation) =>
                      communityForm(),
                ),
              );
            },
            child: Text(
              'Get started',
              style: TextStyle(
                color: colors.bg_color,
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class communityForm extends StatefulWidget {
  const communityForm({super.key});

  @override
  State<communityForm> createState() => _communityFormState();
}

class _communityFormState extends State<communityForm> {
  final _formKey = GlobalKey<FormState>();

  Uint8List? communityImage;
  final TextEditingController groupNameController =
  TextEditingController();

  final TextEditingController descriptionController =
  TextEditingController();

  final ImagePicker picker = ImagePicker();

  Future<void> pickCommunityImage() async {
    final XFile? image = await picker.pickImage(
      source: ImageSource.gallery,
      imageQuality: 80,
    );

    if (image != null) {
      final bytes = await image.readAsBytes();

      setState(() {
        communityImage = bytes;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(backgroundColor: colors.bg_color,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(Icons.arrow_back),
        ),
        title: Text(
          'New community',
          style: TextStyle(color: colors.icon_color, fontSize: 24),
        ),
      ),

      body: SingleChildScrollView(
        child: Form(
          key: _formKey,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 33),
            child: Column(
              children: [
                const SizedBox(height: 25),

                // Community photo
                Center(
                  child: Column(
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          Container(
                            height: 120,
                            width: 120,
                            decoration: BoxDecoration(
                              color: Colors.grey.shade400,
                              borderRadius: BorderRadius.circular(40),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(40),
                              child: communityImage != null
                                  ? Image.memory(
                                      communityImage!,
                                      fit: BoxFit.cover,
                                    )
                                  : const Icon(
                                      Icons.people_rounded,
                                      size: 70,
                                      color: Colors.white,
                                    ),
                            ),
                          ),

                          Positioned(
                            right: -10,
                            bottom: -8,
                            child: CircleAvatar(
                              radius: 25,
                              backgroundColor: colors.bg_color,
                              child: CircleAvatar(
                                radius: 20,
                                backgroundColor: WhatsAppColors.primaryGreen,
                                child: IconButton(
                                  onPressed: pickCommunityImage,
                                  icon: const Icon(
                                    Icons.refresh,
                                    color: Colors.white,
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 14),

                      const Text(
                        'Change photo',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 15,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 30),

                // Community name
                TextFormField(
                  maxLength: 50,controller: groupNameController,
                  decoration: InputDecoration(
                    labelText: 'Community name',
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: const BorderSide(color: Colors.blueGrey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(
                        color: WhatsAppColors.primaryGreen,
                        width: 2,
                      ),
                    ),
                    counterText: null,
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Required';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 20),

                // Description
                TextFormField(maxLength: 100,
                  maxLines: 6,controller: descriptionController,
                  decoration: InputDecoration(
                    labelText: 'Description',
                    alignLabelWithHint: true,
                    floatingLabelBehavior: FloatingLabelBehavior.auto,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: const BorderSide(color: Colors.blueGrey),
                    ),
                    focusedBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide(
                        color: WhatsAppColors.primaryGreen,
                        width: 2,
                      ),
                    ),
                  ),
                  validator: (value) {
                    if (value == null || value.isEmpty) {
                      return 'Required';
                    }
                    return null;
                  },
                ),

                const SizedBox(height: 80),
              ],
            ),
          ),
        ),
      ),

      // Bottom right arrow button
      floatingActionButton: FloatingActionButton(
        backgroundColor: WhatsAppColors.primaryGreen,
        onPressed: () {
          if (_formKey.currentState!.validate()) {
            // Navigate to next page
          }
        },
        child: Icon(Icons.arrow_forward, color: colors.bg_color, size: 32),
      ),
    );
  }
}
