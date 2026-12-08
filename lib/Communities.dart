import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whats_app/constants/Colors.dart';
import 'package:whats_app/constants/widgets.dart';
import 'package:whats_app/router/route%20name,path.dart';

class Communities extends StatefulWidget {
  const Communities({super.key});

  @override
  State<Communities> createState() => _CommunitiesState();
}

class _CommunitiesState extends State<Communities> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colors.bg_color,
      body: SafeArea(
        child: Column(
          children: [
            SizedBox(
              height: 60,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 15),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      "Communities",
                      style: TextStyle(
                        color: colors.heading_color,
                        fontWeight: FontWeight.bold,
                        fontSize: 24,
                      ),
                    ),
                    PopupMenuButton<String>(
                      color: colors.bg_color,
                      iconColor: colors.icon_color,
                      onSelected: (value) => context.push(value),
                      itemBuilder: (context) => [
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
                ),
              ),
            ),
            ListTile(
              leading: Stack(
                clipBehavior: Clip.none,
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                      color: Colors.grey,
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: Icon(Icons.person_3, color: Colors.white),
                  ),
                  Positioned(
                    right: -1,
                    bottom: -5,
                    child: CircleAvatar(
                      radius: 8,
                      backgroundColor: WhatsAppColors.primaryGreen,
                      child: Center(child: Icon(Icons.add, color: colors.bg_color,size: 14,)),
                    ),
                  ),
                ],
              ),
              title: Text(
                'New community',
                style: TextStyle(
                  color: colors.icon_color,
                  fontWeight: FontWeight.bold,
                ),
              ),onTap:() {
                context.push(RoutePaths.newCommunity);
              } ,
            ),
          ],
        ),
      ),
    );
  }
}
