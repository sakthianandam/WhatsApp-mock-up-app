import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whats_app/constants/Colors.dart';
import 'package:whats_app/constants/widgets.dart';
import 'package:whats_app/router/route%20name,path.dart';

import 'constants/data.dart';

class Settings extends StatefulWidget {
  const Settings({super.key});

  @override
  State<Settings> createState() => _SettingsState();
}

class _SettingsState extends State<Settings> {
  late double center;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    center = MediaQuery.sizeOf(context).width / 2;
  }

  final ScrollController _scrollController = ScrollController();
  bool _showAppBarTitle = false;
  final double _expandedHeaderHeight = 230.0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    // Show username once the header has mostly collapsed
    final shouldShow =
        _scrollController.hasClients &&
        _scrollController.offset > (_expandedHeaderHeight - 80);

    if (shouldShow != _showAppBarTitle) {
      setState(() {
        _showAppBarTitle = shouldShow;
      });
    }
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colors.bg_color,
      body: CustomScrollView(
        controller: _scrollController,
        slivers: [
          SliverAppBar(
            pinned: true,
            floating: false,
            snap: false,
            backgroundColor: colors.bg_color,
            elevation: 0,
            surfaceTintColor: Colors.transparent,
            toolbarHeight: 56,
            expandedHeight: _expandedHeaderHeight,

            leading: IconButton(
              onPressed: () {
                context.pop();
              },
              icon: Icon(Icons.arrow_back, color: colors.icon_color),
            ),

            // Fades username in when scrolled down, hides it at the top
            title: AnimatedOpacity(
              opacity: _showAppBarTitle ? 1.0 : 0.0,
              duration: const Duration(milliseconds: 200),
              child: getUsername(
                style: TextStyle(
                  color: colors.icon_color,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),

            actions: [
              IconButton(
                onPressed: () {
                  context.push(RoutePaths.editProfile);
                },
                icon: Icon(Icons.edit, color: colors.icon_color),
              ),
              const SizedBox(width: 8),
              PopupMenuButton<String>(
                color: colors.bg_color,
                iconColor: colors.icon_color,
                onSelected: (value) => context.push(value),
                itemBuilder: (context) => [
                  PopupMenuItem(
                    value: '',
                    child: Text(
                      'Search',
                      style: TextStyle(color: colors.icon_color),
                    ),
                  ),
                  PopupMenuItem(
                    value: '',
                    child: Text(
                      'QR code',
                      style: TextStyle(color: colors.icon_color),
                    ),
                  ),
                ],
              ),
            ],
            flexibleSpace: FlexibleSpaceBar(
              collapseMode: CollapseMode.pin,
              background: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.only(top: 56),
                  child: buildProfileHeader(),
                ),
              ),
            ),
          ),

          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 5),
              child: GestureDetector(
                onTap: () {},
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  // Centers horizontally
                  children: [
                    Flexible(
                      child: getUsername(
                        style: TextStyle(
                          color: colors.icon_color,
                          fontSize: 20,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    Icon(Icons.keyboard_arrow_down, color: colors.icon_color),
                  ],
                ),
              ),
            ),
          ),
          // Settings list
          SliverList(
            delegate: SliverChildListDelegate([
              buildSettingTile(
                icon: Icons.currency_rupee,
                title: 'Payments',
                onTap: () {
                  context.push(RoutePaths.payments);
                },
              ),
              buildSettingTile(
                icon: Icons.stars_rounded,
                title: 'Subscriptions',
                subtitle: "explore premium benefits",
                onTap: () {},
              ),
              buildSettingTile(
                icon: Icons.devices,
                title: 'Linked devices',
                subtitle: 'use Whatsapp on other devices',
                onTap: () {
                  context.push(RoutePaths.LinkedDevicesPage);

                },
              ),
              buildSettingTile(
                icon: Icons.vpn_key_outlined,
                title: 'Account',
                subtitle: 'security notifications, change number',
                onTap: () {},
              ),
              buildSettingTile(
                icon: Icons.lock_outline,
                title: 'Privacy',
                subtitle: "blocked accounts,disappearing messages",
                onTap: () {
                  context.push(RoutePaths.Privacy);
                },
              ),
              buildSettingTile(
                icon: Icons.portrait_outlined,
                title: 'Lists',
                subtitle: 'Manage people and groups',
                onTap: () {},
              ),
              buildSettingTile(
                icon: Icons.chat_outlined,
                title: 'Chats',
                subtitle: 'chat history, backup',
                onTap: () {},
              ),
              buildSettingTile(
                icon: Icons.palette_outlined,
                title: 'Appearance',
                subtitle: 'chat theme, app icon, app theme',
                onTap: () {
                  showThemeDialog(context);
                },
              ),
              buildSettingTile(
                icon: Icons.cell_tower_rounded,
                title: 'Broadcast',
                subtitle: "manage lists and send broadcasts",
                onTap: () {
                  context.push(RoutePaths.Broadcasts);
                },
              ),
              buildSettingTile(
                icon: Icons.calendar_month_outlined,
                title: 'Events',
                subtitle: 'View and manage events',
                onTap: () {
                  context.push(RoutePaths.Events);

                },
              ),
              buildSettingTile(
                icon: Icons.notifications_none_outlined,
                title: 'Notifications',
                subtitle: "message,group & call tones",
                onTap: () {},
              ),
              buildSettingTile(
                icon: Icons.data_saver_off,
                title: 'Storage and data',
                subtitle: "network usage, auto-download",
                onTap: () {},
              ),
              buildSettingTile(
                icon: Icons.family_restroom,
                title: 'Parental controls',
                subtitle: "settings for your family",
                onTap: () {},
              ),
              buildSettingTile(
                icon: Icons.accessibility,
                title: 'Accessibility',
                subtitle: "increase contrast,animation",
                onTap: () {},
              ),
              buildSettingTile(
                icon: Icons.language_outlined,
                title: 'App language',
                subtitle: "English(device's language",
                onTap: () {},
              ),
              buildSettingTile(
                icon: Icons.help_outline_outlined,
                title: 'Help and feedback',
                subtitle: "Help centre, contact us, privacy policy",
                onTap: () {},
              ),
              buildSettingTile(
                icon: Icons.people_alt_outlined,
                title: 'Invite a friend',
                onTap: () {},
              ),
              buildSettingTile(
                icon: Icons.phone_android_outlined,
                title: 'App updates',
                onTap: () {},
              ),
              buildSettingTile(
                icon: Icons.all_inclusive,
                title: 'Invite a friend',
                subtitle: 'control your experience across WhatsApp,Facebook,Instagram and more.',
                onTap: () {},
              ),
              buildSectionTitle("Also from Meta"),
              SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    circbutton(Icons.camera_alt_outlined, "Instagram", () {}),
                    circbutton(Icons.facebook_outlined, "facebook", () {}),
                    circbutton(Icons.loop, "Threads", () {}),
                  ],
                ),
              ),
            ]),
          ),

          const SliverToBoxAdapter(child: SizedBox(height: 20)),
        ],
      ),
    );
  }

  Widget buildSettingTile({
    required IconData icon,
    required String title,
    VoidCallback? onTap,
    String? subtitle,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        width: double.infinity,
        color: colors.bg_color,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 15),
        child: Row(
          children: [
            Icon(icon, color: colors.icon_color, size: 20),

            const SizedBox(width: 16),

            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      color: colors.icon_color,
                      fontSize: 14,
                      fontWeight: FontWeight.w400,
                    ),
                  ),

                  if (subtitle != null)
                    Text(
                      subtitle,
                      maxLines: 3,
                      style: TextStyle(
                        color: WhatsAppColors.greyTextAndTicks,
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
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

  Widget buildSectionTitle(String title) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
      child: Text(
        title,
        style: const TextStyle(color: Colors.white54, fontSize: 13),
      ),
    );
  }

  Widget buildProfileHeader() {
    return GestureDetector(onTap: () => context.push(RoutePaths.editProfile),
      child: Stack(
        alignment: Alignment.center,
        clipBehavior: Clip.none,
        children: [
          getProfileImage(radius: 58),
          Positioned(
            top: 15,
            child: Container(
              padding: EdgeInsets.symmetric(horizontal: 13, vertical: 6),
              decoration: BoxDecoration(
                color: colors.form_color,
                borderRadius: BorderRadius.circular(20),
              ),
              child: getDescription(
                style: TextStyle(color: colors.icon_color, fontSize: 11),
              ),
            ),
          ),
          Positioned(
            top: 45,
            left: center - 20,
            child: CircleAvatar(backgroundColor: colors.form_color, radius: 4),
          ),
        ],
      ),
    );
  }
}
