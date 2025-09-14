// import 'package:flutter/material.dart';

// class CustomBottomNavBar extends StatelessWidget {
//   const CustomBottomNavBar({super.key});

//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       margin: const EdgeInsets.all(16), // optional, for spacing
//       padding: const EdgeInsets.symmetric(horizontal: 13.76, vertical: 9.53),
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(13.76),
//         border: Border.all(
//           color: const Color(0x571F3C5F), // #1F3C5F57
//           width: 1,
//         ),
//         boxShadow: const [
//           BoxShadow(
//             color: Color(0x421F3C5F), // #1F3C5F42
//             blurRadius: 5.29,
//             offset: Offset(11.64, 4.23),
//           ),
//         ],
//       ),
//       child: Row(
//         mainAxisAlignment: MainAxisAlignment.spaceBetween,
//         children: [
//           // HOME (Active)
//           Container(
//             width: 50.01,
//             height: 47.07,
//             decoration: BoxDecoration(
//               color: const Color(0xFF1F3C5F),
//               borderRadius: BorderRadius.circular(13.76),
//               boxShadow: const [
//                 BoxShadow(
//                   color: Color(0x66000000), // #00000040
//                   blurRadius: 4.23,
//                   offset: Offset(0, 4.23),
//                 ),
//               ],
//             ),
//             child: const Icon(Icons.home, color: Colors.white, size: 24),
//           ),

//           // CALENDAR
//           const Icon(Icons.calendar_month, size: 26, color: Colors.black),

//           // PACKAGE
//           const Icon(Icons.shopping_bag, size: 26, color: Colors.black),

//           // PROFILE
//           const Icon(Icons.person_outline, size: 26, color: Colors.black),
//         ],
//       ),
//     );
//   }
// }

import 'package:flutter/material.dart';
import 'package:my_app/screens/home_page.dart';
import 'package:my_app/screens/notification_page.dart';
import 'package:my_app/screens/order_tracking_page.dart';
import 'package:my_app/screens/profile_page.dart';

class CustomBottomNavBar extends StatelessWidget {
  final int currentIndex; // Track which icon is active

  const CustomBottomNavBar({super.key, required this.currentIndex});

  void _onItemTapped(BuildContext context, int index) {
    if (index == currentIndex) return; // Already on the selected page

    switch (index) {
      case 0:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const HomePage()),
        );
        break;
      case 1:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const NotificationPage()),
        );
        break;
      case 2:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const OrderTrackingPage()),
        );
        break;
      case 3:
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (_) => const ProfilePage()),
        );
        break;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(16),
      padding: const EdgeInsets.symmetric(horizontal: 13.76, vertical: 9.53),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(13.76),
        border: Border.all(color: const Color(0x571F3C5F), width: 1),
        boxShadow: const [
          BoxShadow(
            color: Color(0x421F3C5F),
            blurRadius: 5.29,
            offset: Offset(11.64, 4.23),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: List.generate(4, (index) {
          IconData icon;
          switch (index) {
            case 0:
              icon = Icons.home;
              break;
            case 1:
              // icon = Icons.calendar_month;
              icon = Icons.notifications;

              break;
            case 2:
              icon = Icons.shopping_bag;
              break;
            case 3:
              icon = Icons.person_outline;
              break;
            default:
              icon = Icons.help;
          }

          final bool isSelected = index == currentIndex;

          return GestureDetector(
            onTap: () => _onItemTapped(context, index),
            child: isSelected
                ? Container(
                    width: 50.01,
                    height: 47.07,
                    decoration: BoxDecoration(
                      color: const Color(0xFF1F3C5F),
                      borderRadius: BorderRadius.circular(13.76),
                      boxShadow: const [
                        BoxShadow(
                          color: Color(0x66000000),
                          blurRadius: 4.23,
                          offset: Offset(0, 4.23),
                        ),
                      ],
                    ),
                    child: Icon(icon, color: Colors.white, size: 24),
                  )
                : Icon(icon, size: 26, color: Colors.black),
          );
        }),
      ),
    );
  }
}
