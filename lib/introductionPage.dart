import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:whats_app/constants/Colors.dart';
import 'package:whats_app/router/route name,path.dart';


class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery
        .of(context)
        .size
        .height;

    return Scaffold(backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 17),
            child: Column( mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const SizedBox(height: 48),
          
                // Welcome heading
                const Text(
                  'Welcome to WhatsApp',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.w700,
                    color: WhatsAppColors.primaryGreen,
                  ),
                ),
          
                SizedBox(height:20),
          
                // WhatsApp illustration
                Center(child: Image(
                  image: AssetImage('assets/icons/whatsapp_illustration.png'),
                  height: 300,
                  width: 300,
                  fit
                  :BoxFit.contain),),
          
                SizedBox(height:20),
          
                // Privacy policy and terms
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 5),
                  child: RichText(
                    textAlign: TextAlign.center,
                    text: const TextSpan(
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.5,
                        color: WhatsAppColors.greyTextAndTicks,
                      ),
                      children: [
                        TextSpan(text: 'Read our '),
                        TextSpan(
                          text: 'Privacy Policy',
                          style: TextStyle(
                            color:WhatsAppColors.blueCheck,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        TextSpan(
                          text: '. Tap "Agree and\ncontinue" to accept the ',
                        ),
                        TextSpan(
                          text: 'Terms of Service',
                          style: TextStyle(
                            color: WhatsAppColors.blueCheck,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        TextSpan(text: '.'),
                      ],
                    ),
                  ),
                ),
          
                const SizedBox(height: 20),
          
                // Agree button
                SizedBox(
                  width: double.infinity,
                  height: 36,
                  child: ElevatedButton(
                      onPressed: () {
                        context.goNamed(RouteNames.Login);
                      },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: WhatsAppColors.primaryGreen,
                      foregroundColor: Colors.white,
                      elevation: 2,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                    child: const Text(
                      'AGREE AND CONTINUE',
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ),
          
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
