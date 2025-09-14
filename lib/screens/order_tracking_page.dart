import 'package:flutter/material.dart';
import 'package:my_app/components/custom_bottom_navbar.dart';
import 'package:my_app/components/custom_navbar.dart';
import 'package:my_app/screens/pricing_page.dart';
import 'package:my_app/screens/user_dashboard.dart';

final List<Map<String, String>> serviceData = [
  {
    "image": "assets/img17.jpg",
    "category": "DRY CLEAN",
    "price": "₹120/item",
    "description": "Specialized cleaning for delicate fabrics.",
  },
];

class OrderTrackingPage extends StatelessWidget {
  const OrderTrackingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomNavbar(),
      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 2),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Back button
            Container(
              padding: const EdgeInsets.only(top: 20, left: 10, bottom: 10),
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const PricingPage(),
                    ),
                  );
                },
                child: Row(
                  children: [
                    const Icon(Icons.arrow_back, size: 20),
                    const SizedBox(width: 4),
                    const Text(
                      'Back',
                      style: TextStyle(
                        fontFamily: 'Inter',
                        fontSize: 10,
                        fontWeight: FontWeight.w400,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // Orders path
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
              child: Text(
                'Orders > ID 3352655445',
                style: TextStyle(fontSize: 12, color: Colors.grey[600]),
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Text(
                      'Order ID: 3354654654526',
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),

                  // 📄 Invoice Button with Icon on Left
                  InkWell(
                    onTap: () {},
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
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
                          Icon(
                            Icons.receipt_long,
                            size: 14,
                            color: Colors.black,
                          ),
                          SizedBox(width: 4),
                          Text(
                            "Invoice",
                            style: TextStyle(fontSize: 12, color: Colors.black),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(width: 8),

                  // 📦 Track Order Button with Icon on Right
                  InkWell(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => UserDashboard(),
                        ),
                      );
                    },
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 6.57,
                        horizontal: 13.13,
                      ),
                      decoration: BoxDecoration(
                        color: const Color(0xFF1F3C5F),
                        borderRadius: BorderRadius.circular(2.7),
                        border: Border.all(
                          color: const Color(0xFF1F3C5F),
                          width: 0.55,
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: const [
                          Text(
                            "Track Order",
                            style: TextStyle(fontSize: 12, color: Colors.white),
                          ),
                          SizedBox(width: 4),
                          Icon(
                            Icons.local_shipping,
                            size: 14,
                            color: Colors.white,
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),

            // ✅ Grey Horizontal Divider
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ), // left & right space
              child: const Divider(
                thickness: 1,
                color: Colors.grey,
                height: 0, // no extra space above/below
              ),
            ),

            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      RichText(
                        text: const TextSpan(
                          style: TextStyle(fontSize: 8, color: Colors.black),
                          children: [
                            TextSpan(text: 'Service: '),
                            TextSpan(
                              text: 'Wash & Fold',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        '|',
                        style: TextStyle(color: Colors.grey, fontSize: 10),
                      ),
                      const SizedBox(width: 6),
                    ],
                  ),
                  Row(
                    children: [
                      RichText(
                        text: const TextSpan(
                          style: TextStyle(fontSize: 8, color: Colors.black),
                          children: [
                            TextSpan(text: 'Pickup: '),
                            TextSpan(
                              text: 'May 11, 2025',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 6),
                      const Text(
                        '|',
                        style: TextStyle(color: Colors.grey, fontSize: 10),
                      ),
                      const SizedBox(width: 6),
                    ],
                  ),
                  Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(
                        Icons.local_shipping,
                        size: 12,
                        color: Colors.green,
                      ),
                      const SizedBox(width: 4),
                      Text.rich(
                        TextSpan(
                          style: const TextStyle(fontSize: 8),
                          children: const [
                            TextSpan(
                              text: 'Estimated delivery: ',
                              style: TextStyle(color: Colors.green),
                            ),
                            TextSpan(
                              text: 'May 16, 2025',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: Colors.green,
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

            const SizedBox(height: 20),

            // ✅ 1. Status Labels (Green if active)
            SizedBox(height: 25),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ), // 👈 ye line space degi
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  _StatusLabel('PickupConfirmed', true),
                  _StatusLabel('Processing', true),
                  _StatusLabel('Out For Delivery', false),
                  _StatusLabel('Delivered', false),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // ✅ 2. Timeline with dots & lines
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
              ), // 👈 ye line space degi
              child: Row(
                children: [
                  _buildTimelineDot(true),
                  _buildTimelineLine(true),
                  _buildTimelineDot(true),
                  _buildTimelineLine(false),
                  _buildTimelineDot(false),
                  _buildTimelineLine(false),
                  _buildTimelineDot(false),
                ],
              ),
            ),
            const SizedBox(height: 10),

            // ✅ 3. Dates
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
              ), // 👈 ye line space degi
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: const [
                  Text('Wed, 11th May', style: TextStyle(fontSize: 8)),
                  Text('Thu, 12th May', style: TextStyle(fontSize: 8)),
                  Text('Sat, 14th May', style: TextStyle(fontSize: 8)),
                  Text(
                    'Expected\nMon 16',
                    style: TextStyle(fontSize: 8),
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
            SizedBox(height: 40),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 40,
              ), // 👈 ye line space degi
              child: Column(
                children: [
                  ...List.generate(serviceData.length, (index) {
                    final item = serviceData[index];
                    return Column(
                      children: [
                        Row(
                          children: [
                            // 🔹 Card Left
                            Container(
                              width: 167,
                              height: 57.5,
                              decoration: BoxDecoration(
                                color: Colors.white,
                                border: Border.all(
                                  width: 0.38,
                                  color: Colors.white,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: Colors.black.withOpacity(0.25),
                                    offset: const Offset(0, 1.5),
                                    blurRadius: 1.5,
                                  ),
                                ],
                                borderRadius: BorderRadius.circular(4),
                              ),
                              child: Row(
                                children: [
                                  Container(
                                    width: 49.6,
                                    height: 57.1,
                                    decoration: BoxDecoration(
                                      borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(4),
                                        bottomLeft: Radius.circular(4),
                                      ),
                                      image: DecorationImage(
                                        image: AssetImage(item['image']!),
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 3.76),
                                  Expanded(
                                    child: Padding(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 4,
                                      ),
                                      child: Column(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Container(
                                                padding:
                                                    const EdgeInsets.symmetric(
                                                      horizontal: 2.26,
                                                      vertical: 1.5,
                                                    ),
                                                decoration: BoxDecoration(
                                                  color: const Color(
                                                    0xFFEBEBFF,
                                                  ),
                                                  borderRadius:
                                                      BorderRadius.circular(4),
                                                ),
                                                child: Text(
                                                  item['category']!,
                                                  style: const TextStyle(
                                                    fontSize: 6.77,
                                                    fontWeight: FontWeight.w500,
                                                  ),
                                                ),
                                              ),
                                              Text(
                                                item['price']!,
                                                style: const TextStyle(
                                                  fontSize: 6.77,
                                                  fontWeight: FontWeight.w500,
                                                  color: Color(0xFF1F3C5F),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 3),
                                          Text(
                                            item['description']!,
                                            style: const TextStyle(
                                              fontSize: 6.02,
                                              fontWeight: FontWeight.w500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            const Spacer(),

                            // 🔢 Counter
                            // ✅ New Right Side Column
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: const [
                                Text(
                                  "₹120.00",
                                  style: TextStyle(
                                    fontSize: 10,
                                    fontWeight: FontWeight.bold,
                                    color: Colors.black,
                                  ),
                                ),
                                SizedBox(height: 4),
                                Text(
                                  "Qty: 1",
                                  style: TextStyle(
                                    fontSize: 8,
                                    color: Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ],
                    );
                  }),
                ],
              ),
            ),

            // Divider

            // ✅ Grey Horizontal Divider
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ), // left & right space
              child: const Divider(
                thickness: 0.5,
                color: Colors.grey,
                height: 50,
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ), // left & right space
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Delivery',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  // SizedBox(height: 10),
                  Text('Address:', style: TextStyle(fontSize: 14)),
                  SizedBox(height: 5),
                  Text(
                    'A/C2 Mission Bridge\nSG-12V May 2018',
                    style: TextStyle(fontSize: 14),
                  ),
                  SizedBox(height: 8),
                  Text('TO 424-749-3919', style: TextStyle(fontSize: 14)),
                ],
              ),
            ),
            // ✅ Grey Horizontal Divider
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ), // left & right space
              child: const Divider(
                thickness: 0.5,
                color: Colors.grey,
                height: 50,
              ),
            ),

            //             // Order Summary
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ), // left & right space
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Order Summary',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
                  ),
                  const SizedBox(height: 15),

                  // Subtotal
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('Subtotal'),
                      Text(
                        '₹120',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Discount
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('Discount (-5%)'),
                      Text(
                        '-₹10',
                        style: TextStyle(
                          fontFamily: 'Roboto',
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFFFF3333),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),

                  // Delivery Fee
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text('Delivery Fee'),
                      Text(
                        '₹120',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                  const SizedBox(height: 15),

                  // Divider
                  const Divider(color: Colors.grey),
                  const SizedBox(height: 10),

                  // Total
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: const [
                      Text(
                        'Total',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      Text(
                        '₹130',
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                    ],
                  ),
                ],
              ),
            ),

            const SizedBox(height: 30),

            // Download button
            // Confirm Pickup Button
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(vertical: 5, horizontal: 6),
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
                      "Download Bill",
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
            ),
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}

Widget _buildTimelineDot(bool isActive) {
  return Container(
    width: 12,
    height: 12,
    decoration: BoxDecoration(
      color: isActive ? Colors.green : Colors.grey[300],
      shape: BoxShape.circle,
      border: Border.all(
        color: isActive ? Colors.green : Colors.grey,
        width: 1,
      ),
    ),
  );
}

Widget _buildTimelineLine(bool isActive) {
  return Expanded(
    child: Container(
      height: 1.5,
      color: isActive ? Colors.green : Colors.grey[300],
    ),
  );
}

class _StatusLabel extends StatelessWidget {
  final String text;
  final bool isActive;

  const _StatusLabel(this.text, this.isActive);

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: TextStyle(
        fontSize: 8,
        fontWeight: FontWeight.w500,
        color: isActive ? Colors.green : Colors.black,
      ),
      textAlign: TextAlign.center,
    );
  }
}
