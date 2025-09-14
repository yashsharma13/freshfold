import 'package:flutter/material.dart';
import 'package:my_app/components/custom_bottom_navbar.dart';
import 'package:my_app/components/profile_navbar.dart';
import 'package:my_app/screens/account_page.dart';
import 'package:my_app/screens/contact_us.dart';
import 'package:my_app/screens/profile_page.dart';

class NotificationPage extends StatefulWidget {
  const NotificationPage({super.key});

  @override
  State<NotificationPage> createState() => _NotificationPageState();
}

class _NotificationPageState extends State<NotificationPage> {
  String? selectedOption;

  Widget buildRadio(String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(
        vertical: 2,
      ), // very small vertical space
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Transform.scale(
            scale: 0.8, // Shrinks the radio button circle size
            child: Radio<String>(
              visualDensity: VisualDensity(horizontal: -4, vertical: -4),
              materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
              value: value,
              groupValue: selectedOption,
              onChanged: (val) {
                setState(() {
                  selectedOption = val;
                });
              },
            ),
          ),
          const SizedBox(width: 4), // small gap between radio and text
          Text(value, style: const TextStyle(fontSize: 13)),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ProfileNavbar(username: 'Sharanya'),
      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 1),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Back button and search bar
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 20),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const ContactUs(),
                        ),
                      );
                    },
                    child: Row(
                      children: const [
                        Icon(Icons.arrow_back, size: 20),
                        SizedBox(width: 4),
                        Text(
                          'Back',
                          style: TextStyle(
                            fontFamily: 'Inter',
                            fontSize: 14,
                            fontWeight: FontWeight.w400,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 50),
                  SizedBox(
                    width: 214,
                    height: 26.31,
                    child: TextField(
                      decoration: InputDecoration(
                        contentPadding: EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 0,
                        ),
                        hintText: 'Search...',
                        prefixIcon: Icon(Icons.search, size: 18),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(2),
                          borderSide: BorderSide(color: Colors.grey),
                        ),
                      ),
                      style: TextStyle(fontSize: 14),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            // Side-by-side layout
            // Row(
            //   crossAxisAlignment: CrossAxisAlignment.start,
            //   children: [
            //     Column(
            //       crossAxisAlignment: CrossAxisAlignment.start,
            //       children: const [
            //         Text('Profile'),
            //         SizedBox(height: 10),
            //         Text('Account'),
            //         SizedBox(height: 10),
            //         Text(
            //           'Notifications',
            //           style: TextStyle(fontWeight: FontWeight.bold),
            //         ),
            //       ],
            //     ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Left Navigation
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const ProfilePage(),
                          ),
                        );
                      },
                      child: const Text(
                        'profile',
                        style: TextStyle(
                          color:
                              Colors.blue, // Optional: make it look like a link
                          decoration:
                              TextDecoration.underline, // Optional: underline
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    // ACCOUNT with tap to navigate
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const AccountPage(),
                          ),
                        );
                      },
                      child: const Text(
                        'Account',
                        style: TextStyle(
                          color:
                              Colors.blue, // Optional: make it look like a link
                          decoration:
                              TextDecoration.underline, // Optional: underline
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    // const Text('Notifications'),
                    const Text(
                      'Notifications',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                const SizedBox(width: 30),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Notifications",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        "Configure how you receive notifications.",
                        style: TextStyle(color: Colors.grey, fontSize: 10),
                      ),
                      const SizedBox(height: 15),
                      Container(
                        width: 282.7,
                        height: 0.6,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Color(0xFFE4E4E7),
                            width: 0.58,
                          ),
                        ),
                      ),
                      const SizedBox(height: 20),

                      // Notify section
                      const Text(
                        "Notify me about...",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 10),
                      buildRadio("Personal Reminders"),
                      buildRadio("Order Updates"),
                      buildRadio("Payment Updates"),

                      const SizedBox(height: 30),

                      // Email Notifications Title
                      Text(
                        "Email Notifications",
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                      const SizedBox(height: 10),

                      // Cards for email types
                      NotificationCard(
                        title: 'Communication emails',
                        subtitle: 'Receive emails about your account activity.',
                      ),
                      NotificationCard(
                        title: 'Marketing emails',
                        subtitle:
                            'Receive emails about new services, features, and more.',
                      ),
                      NotificationCard(
                        title: 'Service emails',
                        subtitle:
                            'Updates on orders, payments to stay informed.',
                        enabled: true,
                      ),
                      NotificationCard(
                        title: 'Security emails',
                        subtitle:
                            'Receive emails about your account activity and security.',
                        enabled: true,
                      ),

                      const SizedBox(height: 15),

                      // Checkbox
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Padding(
                            padding: const EdgeInsets.only(
                              top: 0,
                            ), // small upward shift
                            child: Checkbox(
                              value: false,
                              onChanged: (_) {},
                              visualDensity: VisualDensity.compact,
                              materialTapTargetSize:
                                  MaterialTapTargetSize.shrinkWrap,
                            ),
                          ),
                          const SizedBox(
                            width: 8,
                          ), // space between checkbox and text
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: const [
                                Text(
                                  'Use different settings for my mobile devices',
                                  style: TextStyle(fontWeight: FontWeight.w500),
                                ),
                                SizedBox(height: 2),
                                Text(
                                  'You can manage your mobile notifications in the mobile settings page.',
                                  style: TextStyle(
                                    fontSize: 11,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 30),
                      // Button
                      Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 12,
                          horizontal: 13,
                        ),
                        decoration: BoxDecoration(
                          color: Color(0xFF1F3C5F),
                          borderRadius: BorderRadius.circular(5),
                          border: Border.all(color: Colors.black, width: 0.31),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.black.withAlpha(71),
                              offset: Offset(0, 1.22),
                              blurRadius: 1.22,
                            ),
                          ],
                        ),
                        child: const Text(
                          'Update notifications',
                          style: TextStyle(
                            fontSize: 13,
                            color: Colors.white,
                            fontFamily: 'Roboto',
                          ),
                        ),
                      ),
                      SizedBox(height: 30),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class NotificationCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final bool enabled;

  const NotificationCard({
    super.key,
    required this.title,
    required this.subtitle,
    this.enabled = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 6),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        border: Border.all(color: const Color(0xFFE4E4E7)),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(fontSize: 11, color: Colors.grey),
                ),
              ],
            ),
          ),
          Transform.scale(
            scale: 0.5, // You can change to 0.6 or 0.8 as needed
            child: Switch(
              value: enabled,
              onChanged: (bool value) {
                // Handle toggle logic here
              },
            ),
          ),
        ],
      ),
    );
  }
}
