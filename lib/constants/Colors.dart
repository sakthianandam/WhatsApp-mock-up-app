import 'package:flutter/material.dart';
bool dark_mode=false;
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