import 'package:flutter/material.dart';
import 'package:whats_app/constants/Colors.dart';
import 'package:go_router/go_router.dart';
import 'package:whats_app/router/route%20name,path.dart';

import 'constants/data.dart';

class Login extends StatefulWidget {
  const Login({super.key});

  @override
  State<Login> createState() => _LoginState();
}

class _LoginState extends State<Login> {
  final _formKey = GlobalKey<FormState>();

  final TextEditingController phoneController = TextEditingController();

  String selectedCountry = 'India';
  String countryCode = '+91';

  final Map<String, String> countries = {
    'India': '+91',
    'United States': '+1',
    'United Kingdom': '+44',
    'Canada': '+1',
    'Australia': '+61',
    'Pakistan': '+92',
    'Bangladesh': '+880',
    'Nepal': '+977',
  };

  @override
  void dispose() {
    phoneController.dispose();
    super.dispose();
  }

  void continueLogin() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    final phoneNumber = phoneController.text.trim();
    final fullPhoneNumber = '$countryCode $phoneNumber';

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: Colors.white,
          title: const Text(
            'Your entered the phone number:',
            style: TextStyle(fontSize: 18, color: Colors.blueGrey),
          ),

          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                fullPhoneNumber,
                style: const TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 12),

              Text(
                'Is this OK, or would you like to edit the number?',
                style: TextStyle(
                  color: Colors.black,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                ),
              ),
            ],
          ),
          actionsAlignment: MainAxisAlignment.spaceBetween,
          actions: [
            // Edit button
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);
              },
              child: Text(
                'Edit',
                style: TextStyle(
                  color: WhatsAppColors.primaryGreen,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            // OK button
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext);

                user.value = {
                  'username': '',
                  'email': '',
                  'number': fullPhoneNumber,
                  'profile': '',
                  'profileBytes': null,
                  'desc': '',
                };
                context.go(RoutePaths.homepage);
              },
              child: Text(
                'OK',
                style: TextStyle(
                  color: WhatsAppColors.primaryGreen,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: CustomScrollView(
          keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
          slivers: [
            SliverFillRemaining(
              hasScrollBody: false,
              child: Column(
                children: [
                  // App bar
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 18,
                      vertical: 10,
                    ),
                    child: Row(
                      children: [
                        Text(
                          'Enter your phone number',
                          style: TextStyle(
                            fontSize: 17,
                            fontWeight: FontWeight.w600,
                            color: WhatsAppColors.primaryGreen,
                          ),
                        ),
                        const Spacer(),
                      ],
                    ),
                  ),

                  const SizedBox(height: 18),

                  // Description
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 25),
                    child: RichText(
                      textAlign: TextAlign.center,
                      text: const TextSpan(
                        style: TextStyle(
                          fontSize: 15,
                          color: Colors.black87,
                          height: 1.5,
                        ),
                        children: [
                          TextSpan(
                            text: 'WhatsApp will need to verify your phone number. ',
                          ),
                          TextSpan(
                            text: "What's my number?",
                            style: TextStyle(color: Color(0xFF008F7A)),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 12),

                  // Country dropdown
                  SizedBox(
                    width: 135,
                    child: DropdownButtonFormField<String>(
                      initialValue: selectedCountry,
                      style: TextStyle(color: Colors.black),
                      isExpanded: true,
                      alignment: Alignment.center,
                      dropdownColor: WhatsAppColors.lightChatBg,
                      decoration: const InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 0,
                        ),
                        enabledBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF008F7A)),
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(color: Color(0xFF008F7A)),
                        ),
                      ),
                      icon: const Icon(
                        Icons.arrow_drop_down,
                        color: Color(0xFF008F7A),
                      ),
                      items: countries.keys.map((country) {
                        return DropdownMenuItem<String>(
                          value: country,
                          child: Center(
                            child: Text(
                              country,
                              style: const TextStyle(fontSize: 14),
                            ),
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        if (value != null) {
                          setState(() {
                            selectedCountry = value;
                            countryCode = countries[value]!;
                          });
                        }
                      },
                    ),
                  ),
                  const SizedBox(height: 25),
                  // Phone number input with country code
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 40),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Country  code
                        Padding(
                          padding: const EdgeInsets.only(top: 14),
                          child: Text(
                            countryCode,
                            style: const TextStyle(
                              fontSize: 14,
                              color: Colors.black,
                            ),
                          ),
                        ),

                        const SizedBox(width: 12),

                        // Phone number field
                        Expanded(
                          child: Form(
                            key: _formKey,
                            child: TextFormField(
                              controller: phoneController,
                              keyboardType: TextInputType.phone,
                              maxLength: selectedCountry == 'India' ? 10 : 15,
                              style: const TextStyle(
                                fontSize: 14,
                                color: Colors.black,
                              ),
                              decoration: InputDecoration(
                                hintText: 'phone number',
                                hintStyle: TextStyle(
                                  fontSize: 14,
                                  color: Colors.grey,
                                ),
                                counterText: '',
                                contentPadding: EdgeInsets.only(bottom: 8),
                                enabledBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: WhatsAppColors.primaryGreen,
                                  ),
                                ),
                                focusedBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(
                                    color: WhatsAppColors.primaryGreen,
                                    width: 1.5,
                                  ),
                                ),
                                errorBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(color: Colors.red),
                                ),
                                focusedErrorBorder: UnderlineInputBorder(
                                  borderSide: BorderSide(color: Colors.red),
                                ),
                              ),
                              validator: (value) => PhoneValidator.validate(
                                value,
                                selectedCountry: selectedCountry,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 10),

                  const Text(
                    'Carrier charges may apply',
                    style: TextStyle(fontSize: 12, color: Colors.grey),
                  ),

                  const Spacer(),

                  // Next button
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: SizedBox(
                      width: 85,
                      height: 42,
                      child: ElevatedButton(
                        onPressed: continueLogin,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: WhatsAppColors.primaryGreen,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(3),
                          ),
                        ),
                        child: const Text(
                          'NEXT',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class PhoneValidator {
  // Private constructor to prevent instantiation
  PhoneValidator._();

  // Pre-compiled RegExp patterns for maximum runtime efficiency
  static final RegExp _formattingChars = RegExp(r'[\s\-\(\)]');
  static final RegExp _digitsOnly = RegExp(r'^[0-9]+$');
  static final RegExp _internationalFormat = RegExp(r'^\+?[0-9]+$');
  static final RegExp _indianMobile = RegExp(r'^[6-9][0-9]{9}$');

  // Catches single repeated digits (9999999999) and repeating pairs (9898989898)
  static final RegExp _repeatedPatterns = RegExp(r'^(\d{1,2})\1+$');

  static const String _ascendingSeq = '01234567890123456789';
  static const String _descendingSeq = '98765432109876543210';

  // Validates a phone number based on the selected country.
  // Returns an error message string if invalid, or null if valid.
  static String? validate(String? value, {required String selectedCountry}) {
    if (value == null || value.trim().isEmpty) {
      return 'Enter phone number';
    }

    // 1. Strip spaces, dashes, and parentheses
    final cleaned = value.replaceAll(_formattingChars, '');
    final isIndia = selectedCountry.trim().toLowerCase() == 'india';

    // 2. Validate structure and length
    if (isIndia) {
      if (!_digitsOnly.hasMatch(cleaned)) {
        return 'Only numbers are allowed';
      }
      if (!_indianMobile.hasMatch(cleaned)) {
        return 'Enter a valid 10-digit mobile number';
      }
    } else {
      if (!_internationalFormat.hasMatch(cleaned)) {
        return 'Enter a valid phone number';
      }
      final digitCount = cleaned.startsWith('+')
          ? cleaned.length - 1
          : cleaned.length;
      if (digitCount < 7 || digitCount > 15) {
        return 'Phone number must be between 7 and 15 digits';
      }
    }

    // 3. Extract raw digits for spam/fake pattern detection
    final rawDigits = cleaned.startsWith('+') ? cleaned.substring(1) : cleaned;

    if (_isFakePattern(rawDigits)) {
      return 'Enter a valid phone number';
    }

    return null;
  }

  // Checks for repeated digits, repeating pairs, or sequential runs.
  static bool _isFakePattern(String digits) {
    // Rejects '0000000000', '9999999999', '9898989898', etc.
    if (_repeatedPatterns.hasMatch(digits)) {
      return true;
    }

    // Rejects '1234567890', '9876543210', '6789012345', etc.
    if (_ascendingSeq.contains(digits) || _descendingSeq.contains(digits)) {
      return true;
    }

    return false;
  }
}
