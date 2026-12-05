import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whats_app/constants/Colors.dart';
import 'package:whats_app/constants/widgets.dart';
import 'package:whats_app/router/route%20name,path.dart';

// linked device
class LinkedDevicesPage extends StatelessWidget {
  const LinkedDevicesPage({super.key});

  static const Color whatsappGreen = Color(0xFF1FA968);
  static const Color textColor = Color(0xFF555D60);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colors.bg_color,

      appBar: AppBar(
        backgroundColor: colors.bg_color,
        elevation: 0,
        scrolledUnderElevation: 0,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon:  Icon(
            Icons.arrow_back,
            color: colors.icon_color,
          ),
        ),
        title:  Text(
          'Linked devices',
          style: TextStyle(
            color: colors.icon_color,
            fontSize: 26,
            fontWeight: FontWeight.w400,
          ),
        ),
        titleSpacing: 0,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 22),
            child: Column(
              children: [
                const SizedBox(height: 25),
                Image(height: 130,
                  width: 230,
                  fit: BoxFit.fill,image: AssetImage('assets/icons/linkedDevice.png',
                  ),),
          
                const SizedBox(height: 28),
                const Text(
                  'Use WhatsApp\non other devices',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: textColor,
                    fontSize: 29,
                    height: 1.35,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 15),
          
                // Description
                const Text(
                  'You can link other devices\nto this account, including\nWindows, Mac and Web.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: WhatsAppColors.greyTextAndTicks,
                    fontSize: 17,
                    height: 1.5,
                    fontWeight: FontWeight.w400,
                  ),
                ),
          
                const SizedBox(height: 1),
                GestureDetector(
                  onTap: () {
                  },
                  child: const Text(
                    'Learn more',
                    style: TextStyle(
                      color: WhatsAppColors.primaryGreen,
                      fontSize: 17,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
                SizedBox(height: 20,),
                SizedBox(
                  width: double.infinity,
                  height: 40,
                  child: ElevatedButton(
                    onPressed: () {
                      //linking processes should be done here...
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: WhatsAppColors.primaryGreen,
                      foregroundColor: colors.bg_color,
                      elevation: 0,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(30),
                      ),
                    ),
                    child: const Text(
                      'Link a device',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
          
                const SizedBox(height: 20),
          
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Padding(
                      padding: EdgeInsets.only(top: 3, right: 12),
                      child: Icon(
                        Icons.lock_outline,
                        color: WhatsAppColors.greyTextAndTicks,
                        size: 13,
                      ),
                    ),

                    Flexible(
                      child: RichText(
                        textAlign: TextAlign.center,
                        text: const TextSpan(
                          style: TextStyle(
                            color: WhatsAppColors.greyTextAndTicks,
                            fontSize: 16,
                            height: 1.5,
                          ),
                          children: [
                            TextSpan(
                              text: 'Your personal messages are ',
                            ),
                            TextSpan(
                              text: 'end-to-end encrypted',
                              style: TextStyle(
                                color: WhatsAppColors.primaryGreen,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            TextSpan(
                              text: ' on all your devices.',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
          
                const SizedBox(height: 35),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

//status privacy
class StatusPrivacyPage extends StatefulWidget {
  const StatusPrivacyPage({super.key});

  @override
  State<StatusPrivacyPage> createState() => _StatusPrivacyPageState();
}

class _StatusPrivacyPageState extends State<StatusPrivacyPage> {

  // Selected audience
  String selectedAudience = 'My contacts';

  // Switch states
  bool allowSharing = true;
  bool facebookStory = false;
  bool instagramStory = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colors.bg_color,

      appBar: AppBar(
        backgroundColor: colors.bg_color,
        elevation: 0,
        scrolledUnderElevation: 0,
        toolbarHeight: 64,
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon:  Icon(
            Icons.arrow_back,
            color: colors.icon_color,
            size: 24,
          ),
        ),
        titleSpacing: 0,
        title:  Text(
          'Status privacy',
          style: TextStyle(
            color: colors.icon_color,
            fontSize: 20,
            fontWeight: FontWeight.w400,
          ),
        ),
        bottom: PreferredSize(
          preferredSize: const Size.fromHeight(1),
          child: Container(
            height: 1,
            color: Colors.white.withValues(alpha: 0.05),
          ),
        ),
      ),

      body: SafeArea(
        top: false,
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // Audience heading
              const Padding(
                padding: EdgeInsets.fromLTRB(22, 20, 22, 8),
                child: Text(
                  'Audience who can see my status',
                  style: TextStyle(fontWeight: FontWeight.w500,
                    color: WhatsAppColors.greyTextAndTicks,
                    fontSize: 13,
                  ),
                ),
              ),

              // Audience options
              _audienceTile(
                title: 'My contacts',
                icon: Icons.person_outline,
                value: 'My contacts',
              ),

              _audienceTile(
                title: 'My contacts except...',
                subtitle: '0 excluded · Edit ›',
                icon: Icons.person_add_alt_1_outlined,
                value: 'My contacts except...',
                onEdit: () {

                },
              ),

              _audienceTile(
                title: 'Only share with...',
                subtitle: '1 included · Edit ›',
                icon: Icons.person_add_alt_1_outlined,
                value: 'Only share with...',
                onEdit: () {
                },
              ),

              const SizedBox(height: 12),

              // Allow sharing section
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 22,
                  vertical: 20,
                ),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: Colors.white.withOpacity(0.06),
                    ),
                    bottom: BorderSide(
                      color: Colors.white.withOpacity(0.06),
                    ),
                  ),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.repeat,
                      color:WhatsAppColors.greyTextAndTicks,
                      size: 21,
                    ),

                    const SizedBox(width: 25),

                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children:  [
                          Text(
                            'Allow sharing',
                            style: TextStyle(
                              color: colors.icon_color,
                              fontSize: 15,
                            ),
                          ),
                          SizedBox(height: 3),
                          Text(
                            'Let people who can see your\nstatus reshare and forward\nit.',
                            style: TextStyle(
                              color: WhatsAppColors.greyTextAndTicks,
                              fontSize: 13,
                              height: 1.4,
                            ),
                          ),
                        ],
                      ),
                    ),

                    Switch(
                      value: allowSharing,
                      onChanged: (value) {
                        setState(() {
                          allowSharing = value;
                        });
                      },
                      activeTrackColor: WhatsAppColors.primaryGreen,
                      inactiveThumbColor: WhatsAppColors.greyTextAndTicks,
                      inactiveTrackColor: colors.form_color ,
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 16),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 22),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Share across apps',
                      style: TextStyle(
                        color: WhatsAppColors.greyTextAndTicks,
                        fontSize: 13,fontWeight: FontWeight.w700
                      ),
                    ),
                    SizedBox(height: 3),
                    Text(
                      'Automatically share your status to your\nFacebook or Instagram Stories.',
                      style: TextStyle(
                        color: WhatsAppColors.greyTextAndTicks,
                        fontSize: 13,fontWeight: FontWeight.w500,
                        height: 1.4,
                      ),
                    ),
                    SizedBox(height: 1),
                    Text(
                      'Manage in Accounts Centre',
                      style: TextStyle(
                        color: WhatsAppColors.primaryGreen,
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // Facebook story
              _appSharingTile(
                icon: Icons.facebook,
                title: 'Facebook Story',
                value: facebookStory,
                onChanged: (value) {
                  setState(() {
                    facebookStory = value;
                  });
                },
              ),

              // Instagram story
              _appSharingTile(
                icon: Icons.camera_alt_outlined,
                title: 'Instagram Story',
                value: instagramStory,
                onChanged: (value) {
                  setState(() {
                    instagramStory = value;
                  });
                },
              ),

              const SizedBox(height: 12),

              // Bottom information
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(22, 12, 22, 22),
                decoration: BoxDecoration(
                  border: Border(
                    top: BorderSide(
                      color: Colors.white.withOpacity(0.06),
                    ),
                  ),
                ),
                child: const Text(
                  "Changes to your privacy settings won't affect "
                      "statuses updates you've already sent.",
                  style: TextStyle(
                    color: WhatsAppColors.greyTextAndTicks,
                    fontSize: 12,fontWeight: FontWeight.w500,
                    height: 1.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _audienceTile({
    required String title,
    required String value,
    required IconData icon,
    String? subtitle,
    VoidCallback? onEdit,
  }) {
    final bool isSelected = selectedAudience == value;

    return InkWell(
      onTap: () {
        setState(() {
          selectedAudience = value;
        });
      },
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 9,
        ),
        child: Row(
          children: [
            CircleAvatar(
              radius: 22,
              backgroundColor: colors.form_color,
              child: Icon(
                icon,
                color: WhatsAppColors.greyTextAndTicks,
                size: 21,
              ),
            ),

            const SizedBox(width: 14),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style:  TextStyle(
                      color: colors.text_color,
                      fontSize: 15,
                    ),
                  ),

                  if (subtitle != null) ...[
                    const SizedBox(height: 4),

                    GestureDetector(
                      onTap: onEdit,
                      child: Text(
                        subtitle,
                        style: const TextStyle(
                          color: WhatsAppColors.primaryGreen,
                          fontSize: 13,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),

            const SizedBox(width: 8),

            Icon(
              isSelected
                  ? Icons.radio_button_checked
                  : Icons.radio_button_unchecked,
              color: isSelected ? WhatsAppColors.primaryGreen : WhatsAppColors.greyTextAndTicks,
              size: 21,
            ),
          ],
        ),
      ),
    );
  }

  Widget _appSharingTile({
    required IconData icon,
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: 22,
        vertical: 5,
      ),
      child: Row(
        children: [
          Icon(
            icon,
            color: WhatsAppColors.greyTextAndTicks,
            size: 21,
          ),

          const SizedBox(width: 24),

          Expanded(
            child: Text(
              title,
              style:  TextStyle(
                color: colors.text_color,
                fontSize: 15,
              ),
            ),
          ),

          Switch(
            value: value,
            onChanged: onChanged,
            activeTrackColor: WhatsAppColors.primaryGreen,
            inactiveThumbColor: WhatsAppColors.greyTextAndTicks,
            inactiveTrackColor: colors.form_color,
          ),
        ],
      ),
    );
  }
}

