import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whats_app/constants/Colors.dart';
import 'package:whats_app/constants/widgets.dart';
import 'package:whats_app/router/route%20name,path.dart';

import 'constants/data.dart';

class Callui extends StatefulWidget {
  final List<CallPerson> participants;
  final CallPerson caller;
  final bool initialVideo;

  const Callui({
    super.key,
    required this.participants,
    required this.caller,
    this.initialVideo = false,
  });

  @override
  State<Callui> createState() => _CalluiState();
}

class _CalluiState extends State<Callui> {
  late bool isSpeakerOn;
  late bool isVideoOn;
  bool isMuted = false;

  @override
  void initState() {
    super.initState();
    isVideoOn = widget.initialVideo;
    isSpeakerOn = widget.initialVideo || widget.participants.length > 1;
  }

  Widget _avatar(CallPerson person,
      {required double radius, required double iconSize}) {
    ImageProvider? provider;
    if (person.profileBytes != null) {
      provider = MemoryImage(person.profileBytes!);
    } else if (person.profile.trim().startsWith('http')) {
      provider = NetworkImage(person.profile.trim());
    }

    return CircleAvatar(
      radius: radius,
      backgroundColor: colors.button_color,
      backgroundImage: provider,
      child: provider == null
          ? Icon(Icons.person, size: iconSize, color: colors.icon_color)
          : null,
    );
  }

  Widget callBlock(CallPerson person) {
    final Color accentColor =
    person.isCurrentUser ? Colors.lightBlueAccent : Colors.amber;

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: colors.form_color,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: accentColor.withValues(alpha: 0.6),
          width: 1.5,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            person.displayName,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: TextStyle(
              color: accentColor,
              fontWeight: FontWeight.bold,
              fontSize: 16,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              _avatar(person, radius: 22, iconSize: 26),
              Stack(
                alignment: Alignment.center,
                children: [
                  CircleAvatar(
                    radius: 18,
                    backgroundColor:
                    Colors.lightGreenAccent.withValues(alpha: 0.2),
                  ),
                  Icon(
                    person.isCurrentUser && isMuted
                        ? Icons.mic_off
                        : Icons.multitrack_audio,
                    color: colors.icon_color,
                    size: 26,
                  ),
                ],
              ),
            ],
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final bool isGroupCall = widget.participants.length > 1;
    final List<CallPerson> allTiles = [
      ...widget.participants,
      widget.caller,
    ];

    return Scaffold(
        backgroundColor: colors.bg_color,
        appBar: AppBar(
          backgroundColor: Colors.transparent,
          elevation: 0,
          leading: iconbutton(Icons.keyboard_arrow_down, (){}),
          centerTitle: true,
          title: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.lock, size: 14, color: WhatsAppColors.greyTextAndTicks,),
              const SizedBox(width: 4),
              Text(
                'End-to-End Encrypted',
                style: TextStyle(
                    color: WhatsAppColors.greyTextAndTicks,
                    fontSize: 12, fontWeight: FontWeight.bold
                ),
              ),
            ],
          ),
          actions: [
            iconbutton(Icons.person_add_alt_1, () {}),
          ],
        ),
        body: Stack(children: [isGroupCall
            ? Padding(
          padding: const EdgeInsets.all(16.0),
          child: GridView.builder(
            itemCount: allTiles.length,
            gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12,
              mainAxisSpacing: 12,
              childAspectRatio: 0.78,
            ),
            itemBuilder: (context, index) => callBlock(allTiles[index]),
          ),
        )
            : Builder(
          builder: (context) {
            final person = widget.participants.first;
            return Center(
              child: Column(crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  const SizedBox(height: 20),
                  Text(
                    person.displayName,
                    style: TextStyle(
                      color: colors.heading_color,
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    person.number,
                    style: TextStyle(
                        color: WhatsAppColors.greyTextAndTicks,
                        fontSize: 14,fontWeight: FontWeight.bold
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    isVideoOn ? 'Video call' : 'Voice call',
                    style: TextStyle(
                        color: WhatsAppColors.greyTextAndTicks,
                        fontSize: 15,fontWeight: FontWeight.bold
                    ),
                  ),
                  const SizedBox(height: 12,),
                  _avatar(person, radius: 65, iconSize: 80),
                  const Spacer(),

                ],
              ),
            );
          },
        ),Positioned(
            bottom: 30,
            left: 16,
            right: 16,
            child: SafeArea(child: Container(
              padding: const EdgeInsets.symmetric(vertical: 20, horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.transparent,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  ElevatedButton(
                    onPressed: () => setState(() => isSpeakerOn = !isSpeakerOn),
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(18),
                      backgroundColor: isSpeakerOn ? colors.icon_color: colors
                          .bg_color,
                      foregroundColor: isSpeakerOn ? colors.bg_color :colors.icon_color,
                    ),
                    child: Icon(Icons.more_horiz_rounded, size: 26,),
                  ),
                  ElevatedButton(
                    onPressed: () => setState(() => isVideoOn = !isVideoOn),
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(18),
                      backgroundColor: isVideoOn ? colors.icon_color : colors
                          .bg_color,
                      foregroundColor: isVideoOn ? colors.bg_color : colors.icon_color,
                    ),
                    child: Icon(
                      isVideoOn ? Icons.videocam : Icons.videocam_off,
                      size: 26,
                    ),
                  ),
                  ElevatedButton(
                    onPressed: () => setState(() => isMuted = !isMuted),
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(18),
                      backgroundColor: isMuted ? colors.bg_color : colors.icon_color,
                      foregroundColor: isMuted ? colors.icon_color : colors.bg_color,
                    ),
                    child: Icon(isMuted ? Icons.mic_off : Icons.mic, size: 26,),
                  ),
                  ElevatedButton(
                    onPressed: () => context.pushReplacement(RoutePaths.homepage,extra: 3),
                    style: ElevatedButton.styleFrom(
                      shape: const CircleBorder(),
                      padding: const EdgeInsets.all(18),
                      backgroundColor: Colors.red,
                      foregroundColor: Colors.white,
                    ),
                    child: const Icon(Icons.call_end, size: 26),
                  ),
                ],
              ),
            )))],)
    );
  }
}
