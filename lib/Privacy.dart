import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whats_app/router/route%20name,path.dart';

import 'constants/Colors.dart';

class Privacy extends StatefulWidget {
  const Privacy({super.key});

  @override
  State<Privacy> createState() => _PrivacyState();
}

class _PrivacyState extends State<Privacy> {
  bool ReadReceipt = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Privacy',
          style: TextStyle(
            color: colors.icon_color,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(5),
          child: Column(
            children: [
              SizedBox(height: 10),
              Text(
                'Who can see my personal info',
                style: TextStyle(
                  color: Colors.blueGrey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),

              settingTile('Last seen and online', 'My contacts', false, () {}),
              settingTile('Profile picture', 'Everyone', false, () {}),
              settingTile('About', 'Everyone', false, () {}),
              settingTile('Links', 'My contacts', false, () {}),
              settingTile('Status', '1 contacts selected', false, () {
                context.push(RoutePaths.StatusPrivacyPage);
              }),
              settingTile(
                'Links',
                "if turned off, you won't send or receive Read receipts.Read receipts are always sent for group chats",
                true,
                () {},
              ),
              SizedBox(height: 10),

              Divider(),
              SizedBox(height: 10),

              Text(
                'Disappearing messages',
                style: TextStyle(
                  color: Colors.blueGrey,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 10),
              ListTile(
                title: Text(
                  'Default message timer',
                  style: TextStyle(
                    color: colors.icon_color,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                subtitle: const Text(
                  'Start new chats with disappearing messages set to your timer',
                  style: TextStyle(
                    color: Colors.grey,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                trailing: const Padding(
                  padding: EdgeInsets.only(top: 2),
                  child: Text(
                    'Off',
                    style: TextStyle(
                      color: Colors.grey,
                      fontWeight: FontWeight.w400,
                      fontSize: 14,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 10),

              Divider(),
              SizedBox(height: 10),

              settingTile('Groups', 'Everyone', false, () {}),
              settingTile('Live location', '', false, () {}),
              settingTile('Calls', 'Silence unknown callers', false, () {}),
              settingTile(
                'Contacts',
                'Blocked accounts, WhatsApp contacts',
                false,
                () {},
              ),
              settingTile('Chat lock', '', false, () {}),
              settingTile(
                'Allow camera effects',
                "Use effects in the camera and video calls",
                true,
                () {},
              ),
              settingTile(
                'Advanced',
                'Protect IP address in calls, Disable link previews',
                false,
                () {},
              ),
              SizedBox(height: 10),

              Divider(),
              SizedBox(height: 10),

              settingTile(
                'Privacy checkup',
                'Control your privacy and choose the right settings for you',
                false,
                () {},
              ),
              SizedBox(height: 20),
            ],
          ),
        ),
      ),
    );
  }

  Widget settingTile(
    String heading,
    String subtitle,
    bool button,
    VoidCallback? callback,
  ) {
    return ListTile(
      title: Text(
        heading,
        style: TextStyle(color: colors.icon_color, fontWeight: FontWeight.w400),
      ),
      subtitle: Text(
        subtitle,
        overflow: TextOverflow.visible,
        style: TextStyle(color: Colors.grey, fontWeight: FontWeight.bold),
      ),
      trailing: button
          ? Switch(
              value: ReadReceipt,
              onChanged: (value) {
                setState(() {
                  ReadReceipt = value;
                });
              },
              activeTrackColor: WhatsAppColors.primaryGreen,
              inactiveThumbColor: WhatsAppColors.greyTextAndTicks,
              inactiveTrackColor: colors.form_color,
            )
          : null,
      onTap: callback,
    );
  }
}
