import 'package:flutter/material.dart';
import 'package:whats_app/constants/Colors.dart';
import 'package:intl/intl.dart';

DateTime now = DateTime.now();
String month = DateFormat.MMM().format(now);
String day = DateFormat.d().format(now);

class Events extends StatelessWidget {
  const Events({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: colors.bg_color,
      appBar: AppBar(
        title: Text(
          'Events',
          style: TextStyle(
            color: colors.icon_color,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            children: [
              Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 8.0, right: 12.0),
                    child: Column(
                      children: [
                        Text(
                          month,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                        Text(
                          day,
                          style: const TextStyle(fontWeight: FontWeight.bold),
                        ),
                      ],
                    ),
                  ),

                  // 2. Event Card Column
                  Expanded(
                    child: Container(
                      clipBehavior: Clip.antiAlias,
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 1.5,
                          color: Colors.grey.shade400,
                        ),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Container(
                            color: WhatsAppColors.lightChatBg,
                            child: Image(
                              height: 100,
                              width: 100,
                              image: AssetImage('assets/icons/events.png'),
                              fit: BoxFit.contain,
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Row(
                              children: [
                                // Expanded prevents horizontal text overflow
                                Expanded(
                                  child: Text.rich(
                                    TextSpan(
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: WhatsAppColors.greyTextAndTicks,
                                      ),
                                      children: [
                                        TextSpan(
                                          text: 'No\nupcoming\nevents\n',
                                          style: TextStyle(
                                            color: colors.icon_color,
                                            fontWeight: FontWeight.w600,
                                            fontSize: 14,
                                          ),
                                        ),
                                        const TextSpan(
                                          text: 'Create an\nevent and\ninvite guests\non or off\nWhatsApp.',
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                TextButton(
                                  onPressed: () {},
                                  child: Text(
                                    'create',
                                    style: TextStyle(
                                      color: WhatsAppColors.primaryGreen,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                ],
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {},
        backgroundColor: WhatsAppColors.primaryGreen,
        foregroundColor: Colors.white,
        child: Icon(Icons.edit_calendar_outlined,size: 20,),
      ),
    );
  }
}
