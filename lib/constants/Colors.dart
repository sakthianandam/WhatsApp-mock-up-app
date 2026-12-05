import 'package:flutter/material.dart';

import 'package:flutter/material.dart';

class AppTheme {
  static ValueNotifier<bool> isDark =
  ValueNotifier<bool>(true);
}

class colors {
  static bool get darkMode => AppTheme.isDark.value;

  static Color get text_color =>
      darkMode ? WhatsAppColors.greyTextAndTicks : Colors.black;

  static Color get icon_color =>
      darkMode ? Colors.white : Colors.black;

  static Color get bg_color =>
      darkMode ? Colors.black : Colors.white;

  static Color get form_color =>
      darkMode ? WhatsAppColors.darkSurfaceGrey : Colors.white;

  static Color get button_color =>
      darkMode ? WhatsAppColors.darkSurfaceGrey : WhatsAppColors.lightChatBg;

  static Color get heading_color =>
      darkMode ? WhatsAppColors.lightSurfaceGrey : Colors.black;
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
                        AppTheme.isDark.value = !AppTheme.isDark.value;
                      });
                    },

                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 250),
                    width: 65,
                    height: 34,

                    padding: const EdgeInsets.all(3),

                    decoration: BoxDecoration(
                      color: colors.darkMode
                          ? Colors.blueGrey.shade800
                          : Colors.orange.shade100,

                      borderRadius: BorderRadius.circular(30),
                    ),

                    child: AnimatedAlign(
                      duration: const Duration(milliseconds: 250),

                      alignment: colors.darkMode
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
                          colors.darkMode
                              ? Icons.nightlight_round
                              : Icons.wb_sunny_rounded,

                          size: 18,

                          color: colors.darkMode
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
