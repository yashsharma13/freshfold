import 'package:flutter/material.dart';
import 'package:my_app/components/custom_bottom_navbar.dart';
import 'package:my_app/components/profile_navbar.dart';
import 'package:my_app/screens/contact_us.dart';
import 'package:my_app/screens/notification_page.dart';
import 'package:my_app/screens/profile_page.dart';

String? selectedOption;

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ProfileNavbar(username: 'Sharanya'),
      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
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
                  const SizedBox(width: 50), // gap between Back and Search box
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

            // Left Side Tabs (can be another widget if needed)
            // Row(
            //   crossAxisAlignment: CrossAxisAlignment.start,
            //   children: [
            //     // Left Navigation
            //     Column(
            //       crossAxisAlignment: CrossAxisAlignment.start,
            //       children: const [
            //         Text('Profile'),
            //         SizedBox(height: 10),
            //         Text(
            //           'Account',
            //           style: TextStyle(fontWeight: FontWeight.bold),
            //         ),
            //         SizedBox(height: 10),
            //         Text('Notifications'),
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

                    // const Text('Notifications'),
                    const Text(
                      'Account',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 10),

                    // ACCOUNT with tap to navigate
                    GestureDetector(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const NotificationPage(),
                          ),
                        );
                      },
                      child: const Text(
                        'Notifications',
                        style: TextStyle(
                          color:
                              Colors.blue, // Optional: make it look like a link
                          decoration:
                              TextDecoration.underline, // Optional: underline
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(width: 30),

                // Right Side Content
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        "Account",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        "Update your account settings. Set your preferred language and timezone.",
                        style: TextStyle(color: Colors.grey, fontSize: 10),
                      ),
                      const SizedBox(height: 15),

                      // Horizontal line below the description
                      Container(
                        width: 282.748046875,
                        height: 0.5805914998054504,
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Color(0xFFE4E4E7), // same as #E4E4E7
                            width: 0.58,
                          ),
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        "Name",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width:
                                    constraints.maxWidth, // Makes width dynamic
                                child: TextField(
                                  style: const TextStyle(fontSize: 12),
                                  decoration: InputDecoration(
                                    isDense: true,
                                    contentPadding: const EdgeInsets.fromLTRB(
                                      5.24,
                                      8,
                                      5.24,
                                      1.75,
                                    ),
                                    filled: true,
                                    fillColor: const Color(0xFFFFFFFF),
                                    hintText:
                                        'Your name', // 👈 This is the hint text
                                    hintStyle: const TextStyle(fontSize: 12),
                                    enabledBorder: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                        color: Color(0xFFE4E4E7),
                                        width: 0.44,
                                      ),
                                      borderRadius: BorderRadius.circular(2.43),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: const BorderSide(
                                        color: Color(0xFFE4E4E7),
                                        width: 0.44,
                                      ),
                                      borderRadius: BorderRadius.circular(2.43),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                "This is the name that will be displayed on your profile and in emails.",
                                style: TextStyle(
                                  fontSize: 10,
                                  color: Colors.grey,
                                ),
                              ),
                            ],
                          );
                        },
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        "Date of birth",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      SizedBox(
                        width: 140,
                        height: 32,
                        child: TextField(
                          // controller: _controller,
                          readOnly: true,
                          // onTap: () => _selectDate(context),
                          style: const TextStyle(fontSize: 12),
                          decoration: InputDecoration(
                            isDense: true,
                            contentPadding: const EdgeInsets.fromLTRB(
                              9.29,
                              4.64,
                              9.29,
                              4.64,
                            ),
                            filled: true,
                            fillColor: const Color(0xFFFFFFFF),
                            hintText: "Pick a date",
                            hintStyle: const TextStyle(
                              fontSize: 10,
                              color: Color(0xFF71717A), // Muted gray
                            ),
                            suffixIcon: Padding(
                              padding: const EdgeInsets.all(4.0),
                              child: Icon(
                                Icons.calendar_today,
                                size: 14,
                                color: Colors.grey,
                              ),
                            ),
                            enabledBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Color(0xFFE4E4E7),
                                width: 0.58,
                              ),
                              borderRadius: BorderRadius.circular(3.23),
                            ),
                            focusedBorder: OutlineInputBorder(
                              borderSide: const BorderSide(
                                color: Color(0xFFE4E4E7),
                                width: 0.58,
                              ),
                              borderRadius: BorderRadius.circular(3.23),
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        "Your date of birth is used to calculate your age.",
                        style: TextStyle(fontSize: 10, color: Colors.grey),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        "Language",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      DropdownButtonFormField<String>(
                        items: ['Select Language']
                            .map(
                              (e) => DropdownMenuItem(
                                value: e,
                                child: Text(e, style: TextStyle(fontSize: 12)),
                              ),
                            )
                            .toList(),
                        onChanged: (value) {},
                        style: const TextStyle(fontSize: 12),
                        decoration: InputDecoration(
                          isDense: true, // 👈 To reduce height
                          contentPadding: const EdgeInsets.fromLTRB(
                            5.24,
                            1.75,
                            5.24,
                            1.75,
                          ),
                          filled: true,
                          fillColor: Color(0xFFFFFFFF),
                          enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              // color: Color(0xFFE4E4E7), // 👈 Same as CSS color
                              color: Color(0xFFE4E4E7),
                              width: 0.44,
                            ),
                            borderRadius: BorderRadius.circular(2.43),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              // color: Color(0xFFE4E4E7),
                              color: Color(0xFFE4E4E7),
                              width: 0.44,
                            ),
                            borderRadius: BorderRadius.circular(2.43),
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        "This is the language that will be used in the dashboard.",
                        style: TextStyle(fontSize: 10, color: Colors.grey),
                      ),

                      const SizedBox(height: 20),

                      const SizedBox(height: 30),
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
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Update account',
                              style: const TextStyle(
                                fontSize: 13,
                                color: Colors.white,
                                fontFamily: 'Roboto',
                              ),
                            ),
                            // const SizedBox(width: 6),
                          ],
                        ),
                      ),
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
