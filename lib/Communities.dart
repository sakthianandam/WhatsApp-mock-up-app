import 'package:flutter/material.dart';
import 'package:whats_app/constants/Colors.dart';
import 'package:whats_app/constants/widgets.dart';

class Communities extends StatefulWidget {
  const Communities({super.key});

  @override
  State<Communities> createState() => _CommunitiesState();
}

class _CommunitiesState extends State<Communities> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(backgroundColor: colors.bg_color,
      body: Column(
        children: [
          SizedBox(height: 60,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Communities",
                    style: TextStyle(
                      color:colors.heading_color,
                      fontWeight: FontWeight.bold,
                      fontSize: 24,
                    ),
                  ),
                  PopupMenuButton<String>(
                    color: colors.bg_color,iconColor: colors.icon_color,
                    //onSelected: (value) => showMessage(value),
                    itemBuilder: (context) => [
                      PopupMenuItem(
                        value: 'help selected',
                        child: Text('Settings',style: TextStyle(color: colors.icon_color),),
                      ),
                    ],
                  )            ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
