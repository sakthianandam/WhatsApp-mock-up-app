import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whats_app/constants/Colors.dart';
import 'package:whats_app/constants/widgets.dart';
import 'package:whats_app/router/route%20name,path.dart';

class Updates extends StatefulWidget {
  const Updates({super.key});

  @override
  State<Updates> createState() => _UpdatesState();
}

class _UpdatesState extends State<Updates> {
  bool _isSearching = false;
  String _searchQuery = "";
  final TextEditingController _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      resizeToAvoidBottomInset: false,
      backgroundColor: colors.bg_color,
      body: SafeArea(
        child: Column(
          children: [
            // APP BAR
            SizedBox(
              height: 60,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  children: [
                    Expanded(
                      child: AnimatedContainer(
                        duration: const Duration(milliseconds: 400),
                        curve: Curves.easeInOut,
                        height: 45,
                        child: _isSearching
                            ? TextField(
                                controller: _searchController,
                                autofocus: true,
                                style: const TextStyle(color: Colors.white),
                                onChanged: (value) {
                                  setState(() {
                                    _searchQuery = value;
                                  });
                                },
                                decoration: InputDecoration(
                                  hintText: "Search updates...",
                                  hintStyle: const TextStyle(
                                    color: WhatsAppColors.greyTextAndTicks,
                                  ),
                                  prefixIcon: IconButton(
                                    onPressed: () {
                                      setState(() {
                                        _isSearching = false;
                                        _searchQuery = "";
                                        _searchController.clear();
                                      });
                                    },
                                    icon: Icon(
                                      Icons.arrow_back_outlined,
                                      color: colors.icon_color,
                                    ),
                                  ),
                                  contentPadding: EdgeInsets.zero,
                                  // Keeps text vertically centered
                                  filled: true,
                                  fillColor: colors.form_color,
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(25),
                                    borderSide: BorderSide.none,
                                  ),
                                ),
                              )
                            : Align(
                                alignment: Alignment.centerLeft,
                                child: Text(
                                  "Updates",
                                  style: TextStyle(
                                    color: colors.heading_color,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 24,
                                  ),
                                ),
                              ),
                      ),
                    ),
                    if (!_isSearching) ...[
                      iconbutton(Icons.search, () {
                        setState(() {
                          _isSearching = true;
                        });
                      }),
                      PopupMenuButton<String>(
                        color: colors.bg_color,
                        iconColor: colors.icon_color,
                        onSelected: (value) => context.push(value),
                        itemBuilder: (context) => [
                          PopupMenuItem(
                            value: 'Refresh contacts',
                            child: Text(
                              'Create channel',
                              style: TextStyle(color: colors.icon_color),
                            ),
                          ),
                          PopupMenuItem(
                            value: RoutePaths.StatusPrivacyPage,
                            child: Text(
                              'Status privacy',
                              style: TextStyle(color: colors.icon_color),
                            ),
                          ),
                          PopupMenuItem(
                            value: 'Refresh contacts',
                            child: Text(
                              'Starred',
                              style: TextStyle(color: colors.icon_color),
                            ),
                          ),
                          PopupMenuItem(
                            value: 'Settings selected',
                            child: Text(
                              'Ad preferences',
                              style: TextStyle(color: colors.icon_color),
                            ),
                          ),
                          PopupMenuItem(
                            value: RoutePaths.Events,
                            child: Text(
                              'Events',
                              style: TextStyle(color: colors.icon_color),
                            ),
                          ),
                          PopupMenuItem(
                            value: RoutePaths.settings,
                            child: Text(
                              'Settings',
                              style: TextStyle(color: colors.icon_color),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ],
                ),
              ),
            ),
            Expanded(child: SingleChildScrollView(child: Column(children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Status",
                      style: TextStyle(
                        color: colors.heading_color,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                    lockbutton(),
                  ],
                ),
              ),
              SingleChildScrollView(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    StatusBlock(
                      name: "Jonas Khanwald",
                      profileImage: "https://i.insider.com/5a3bd4ddec1ade66fc6cda47?width=700",
                    ),

                    StatusBlock(
                      name: "Martha Nielson",
                      profileImage: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQBnyNUD0LLX4Axn8zKiAPGrwvIbLiuN4Jn8RZhnIsraYuWKWANdiqwtLQq&s=10",
                    ),

                    StatusBlock(
                      name: "luna lovegood",
                      profileImage: "https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRQLrhTu1BsFjNkE1IpNOKe6zLIzz5bEN0tTTKOdPrl55Q6v2wm6A6Ujh_7Lz0MiIc6TZI2pMKNQwrGczWelQwj16lDb4NYhppYNEYs1g&s=10",
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      "Channels",
                      style: TextStyle(
                        color: colors.heading_color,
                        fontWeight: FontWeight.bold,
                        fontSize: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ],),))
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          SizedBox(
            width: 45,
            height: 45,
            child: FloatingActionButton(
              heroTag: "status edit",
              backgroundColor: colors.button_color,
              onPressed: () {},
              child: Icon(Icons.edit, color: colors.icon_color),
            ),
          ),
          const SizedBox(height: 10),
          SizedBox(
            height: 50,
            width: 50,
            child: FloatingActionButton(
              heroTag: 'status',
              onPressed: () {},
              backgroundColor: WhatsAppColors.primaryGreen,
              child: Icon(Icons.add_a_photo, color: colors.bg_color, size: 20),
            ),
          ),
        ],
      ),
    );
  }

  Widget lockbutton() {
    return GestureDetector(
      onTap: () {
        context.push(RoutePaths.StatusPrivacyPage);
      },
      child: CircleAvatar(
        radius: 15,
        child: Center(
          child: Icon(Icons.lock_sharp, color: colors.icon_color, size: 15),
        ),
        backgroundColor: colors.button_color,
      ),
    );
  }
}
