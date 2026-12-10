
import 'package:whats_app/Calls.dart';
import 'package:whats_app/Communities.dart';
import 'package:whats_app/chats.dart';
import 'package:whats_app/Updates.dart';
import 'package:flutter/material.dart';

import 'constants/Colors.dart';

class MyHomePage extends StatefulWidget {
  final int initialIndex;

  const MyHomePage({
    super.key,
    this.initialIndex = 0,
  });

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  late int select;

  final List<Widget> screens = [
    Chats(),
    Updates(),
    Communities(),
    Calls(),
  ];

  final List<IconData> icons = [
    Icons.chat,
    Icons.donut_large,
    Icons.groups_outlined,
    Icons.call_outlined,
  ];

  final List<String> labels = [
    "Chats",
    "Updates",
    "Communities",
    "Calls",
  ];
  @override
  void initState() {
    super.initState();

    select = widget.initialIndex.clamp(0, 3);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[select],
      bottomNavigationBar: Container(
        width: double.infinity,
        height: 65,
        decoration: BoxDecoration(
          color: colors.bg_color,
        ),
        child: SafeArea(
          top: false,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(4, (index) {
              bool isSelected = select == index;

              return Expanded(
                child: InkWell(
                  onTap: () {
                    setState(() {
                      select = index;
                    });
                  },
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? WhatsAppColors.chatBubble
                                  : Colors.transparent,
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: Icon(
                              icons[index],
                              size: 20,
                              color: isSelected
                                  ? WhatsAppColors.darkTeal
                                  : colors.icon_color,
                            ),
                          ),
                          if (index == 0)
                            Positioned(
                              right: -3,
                              top: -7,
                              child: Container(
                                width: 15,
                                height: 13,
                                decoration: const BoxDecoration(
                                  color: Colors.green,
                                  shape: BoxShape.circle,
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 3),
                      Text(
                        labels[index],
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 12,
                          color: colors.icon_color,
                          fontWeight: isSelected
                              ? FontWeight.w800
                              : FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            }),
          ),
        ),
      ),
    );
  }
}
