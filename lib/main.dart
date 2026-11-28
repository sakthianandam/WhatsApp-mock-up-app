import 'package:flutter/material.dart';
import 'package:whats_app/Calls.dart';
import 'package:whats_app/Communities.dart';
import 'package:whats_app/chats.dart';
import 'package:whats_app/Updates.dart';
import 'package:whats_app/constants/Colors.dart';
import 'package:whats_app/router/app%20router.dart';

void main() {
  runApp(const whatsapp());
}

List<Widget> screens = [Chats(), Updates(),Communities(),Calls()];
int select = 0;

class whatsapp extends StatelessWidget {
  const whatsapp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: appRouter,
    );
  }
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {

  int select = 0;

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
  Widget build(BuildContext context) {
    return Scaffold(
      body: screens[select],

      bottomNavigationBar: SafeArea(
        child: Container(
          height: 60,
          margin: const EdgeInsets.only(
            left: 5,
            right: 5,
            bottom: 5,
          ),

          decoration: BoxDecoration(
            color: colors.bg_color,
          ),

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

                  borderRadius: BorderRadius.circular(15),

                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [

                      Stack(
                        clipBehavior: Clip.none,
                        children: [

                          AnimatedContainer(
                            duration: const Duration(
                              milliseconds: 200,
                            ),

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
                              color: isSelected?WhatsAppColors.darkTeal:colors.icon_color,
                            ),
                          ),

                          // Chats notification badge
                          if (index == 0)
                            Positioned(
                              right: -3,
                              top: -7,

                              child: Container(
                                width: 15,
                                height: 13,

                                alignment: Alignment.center,

                                decoration: const BoxDecoration(
                                  color: Colors.green,
                                  shape: BoxShape.circle,
                                ),

                                /*child: const Text(
                                  "6",
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 8,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),*/
                              ),
                            ),
                        ],
                      ),

                      const SizedBox(height: 3),

                      // Navigation label
                      Text(
                        labels[index],
                        style: TextStyle(
                          fontSize: 12,
                          color: colors.icon_color,
                          fontWeight: isSelected?FontWeight.w800:FontWeight.w500,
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
