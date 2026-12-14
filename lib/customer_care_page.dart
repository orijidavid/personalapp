
import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class CustomerCarePage extends StatelessWidget {
  const CustomerCarePage({super.key});

  // Customer care contact details
  final String email = 'support@example.com';
  final String phone = '+2348012345678';

  // Open email application
  Future<void> sendEmail() async {
    final Uri emailUri = Uri.parse(
      'mailto:$email?subject=Feedback',
    );

    try {
      await launchUrl(
        emailUri,
        mode: LaunchMode.externalApplication,
      );
    } catch (e) {
      debugPrint('Could not open email application: $e');
    }
  }

  // Open phone dialler
  Future<void> makeCall() async {
    final Uri phoneUri = Uri(
      scheme: 'tel',
      path: phone,
    );

    try {
      if (await canLaunchUrl(phoneUri)) {
        await launchUrl(
          phoneUri,
          mode: LaunchMode.externalApplication,
        );
      }
    } catch (e) {
      debugPrint('Could not open phone dialler: $e');
    }
  }

  @override
  Widget build(BuildContext context) {

    // Detect current theme
    final bool isDarkMode =
        Theme.of(context).brightness == Brightness.dark;

    // Theme-dependent colours
    final Color cardColor = isDarkMode
        ? const Color(0xFF252525)
        : Colors.grey.shade100;

    final Color primaryTextColor = isDarkMode
        ? Colors.white
        : Colors.black87;

    final Color secondaryTextColor = isDarkMode
        ? Colors.grey.shade400
        : Colors.grey.shade600;

    final Color backgroundColor = Theme.of(context).scaffoldBackgroundColor;

    return Scaffold(
      backgroundColor: backgroundColor,

      appBar: AppBar(
        title: const Text(
          'Customer Care',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        elevation: 0,
        backgroundColor: backgroundColor,
        foregroundColor: primaryTextColor,
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [

              const SizedBox(height: 20),

              // Header Icon
              CircleAvatar(
                radius: 45,
                backgroundColor: isDarkMode
                    ? Colors.green.shade900
                    : Colors.green.shade50,
                child: const Icon(
                  Icons.support_agent,
                  size: 55,
                  color: Colors.green,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'How can we help you?',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: primaryTextColor,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                'Get in touch with our support team '
                    'through any of the options below.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 14,
                  color: secondaryTextColor,
                ),
              ),

              const SizedBox(height: 35),

              // EMAIL SUPPORT SECTION
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: isDarkMode
                        ? Colors.white10
                        : Colors.grey.shade200,
                  ),
                ),

                child: Column(
                  children: [

                    Icon(
                      Icons.email_outlined,
                      size: 42,
                      color: isDarkMode
                          ? Colors.greenAccent
                          : Colors.green.shade700,
                    ),

                    const SizedBox(height: 15),

                    Text(
                      'Email Support',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: primaryTextColor,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      'Send us your questions, complaints '
                          'or feedback.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        color: secondaryTextColor,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      email,
                      style: TextStyle(
                        fontSize: 14,
                        color: secondaryTextColor,
                      ),
                    ),

                    const SizedBox(height: 22),

                    SizedBox(
                      width: double.infinity,
                      height: 50,

                      child: ElevatedButton(
                        onPressed: sendEmail,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        child: const Text(
                          'Send Feedback',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

              // PHONE SUPPORT SECTION
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),

                decoration: BoxDecoration(
                  color: cardColor,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(
                    color: isDarkMode
                        ? Colors.white10
                        : Colors.grey.shade200,
                  ),
                ),

                child: Column(
                  children: [

                    Icon(
                      Icons.phone_outlined,
                      size: 42,
                      color: isDarkMode
                          ? Colors.greenAccent
                          : Colors.green.shade700,
                    ),

                    const SizedBox(height: 15),

                    Text(
                      'Phone Support',
                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.bold,
                        color: primaryTextColor,
                      ),
                    ),

                    const SizedBox(height: 10),

                    Text(
                      'Speak directly with our customer '
                          'care representatives.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 13,
                        color: secondaryTextColor,
                      ),
                    ),

                    const SizedBox(height: 12),

                    Text(
                      phone,
                      style: TextStyle(
                        fontSize: 14,
                        color: secondaryTextColor,
                      ),
                    ),

                    const SizedBox(height: 22),

                    SizedBox(
                      width: double.infinity,
                      height: 50,

                      child: ElevatedButton(
                        onPressed: makeCall,

                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),

                        child: const Text(
                          'Call Customer Care',
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 25),

            ],
          ),
        ),
      ),
    );
  }
}
