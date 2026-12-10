import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whats_app/constants/Colors.dart';
import 'package:whats_app/constants/widgets.dart';
import 'package:whats_app/router/route%20name,path.dart';

class Calls extends StatefulWidget {
  const Calls({super.key});

  @override
  State<Calls> createState() => _CallsState();
}

class _CallsState extends State<Calls> {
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
      backgroundColor: colors.bg_color,
      body: SafeArea(
        child: Column(
          children: [
            //App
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
                                  hintText: "Name,number,@username",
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
                                  //const Icon(Icons.search, color: Colors.white),
                                  contentPadding: EdgeInsets.zero,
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
                                  "Calls",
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
                              'Clear call log',
                              style: TextStyle(color: colors.icon_color),
                            ),
                          ),
                          PopupMenuItem(
                            value: 'Refresh contacts',
                            child: Text(
                              'Scheduled calls',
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
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  circbutton(Icons.call, "Call", () {
                    context.push(RoutePaths.SelectCall);
                  }),
                  circbutton(Icons.calendar_month, "Schedule", () {}),
                  circbutton(Icons.dialpad, "Keypad", () {}),
                  circbutton(
                    Icons.favorite_border_outlined,
                    "Favorites",
                    () {},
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
                    "Recent",
                    style: TextStyle(
                      color: colors.heading_color,
                      fontWeight: FontWeight.bold,
                      fontSize: 20,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(child: callSec(_searchQuery)),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          context.push(RoutePaths.SelectCall);
        },
        backgroundColor: WhatsAppColors.primaryGreen,
        child: Icon(Icons.add_call, color: colors.bg_color, size: 20),
      ),
    );
  }
}
