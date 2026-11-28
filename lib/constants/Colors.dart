import 'package:flutter/material.dart';
bool dark_mode=true;
class colors{
  static Color text_color=dark_mode?WhatsAppColors.greyTextAndTicks:Colors.black;
  static Color icon_color=dark_mode?Colors.white:Colors.black;
  static Color bg_color=dark_mode?Colors.black:Colors.white;
  static Color form_color=dark_mode?WhatsAppColors.darkSurfaceGrey:Colors.white;
  static Color button_color=dark_mode?WhatsAppColors.darkSurfaceGrey:WhatsAppColors.lightChatBg;
  static Color heading_color=dark_mode?WhatsAppColors.lightSurfaceGrey:Colors.black;


}
class WhatsAppColors {
  static const Color primaryGreen = Color(0xFF25D366);
  static const Color darkTeal = Color(0xFF075E54);
  static const Color teal = Color(0xFF128C7E);
  static const Color blueCheck = Color(0xFF34B7F1);
  static const Color chatBubble = Color(0xFFDCF8C6);
  static const Color chatBg = Color(0xFFECE5DD);
  // Light Mode UI
  static const Color lightChatBubble  = Color(0xFFDCF8C6);
  static const Color lightChatBg      = Color(0xFFECE5DD);
  static const Color lightSurfaceGrey = Color(0xFFF0F2F5);
  static const Color greyTextAndTicks = Color(0xFF8696A0);

  // Dark Mode UI
  static const Color darkChatBg       = Color(0xFF0B141A);
  static const Color darkSurfaceGrey  = Color(0xFF202C33);
  static const Color darkDividerGrey  = Color(0xFF2A3942);
}


Future<void> showThemeDialog(BuildContext context) async {
  await showDialog(
    context: context,
    builder: (dialogContext) {
      return StatefulBuilder(
        builder: (context, setDialogState) {

          return AlertDialog(
            backgroundColor: colors.bg_color,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20),
            ),

            title: Text(
              'Choose Theme',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: colors.text_color,
                fontWeight: FontWeight.bold,
              ),
            ),

            content: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [

                const Icon(
                  Icons.wb_sunny_rounded,
                  color: Colors.orange,
                  size: 28,
                ),

                const SizedBox(width: 12),

                GestureDetector(
                  onTap: () {
                    setDialogState(() {
                      dark_mode = !dark_mode;
                    });
                  },

                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: 65,
                    height: 34,

                    padding: const EdgeInsets.all(3),

                    decoration: BoxDecoration(
                      color: dark_mode
                          ? Colors.blueGrey.shade800
                          : Colors.orange.shade100,

                      borderRadius: BorderRadius.circular(30),
                    ),

                    child: AnimatedAlign(
                      duration: const Duration(milliseconds: 250),

                      alignment: dark_mode
                          ? Alignment.centerRight
                          : Alignment.centerLeft,

                      child: Container(
                        width: 28,
                        height: 28,

                        decoration: const BoxDecoration(
                          color: Colors.white,
                          shape: BoxShape.circle,
                        ),

                        child: Icon(
                          dark_mode
                              ? Icons.nightlight_round
                              : Icons.wb_sunny_rounded,

                          size: 18,

                          color: dark_mode
                              ? Colors.indigo
                              : Colors.orange,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                const Icon(
                  Icons.nightlight_round,
                  color: Colors.indigo,
                  size: 28,
                ),
              ],
            ),

            actionsAlignment: MainAxisAlignment.center,

            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext);
                },

                child: const Text(
                  'Done',
                  style: TextStyle(
                    color: Colors.green,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
          );
        },
      );
    },
  );
}
