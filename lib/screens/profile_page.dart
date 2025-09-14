import 'package:flutter/material.dart';
import 'package:my_app/components/custom_bottom_navbar.dart';
// import 'package:my_app/components/custom_navbar.dart';
import 'package:my_app/components/profile_navbar.dart';
import 'package:my_app/screens/account_page.dart';
import 'package:my_app/screens/contact_us.dart';
import 'package:my_app/screens/notification_page.dart';

String? selectedOption;

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: ProfileNavbar(username: 'Sharanya'),
      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 3),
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
            //         Text(
            //           'Profile',
            //           style: TextStyle(fontWeight: FontWeight.bold),
            //         ),
            //         SizedBox(height: 10),
            //         Text('Account'),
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
                    const Text(
                      'Profile',
                      style: TextStyle(fontWeight: FontWeight.bold),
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
                        "Profile",
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const Text(
                        "This is how others will see you on the site.",
                        style: TextStyle(color: Colors.grey, fontSize: 10),
                      ),
                      const SizedBox(height: 15),

                      const Text(
                        "Profile picture",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 10),
                      Stack(
                        clipBehavior: Clip.none,
                        children: [
                          const CircleAvatar(
                            radius: 30,
                            backgroundImage: AssetImage('assets/img.jpg'),
                          ),
                          Positioned(
                            bottom: -2,
                            left: 2,
                            child: Container(
                              width: 45,
                              height: 20,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(1.57),
                                border: Border.all(
                                  color: Colors.grey,
                                  width: 0.26,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.1),
                                    blurRadius: 1,
                                    offset: Offset(0, 1),
                                  ),
                                ],
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: const [
                                  Text(
                                    'Edit',
                                    style: TextStyle(
                                      fontSize: 8,
                                      color: Colors.black,
                                    ),
                                  ),
                                  SizedBox(width: 2),

                                  Icon(
                                    Icons.edit,
                                    size: 10,
                                    color: Colors.black,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        "Username",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      LayoutBuilder(
                        builder: (context, constraints) {
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(
                                width:
                                    constraints.maxWidth, // Makes width dynamic
                                child: TextField(
                                  controller: TextEditingController(
                                    text: 'sharanya',
                                  ),
                                  style: const TextStyle(fontSize: 12),
                                  decoration: InputDecoration(
                                    isDense: true,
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
                                        // color: Color(0xFFE4E4E7),
                                        color: Colors.black,
                                        width: 0.44,
                                      ),
                                      borderRadius: BorderRadius.circular(2.43),
                                    ),
                                    focusedBorder: OutlineInputBorder(
                                      borderSide: BorderSide(
                                        // color: Color(0xFFE4E4E7),
                                        color: Colors.black,
                                        width: 0.44,
                                      ),
                                      borderRadius: BorderRadius.circular(2.43),
                                    ),
                                  ),
                                ),
                              ),
                              const SizedBox(height: 4),
                              const Text(
                                "This is your public display name. It can be your real name or a pseudonym. You can only change this once every 30 days.",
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
                        "Email",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      DropdownButtonFormField<String>(
                        items: ['Select a verified email to display']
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
                              color: Colors.black,
                              width: 0.44,
                            ),
                            borderRadius: BorderRadius.circular(2.43),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(
                              // color: Color(0xFFE4E4E7),
                              color: Colors.black,
                              width: 0.44,
                            ),
                            borderRadius: BorderRadius.circular(2.43),
                          ),
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Text(
                        "You can manage verified email addresses in your email settings.",
                        style: TextStyle(fontSize: 10, color: Colors.grey),
                      ),

                      const SizedBox(height: 20),
                      const Text(
                        "Saved Addresses",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 5),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 5,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(color: Colors.black, width: 0.44),
                          borderRadius: BorderRadius.circular(5),
                        ),
                        child: TextFormField(
                          initialValue:
                              "23, Main Street, City", // 👈 Default value
                          style: const TextStyle(fontSize: 12),
                          maxLines: 2, // 👈 Allows multi-line input
                          decoration: const InputDecoration(
                            isDense: true,
                            border: InputBorder.none,
                            contentPadding: EdgeInsets.symmetric(
                              vertical: 8,
                            ), // 👈 Slight height increase
                          ),
                        ),
                      ),

                      const SizedBox(height: 10),
                      Wrap(
                        spacing: 10,
                        children: [
                          // Chip(label: Text("Home")),
                          InkWell(
                            onTap: () {},
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  color: const Color(0xFF7ED321),
                                  width: 0.55,
                                ),
                                borderRadius: BorderRadius.circular(4),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x40000000),
                                    offset: Offset(0, 2.19),
                                    blurRadius: 2.19,
                                  ),
                                ],
                                color: Colors.white,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  Text(
                                    "Home",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.black,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // SizedBox(width: 2),
                          InkWell(
                            onTap: () {},
                            child: Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: 6,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                border: Border.all(
                                  // color: const Color(0xFF7ED321),
                                  color: Colors.grey,
                                  width: 0.55,
                                ),
                                borderRadius: BorderRadius.circular(4),
                                boxShadow: const [
                                  BoxShadow(
                                    color: Color(0x40000000),
                                    offset: Offset(0, 2.19),
                                    blurRadius: 2.19,
                                  ),
                                ],
                                color: Colors.white,
                              ),
                              child: Row(
                                mainAxisSize: MainAxisSize.min,
                                children: const [
                                  Text(
                                    "Work",
                                    style: TextStyle(
                                      fontSize: 12,
                                      color: Colors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Chip(label: Text("Work")),
                        ],
                      ),
                      SizedBox(height: 20),
                      const Text(
                        "View Your Order History",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),

                      // const Text("Order History"),
                      SizedBox(height: 5),
                      InkWell(
                        onTap: () {},
                        child: Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            border: Border.all(
                              // color: const Color(0xFF7ED321),
                              color: Colors.grey,
                              width: 0.55,
                            ),
                            borderRadius: BorderRadius.circular(4),
                            boxShadow: const [
                              BoxShadow(
                                color: Color(0x40000000),
                                offset: Offset(0, 2.19),
                                blurRadius: 2.19,
                              ),
                            ],
                            color: Colors.white,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: const [
                              Text(
                                "Order History",
                                style: TextStyle(
                                  fontSize: 12,
                                  color: Colors.black,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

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
                              color: Colors.black.withOpacity(0.25),
                              offset: Offset(0, 1.22),
                              blurRadius: 1.22,
                            ),
                          ],
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Update Profile',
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
