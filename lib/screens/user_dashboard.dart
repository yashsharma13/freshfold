import 'package:flutter/material.dart';
import 'package:my_app/components/custom_bottom_navbar.dart';
import 'package:my_app/components/custom_navbar.dart';

class UserDashboard extends StatelessWidget {
  const UserDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomNavbar(),
      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 0),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Top Section: Overview, Notifications, Date, Download
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Left: Tabs
                Container(
                  padding: const EdgeInsets.only(
                    top: 5,
                    left: 5,
                    bottom: 8,
                    right: 7,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFF5F7EB),
                    borderRadius: BorderRadius.circular(2.7),
                    // border: Border.all(
                    //   color: const Color(0xFF1F3C5F),
                    //   width: 0.55,
                    // ),
                  ),

                  child: Row(
                    children: [
                      Text(
                        'Overview',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 9,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'Notifications',
                        style: TextStyle(color: Colors.grey, fontSize: 9),
                      ),
                    ],
                  ),
                ),
                // Right: Date & Download
                Row(
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 2,
                        vertical: 5,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.grey.shade300),
                        borderRadius: BorderRadius.circular(6),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.calendar_today, size: 9),
                          const SizedBox(width: 6),
                          Text(
                            'Jan 20, 2023 - Feb 09, 2023',
                            style: TextStyle(fontSize: 9),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),

                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 5,
                        horizontal: 2,
                      ),
                      decoration: BoxDecoration(
                        color: Color(0xFF1F3C5F),
                        borderRadius: BorderRadius.circular(2),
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
                        children: const [
                          Text(
                            "Download",
                            style: TextStyle(
                              fontSize: 9,
                              color: Colors.white,
                              fontFamily: 'Roboto',
                            ),
                          ),
                          SizedBox(width: 6),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),

            const SizedBox(height: 20),

            // Wallet Balance Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: _buildCard(
                title: 'Wallet Balance',
                value: '₹350',
                description: 'Use it to get discounts on your next order.',
                icon: Icons.attach_money,
                showArrow: true,
              ),
            ),

            const SizedBox(height: 16),

            // Active Orders Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: _buildCard(
                title: 'Active Orders',
                value: '2',
                description: 'Processing and delivery status available.',
                icon: Icons.people,
                showArrow: false,
              ),
            ),

            const SizedBox(height: 16),

            // Earned from Referrals Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: _buildCard(
                title: 'Earned from Referrals',
                value: '₹150',
                description: 'Invite friends and earn more rewards.',
                icon: Icons.card_giftcard,
                showArrow: true,
              ),
            ),
            const SizedBox(height: 16),

            // Total Orders Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: _buildCard(
                title: 'Total Orders',
                value: '24',
                description: 'Track all your completed and ongoing orders.',
                icon: Icons.timeline,
                showArrow: false,
              ),
            ),
            const SizedBox(height: 30),

            // ---------------- CURRENT ORDERS SECTION ----------------
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: Text(
                "Current Orders",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
              child: Text(
                "Your Active Orders",
                style: TextStyle(fontSize: 12, color: Colors.black),
              ),
            ),

            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: _buildTopControls(),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: _buildOrderTable([
                _orderRow("12345", "March 19, 2025", "Processing", true),
                _orderRow("23456", "March 18, 2025", "Out for Delivery", false),
              ]),
            ),

            // ---------------- RECENT ORDERS SECTION ----------------
            const SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: Text(
                "Recent Orders",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0, vertical: 4),
              child: Text(
                "Order History",
                style: TextStyle(fontSize: 12, color: Colors.black),
              ),
            ),

            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: _buildTopControls(),
            ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: _buildOrderTable([
                _orderRow("12345", "March 19, 2025", "Processing", true),
                _orderRow("23456", "March 18, 2025", "Out for Delivery", false),
              ]),
            ),

            const SizedBox(height: 40),

            // Wallet Balance Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: _buildbottomCard(
                title: 'Schedule New Order',
                description: 'Select services, date & time slot.',
                icon: Icons.attach_money,
                btnname: 'Schedule Pickup',
              ),
            ),

            const SizedBox(height: 16),

            // Active Orders Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: _buildbottomCard(
                title: 'Track My Order',
                description: 'Real-time tracking of active orders.',
                icon: Icons.attach_money,
                btnname: 'Track Now',
              ),
            ),

            const SizedBox(height: 16),

            // Earned from Referrals Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: _buildbottomCard(
                title: ' View Subscription Plans',
                description: 'Check, renew, or upgrade your subscription.',
                icon: Icons.attach_money,
                btnname: 'Manage Plan',
              ),
            ),
            const SizedBox(height: 16),

            // Total Orders Card
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15),
              child: _buildbottomCard(
                title: 'Refer & Earn',
                description:
                    'Invite your friends and earn ₹50 for every referral!.',
                icon: Icons.attach_money,
                btnname: 'Share Invite',
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCard({
    required String title,
    required String value,
    required String description,
    required IconData icon,
    bool showArrow = false,
  }) {
    return Container(
      padding: const EdgeInsets.all(25),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Row(
        children: [
          // Left Side: Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 8),
                Text(
                  value,
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),
              ],
            ),
          ),
          // Right Side: Icon + Conditional Arrow
          Column(
            children: [
              Icon(icon, size: 20),
              const SizedBox(height: 12),
              if (showArrow)
                CircleAvatar(
                  radius: 14,
                  backgroundColor: const Color(0xFF1C2E4A),
                  child: const Icon(
                    Icons.arrow_forward,
                    color: Colors.white,
                    size: 14,
                  ),
                ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildbottomCard({
    required String title,
    required String description,
    required String btnname,
    required IconData icon,
  }) {
    return Container(
      padding: const EdgeInsets.all(35),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.10),
            blurRadius: 8,
            offset: const Offset(0, 4),
          ),
        ],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey.shade100),
      ),
      child: Row(
        children: [
          // Left Side: Text
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
                ),

                const SizedBox(height: 4),
                Text(
                  description,
                  style: TextStyle(fontSize: 12, color: Colors.grey[600]),
                ),

                const SizedBox(height: 6),
                Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 5,
                    horizontal: 5,
                  ),
                  decoration: BoxDecoration(
                    color: Color(0xFF1F3C5F),
                    borderRadius: BorderRadius.circular(2),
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
                        btnname,
                        style: const TextStyle(
                          fontSize: 9,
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
          // Right Side: Icon + Conditional Arrow
          Column(children: [Icon(icon, size: 20)]),
        ],
      ),
    );
  }

  Widget _buildTopControls() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(6),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: const [
              Icon(Icons.add, size: 14),
              SizedBox(width: 8),
              Icon(Icons.filter_list, size: 14),
              SizedBox(width: 8),
              Icon(Icons.swap_vert_sharp, size: 14),
              // Icon(Icons.arrow_upward_sharp, size: 14),
            ],
          ),
          Container(
            // padding: EdgeInsets.all(12),
            decoration: BoxDecoration(
              border: Border.all(color: Colors.grey.shade300),
              borderRadius: BorderRadius.circular(2),
            ),
            child: Row(
              children: [
                Icon(Icons.search, size: 14),
                const SizedBox(width: 4),
                SizedBox(
                  width: 100,
                  child: TextField(
                    style: TextStyle(fontSize: 10),
                    decoration: InputDecoration(
                      isDense: true,
                      contentPadding: EdgeInsets.symmetric(vertical: 5),
                      hintText: 'Search...',
                      hintStyle: TextStyle(fontSize: 10),
                      border: InputBorder.none,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildOrderTable(List<Widget> rows) {
    return Container(
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade300),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          // Header Row
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
            decoration: BoxDecoration(
              color: Colors.grey.shade100,
              borderRadius: BorderRadius.vertical(top: Radius.circular(8)),
            ),
            child: Row(
              children: const [
                Icon(Icons.check_box_outline_blank, size: 14),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    "Order ID",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
                Expanded(
                  child: Text(
                    "Pickup Date",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
                Expanded(
                  child: Text(
                    "Status",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
                Expanded(
                  child: Text(
                    "Action",
                    style: TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
                  ),
                ),
              ],
            ),
          ),
          ...rows,
        ],
      ),
    );
  }

  Widget _orderRow(String id, String date, String status, bool isProcessing) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: Colors.grey.shade300)),
      ),
      child: Row(
        children: [
          Icon(Icons.check_box_outline_blank, size: 14),
          const SizedBox(width: 8),

          // Order ID
          Expanded(child: Text(id, style: TextStyle(fontSize: 12))),

          // Pickup Date
          Expanded(child: Text(date, style: TextStyle(fontSize: 12))),

          // Status with colored dot
          Expanded(
            child: Row(
              children: [
                Container(
                  width: 6,
                  height: 6,
                  margin: const EdgeInsets.only(right: 6),
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isProcessing ? Colors.green : Colors.blue,
                  ),
                ),
                Flexible(
                  child: Text(
                    status,
                    style: TextStyle(
                      fontSize: 12,
                      color: isProcessing ? Colors.green : Colors.blue,
                      // decoration: TextDecoration.underline,
                    ),
                  ),
                ),
              ],
            ),
          ),

          // Action
          Expanded(child: Text("Track Order", style: TextStyle(fontSize: 12))),

          // More icon
          Icon(Icons.more_horiz, size: 14),
        ],
      ),
    );
  }
}
