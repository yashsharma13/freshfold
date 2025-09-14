import 'package:flutter/material.dart';
import 'package:my_app/components/custom_bottom_navbar.dart';
import 'package:my_app/components/custom_navbar.dart';

class SchedulePage extends StatelessWidget {
  SchedulePage({super.key});

  final List<Map<String, String>> serviceData = [
    {
      "image": "assets/img17.jpg",
      "category": "DRY CLEAN",
      "price": "₹120/item",
      "description": "Specialized cleaning for delicate fabrics.",
    },
    {
      "image": "assets/img18.jpg",
      "category": "WASH & FOLD",
      "price": "₹50/kg",
      "description": "Clothes are washed, dried, and neatly folded.",
    },
    {
      "image": "assets/img19.jpg",
      "category": "WASH & FOLD",
      "price": "₹50/kg",
      "description": "Clothes are washed, dried, and neatly folded.",
    },
    {
      "image": "assets/img20.jpg",
      "category": "WASH & FOLD",
      "price": "₹50/kg",
      "description": "Clothes are washed, dried, and neatly folded.",
    },
    {
      "image": "assets/img21.jpg",
      "category": "IRONING",
      "price": "₹15/item",
      "description": "Specialized cleaning for delicate fabrics.",
    },
  ];

  final List<Map<String, String>> orderData = [
    {
      "image": "assets/img17.jpg",
      "category": "DRY CLEAN",
      "price": "₹120/item",
      "description": "Specialized cleaning for delicate fabrics.",
    },
  ];
  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;

    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenHeight < 700;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomNavbar(),
      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 0),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Column(
              children: [
                // 🟦 Section 1: Original layout (text-left, image-right)
                Container(
                  width: screenWidth,
                  height: isSmallScreen ? 250 : 257,
                  color: const Color(0xFFF7F7F7),
                  child: Stack(
                    children: [
                      // Blue Ellipse (left)
                      Positioned(
                        top: isSmallScreen ? 190 : 193,
                        left: -61,
                        child: Transform.rotate(
                          angle: -30 * 3.1415926535 / 180,
                          child: Container(
                            width: 81.46,
                            height: 97.15,
                            decoration: BoxDecoration(
                              color: const Color(0xFF1F3C5F),
                              borderRadius: BorderRadius.all(
                                Radius.elliptical(81.46 / 2, 97.15 / 2),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // Left content
                      Positioned(
                        top: isSmallScreen ? 30 : 46,
                        left: 20,
                        child: SizedBox(
                          width: screenWidth * 0.45,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'Convenient Laundry at Your Doorstep!',
                                style: TextStyle(
                                  fontFamily: 'Roboto',
                                  fontWeight: FontWeight.w700,
                                  fontSize: isSmallScreen ? 22 : 28,
                                  color: const Color(0xFF1F3C5F),
                                  height: 1.2,
                                ),
                              ),
                              const SizedBox(height: 8),
                              const Text(
                                'Schedule your laundry pickup and delivery in just a few clicks!.',
                                style: TextStyle(
                                  fontFamily: 'Roboto',
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                  height: 1.5,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),

                      // Right image & text
                      Positioned(
                        top: 2,
                        right: 2,
                        child: Container(
                          width: screenWidth * 0.45,
                          constraints: BoxConstraints(
                            maxHeight: isSmallScreen ? 220 : 300,
                          ),
                          child: SingleChildScrollView(
                            child: Column(
                              children: [
                                Container(
                                  width: isSmallScreen ? 180 : 220,
                                  height: isSmallScreen ? 150 : 257,
                                  decoration: const BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage('assets/img27.jpg'),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  width: double.infinity, // ✅ Make sure it's full-width
                  color: Colors.white, // Optional background
                  child: Stack(
                    children: [
                      // ✅ Green ellipse in fixed top-right
                      Positioned(
                        top: 2,
                        right: -50, // ✅ Half visible from the right side
                        child: Transform.rotate(
                          angle: 30 * 3.1415926535 / 180,
                          child: Container(
                            width: 78.91,
                            height: 75.53,
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: const Color(0xFFA9E26A),
                                width: 12.5,
                              ),
                              borderRadius: const BorderRadius.all(
                                Radius.elliptical(78.91 / 2, 75.53 / 2),
                              ),
                            ),
                          ),
                        ),
                      ),

                      // ✅ Content (heading + search fields)
                      Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 35),
                        child: Column(
                          children: [
                            const SizedBox(height: 20),
                            Text(
                              'Pickup Information',
                              textAlign: TextAlign.center,
                              style: TextStyle(
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w700,
                                fontSize: isSmallScreen ? 20 : 24,
                                color: const Color(0xFF1F3C5F),
                              ),
                            ),
                            const SizedBox(height: 15),
                            Wrap(
                              spacing: 20,
                              runSpacing: 12,
                              children: [
                                _buildField(
                                  'Address',
                                  'House Number / Flat / Block No.',
                                ),
                                _buildField('Landmark', 'e.g. Near ABC School'),
                                _buildField('Full Name', 'your name'),
                                _buildField('Address Title', 'e.g. Home'),
                                _buildDropdownField(
                                  'Pickup Date',
                                  'Pick a date',
                                ),
                                _buildDropdownField(
                                  'Pickup Time Slot',
                                  'Pick a time slot',
                                ),
                              ],
                            ),
                            const SizedBox(height: 40),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),

                // // 🧱 Your Main Content
                Container(
                  color: const Color(0xFFF7F7F7), // Light grey background
                  height: 440,
                  child: Stack(
                    // 👈 Yahan Stack lag gaya
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 🔷 Heading
                          LayoutBuilder(
                            builder: (context, constraints) {
                              double width = constraints.maxWidth;
                              return Padding(
                                padding: const EdgeInsets.only(
                                  top: 18.89,
                                  left: 8,
                                  right: 8,
                                  bottom: 16,
                                ),
                                child: Center(
                                  child: SizedBox(
                                    width: width > 600 ? 600 : double.infinity,
                                    child: const Text(
                                      "Select Your Service",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontFamily: 'Roboto',
                                        fontWeight: FontWeight.w700,
                                        fontSize: 26,
                                        height: 1.2,
                                        color: Color(0xFF1F3C5F),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),

                          // 🔲 White container (already working)
                          Center(
                            child: Container(
                              width: 280,
                              height: 345,
                              padding: const EdgeInsets.fromLTRB(
                                7.33,
                                7.64,
                                7.33,
                                6.11,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(6.11),
                                border: Border.all(
                                  width: 0.31,
                                  color: Colors.white,
                                ),
                              ),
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
                                                    color: Colors.black
                                                        .withOpacity(0.25),
                                                    offset: const Offset(
                                                      0,
                                                      1.5,
                                                    ),
                                                    blurRadius: 1.5,
                                                  ),
                                                ],
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 49.6,
                                                    height: 57.1,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          const BorderRadius.only(
                                                            topLeft:
                                                                Radius.circular(
                                                                  4,
                                                                ),
                                                            bottomLeft:
                                                                Radius.circular(
                                                                  4,
                                                                ),
                                                          ),
                                                      image: DecorationImage(
                                                        image: AssetImage(
                                                          item['image']!,
                                                        ),
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 3.76),
                                                  Expanded(
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 4,
                                                          ),
                                                      child: Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Container(
                                                                padding:
                                                                    const EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          2.26,
                                                                      vertical:
                                                                          1.5,
                                                                    ),
                                                                decoration: BoxDecoration(
                                                                  color: const Color(
                                                                    0xFFEBEBFF,
                                                                  ),
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                        4,
                                                                      ),
                                                                ),
                                                                child: Text(
                                                                  item['category']!,
                                                                  style: const TextStyle(
                                                                    fontSize:
                                                                        6.77,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                  ),
                                                                ),
                                                              ),
                                                              Text(
                                                                item['price']!,
                                                                style: const TextStyle(
                                                                  fontSize:
                                                                      6.77,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  color: Color(
                                                                    0xFF1F3C5F,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          const SizedBox(
                                                            height: 3,
                                                          ),
                                                          Text(
                                                            item['description']!,
                                                            style:
                                                                const TextStyle(
                                                                  fontSize:
                                                                      6.02,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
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
                                            Column(
                                              // mainAxisAlignment:
                                              //     MainAxisAlignment.center,
                                              children: [
                                                // ❌ Delete Icon
                                                Icon(
                                                  Icons.delete,
                                                  size: 10,
                                                  color: Color(0xFF1F3C5F),
                                                ),
                                                const SizedBox(height: 4),

                                                // 🔢 Counter
                                                Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 8.47,
                                                        vertical: 5.08,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          26.27,
                                                        ),
                                                    border: Border.all(
                                                      color: const Color(
                                                        0xFF7ED321,
                                                      ),
                                                      width: 0.42,
                                                    ),
                                                  ),
                                                  child: Row(
                                                    children: const [
                                                      Icon(
                                                        Icons.remove,
                                                        size: 8,
                                                      ),
                                                      SizedBox(width: 4),
                                                      Text(
                                                        "1",
                                                        style: TextStyle(
                                                          fontSize: 5.93,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontFamily: 'Roboto',
                                                        ),
                                                      ),
                                                      SizedBox(width: 4),
                                                      Icon(Icons.add, size: 8),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        // Divider
                                        Container(
                                          margin: const EdgeInsets.symmetric(
                                            vertical: 4,
                                          ),
                                          width: 335.33,
                                          height: 0.5,
                                          color: const Color(0x1A000000),
                                        ),
                                      ],
                                    );
                                  }),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      // SizedBox(height: 40),
                      // 🔵 Blue Ellipse (finally working!)
                      Positioned(
                        top: 350, // adjust as needed
                        right: -62, // shows half ellipse
                        child: Transform.rotate(
                          angle: 120 * 3.1416 / 180,
                          child: Container(
                            width: 81.46,
                            height: 97.15,
                            decoration: const BoxDecoration(
                              color: Color(0xFF1F3C5F),
                              borderRadius: BorderRadius.all(
                                Radius.elliptical(81.46 / 2, 97.15 / 2),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    // 🟢 Positioned Green Ellipse
                    Positioned(
                      left: -250,
                      // top: 10,
                      child: Transform.rotate(
                        angle: 0.5236, // 30 degrees in radians
                        child: Container(
                          width: 500,
                          height: 75,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(
                              color: Color(0xFFA9E26A),
                              width: 12.5,
                            ),
                          ),
                        ),
                      ),
                    ),

                    // 📦 Main Content
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 24),
                      child: Column(
                        children: [
                          // 🟦 Title
                          Container(
                            padding: const EdgeInsets.all(8),
                            child: const Center(
                              child: Text(
                                "Delivery Details",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'Roboto',
                                  fontSize: 26,
                                  fontWeight: FontWeight.w700,
                                  height: 1.2,
                                  color: Color(0xFF1F3C5F),
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 15),
                          Wrap(
                            spacing: 20,
                            runSpacing: 12,
                            children: [
                              _buildDropdownField(
                                'Delivery Date',
                                'Pick a date',
                              ),
                              _buildDropdownField(
                                'Delivery Time Slot',
                                'Pick a time slot',
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Container(
                  color: const Color(0xFFF7F7F7), // Light grey background
                  height: 380,
                  child: Stack(
                    // 👈 Yahan Stack lag gaya
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 🔷 Heading
                          LayoutBuilder(
                            builder: (context, constraints) {
                              double width = constraints.maxWidth;
                              return Padding(
                                padding: const EdgeInsets.only(
                                  top: 18.89,
                                  left: 8,
                                  right: 8,
                                  bottom: 16,
                                ),
                                child: Center(
                                  child: SizedBox(
                                    width: width > 600 ? 600 : double.infinity,
                                    child: const Text(
                                      "Order Summary",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontFamily: 'Roboto',
                                        fontWeight: FontWeight.w700,
                                        fontSize: 26,
                                        height: 1.2,
                                        color: Color(0xFF1F3C5F),
                                      ),
                                    ),
                                  ),
                                ),
                              );
                            },
                          ),

                          // 🔲 White container (already working)
                          Center(
                            child: Container(
                              width: 280,
                              // height: 345,
                              padding: const EdgeInsets.fromLTRB(
                                7.33,
                                7.64,
                                7.33,
                                6.11,
                              ),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(6.11),
                                border: Border.all(
                                  width: 0.31,
                                  color: Colors.white,
                                ),
                              ),
                              child: Column(
                                children: [
                                  ...List.generate(orderData.length, (index) {
                                    final item = orderData[index];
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
                                                    color: Colors.black
                                                        .withOpacity(0.25),
                                                    offset: const Offset(
                                                      0,
                                                      1.5,
                                                    ),
                                                    blurRadius: 1.5,
                                                  ),
                                                ],
                                                borderRadius:
                                                    BorderRadius.circular(4),
                                              ),
                                              child: Row(
                                                children: [
                                                  Container(
                                                    width: 49.6,
                                                    height: 57.1,
                                                    decoration: BoxDecoration(
                                                      borderRadius:
                                                          const BorderRadius.only(
                                                            topLeft:
                                                                Radius.circular(
                                                                  4,
                                                                ),
                                                            bottomLeft:
                                                                Radius.circular(
                                                                  4,
                                                                ),
                                                          ),
                                                      image: DecorationImage(
                                                        image: AssetImage(
                                                          item['image']!,
                                                        ),
                                                        fit: BoxFit.cover,
                                                      ),
                                                    ),
                                                  ),
                                                  const SizedBox(width: 3.76),
                                                  Expanded(
                                                    child: Padding(
                                                      padding:
                                                          const EdgeInsets.symmetric(
                                                            horizontal: 4,
                                                          ),
                                                      child: Column(
                                                        mainAxisAlignment:
                                                            MainAxisAlignment
                                                                .center,
                                                        crossAxisAlignment:
                                                            CrossAxisAlignment
                                                                .start,
                                                        children: [
                                                          Row(
                                                            mainAxisAlignment:
                                                                MainAxisAlignment
                                                                    .spaceBetween,
                                                            children: [
                                                              Container(
                                                                padding:
                                                                    const EdgeInsets.symmetric(
                                                                      horizontal:
                                                                          2.26,
                                                                      vertical:
                                                                          1.5,
                                                                    ),
                                                                decoration: BoxDecoration(
                                                                  color: const Color(
                                                                    0xFFEBEBFF,
                                                                  ),
                                                                  borderRadius:
                                                                      BorderRadius.circular(
                                                                        4,
                                                                      ),
                                                                ),
                                                                child: Text(
                                                                  item['category']!,
                                                                  style: const TextStyle(
                                                                    fontSize:
                                                                        6.77,
                                                                    fontWeight:
                                                                        FontWeight
                                                                            .w500,
                                                                  ),
                                                                ),
                                                              ),
                                                              Text(
                                                                item['price']!,
                                                                style: const TextStyle(
                                                                  fontSize:
                                                                      6.77,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
                                                                  color: Color(
                                                                    0xFF1F3C5F,
                                                                  ),
                                                                ),
                                                              ),
                                                            ],
                                                          ),
                                                          const SizedBox(
                                                            height: 3,
                                                          ),
                                                          Text(
                                                            item['description']!,
                                                            style:
                                                                const TextStyle(
                                                                  fontSize:
                                                                      6.02,
                                                                  fontWeight:
                                                                      FontWeight
                                                                          .w500,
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
                                            Column(
                                              // mainAxisAlignment:
                                              //     MainAxisAlignment.center,
                                              children: [
                                                // ❌ Delete Icon
                                                Icon(
                                                  Icons.delete,
                                                  size: 10,
                                                  color: Color(0xFF1F3C5F),
                                                ),
                                                const SizedBox(height: 4),

                                                // 🔢 Counter
                                                Container(
                                                  padding:
                                                      const EdgeInsets.symmetric(
                                                        horizontal: 8.47,
                                                        vertical: 5.08,
                                                      ),
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          26.27,
                                                        ),
                                                    border: Border.all(
                                                      color: const Color(
                                                        0xFF7ED321,
                                                      ),
                                                      width: 0.42,
                                                    ),
                                                  ),
                                                  child: Row(
                                                    children: const [
                                                      Icon(
                                                        Icons.remove,
                                                        size: 8,
                                                      ),
                                                      SizedBox(width: 4),
                                                      Text(
                                                        "1",
                                                        style: TextStyle(
                                                          fontSize: 5.93,
                                                          fontWeight:
                                                              FontWeight.w500,
                                                          fontFamily: 'Roboto',
                                                        ),
                                                      ),
                                                      SizedBox(width: 4),
                                                      Icon(Icons.add, size: 8),
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                        // Divider
                                        Container(
                                          margin: const EdgeInsets.symmetric(
                                            vertical: 4,
                                          ),
                                          width: 335.33,
                                          height: 0.5,
                                          color: const Color(0x1A000000),
                                        ),
                                      ],
                                    );
                                  }),
                                ],
                              ),
                            ),
                          ),
                          SizedBox(height: 10),
                          Center(
                            child: Container(
                              width: 280,
                              padding: const EdgeInsets.all(12),
                              decoration: BoxDecoration(
                                color: Colors.white,
                                borderRadius: BorderRadius.circular(6),
                                border: Border.all(
                                  width: 0.31,
                                  color: Colors.white,
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  // 🧾 Subtotal Row
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: const [
                                      Text(
                                        'Subtotal',
                                        style: TextStyle(
                                          fontFamily: 'Roboto',
                                          fontSize: 10,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0x99000000),
                                        ),
                                      ),
                                      Text(
                                        '₹120',
                                        style: TextStyle(
                                          fontFamily: 'Roboto',
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),

                                  // 🟥 Discount Row
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: const [
                                      Text(
                                        'Discount (-5%)',
                                        style: TextStyle(
                                          fontFamily: 'Roboto',
                                          fontSize: 10,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0x99000000),
                                        ),
                                      ),
                                      Text(
                                        '-₹10',
                                        style: TextStyle(
                                          fontFamily: 'Roboto',
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: Color(0xFFFF3333),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 6),

                                  // 🚚 Delivery Fee
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: const [
                                      Text(
                                        'Delivery Fee',
                                        style: TextStyle(
                                          fontFamily: 'Roboto',
                                          fontSize: 10,
                                          fontWeight: FontWeight.w400,
                                          color: Color(0x99000000),
                                        ),
                                      ),
                                      Text(
                                        '₹20',
                                        style: TextStyle(
                                          fontFamily: 'Roboto',
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 8),
                                  // Divider
                                  Container(
                                    height: 0.5,
                                    color: const Color(0x1A000000),
                                  ),
                                  const SizedBox(height: 8),

                                  // 🧮 Total
                                  Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: const [
                                      Text(
                                        'Total',
                                        style: TextStyle(
                                          fontFamily: 'Roboto',
                                          fontSize: 10,
                                          fontWeight: FontWeight.w400,
                                          color: Colors.black,
                                        ),
                                      ),
                                      Text(
                                        '₹130',
                                        style: TextStyle(
                                          fontFamily: 'Roboto',
                                          fontSize: 10,
                                          fontWeight: FontWeight.w600,
                                          color: Colors.black,
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 8),

                                  // 💚 Promo Code Field
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Container(
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                            vertical: 4,
                                          ),
                                          decoration: BoxDecoration(
                                            border: Border.all(
                                              color: Color(0xFF7ED321),
                                              width: 0.31,
                                            ),
                                            borderRadius: BorderRadius.circular(
                                              18.94,
                                            ),
                                          ),
                                          child: Row(
                                            children: const [
                                              Icon(
                                                Icons.local_offer_outlined,
                                                size: 12,
                                                color: Color(0x66000000),
                                              ),
                                              SizedBox(width: 6),
                                              Expanded(
                                                child: Text(
                                                  "Add promo code",
                                                  style: TextStyle(
                                                    fontSize: 7,
                                                    fontFamily: 'Roboto',
                                                    color: Color(0x66000000),
                                                  ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 6),

                                      // Apply Button
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Color(0xFF1F3C5F),
                                          borderRadius: BorderRadius.circular(
                                            2,
                                          ),
                                          border: Border.all(
                                            color: Colors.black,
                                            width: 0.31,
                                          ),
                                          boxShadow: [
                                            BoxShadow(
                                              color: Colors.black.withOpacity(
                                                0.25,
                                              ),
                                              offset: Offset(0, 1.22),
                                              blurRadius: 1.22,
                                            ),
                                          ],
                                        ),
                                        child: const Text(
                                          'Apply',
                                          style: TextStyle(
                                            fontSize: 7,
                                            fontWeight: FontWeight.w500,
                                            color: Colors.white,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),

                                  const SizedBox(height: 12),

                                  // Confirm Pickup Button
                                  Center(
                                    child: Container(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 5,
                                        horizontal: 16.5,
                                      ),
                                      decoration: BoxDecoration(
                                        color: Color(0xFF1F3C5F),
                                        borderRadius: BorderRadius.circular(2),
                                        border: Border.all(
                                          color: Colors.black,
                                          width: 0.31,
                                        ),
                                        boxShadow: [
                                          BoxShadow(
                                            color: Colors.black.withOpacity(
                                              0.25,
                                            ),
                                            offset: Offset(0, 1.22),
                                            blurRadius: 1.22,
                                          ),
                                        ],
                                      ),
                                      child: Row(
                                        mainAxisSize: MainAxisSize.min,
                                        children: const [
                                          Text(
                                            "Confirm Pickup",
                                            style: TextStyle(
                                              fontSize: 7,
                                              color: Colors.white,
                                              fontFamily: 'Roboto',
                                            ),
                                          ),
                                          SizedBox(width: 6),
                                          Icon(
                                            Icons.arrow_forward,
                                            size: 8,
                                            color: Colors.white,
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                      // SizedBox(height: 40),
                      // 🔵 Blue Ellipse (finally working!)
                      Positioned(
                        top: 310, // adjust as needed
                        left: -35, // shows half ellipse
                        child: Transform.rotate(
                          angle: 140 * 3.1416 / 180,
                          child: Container(
                            width: 81.47,
                            height: 97.16,
                            decoration: const BoxDecoration(
                              color: Color(0xFF1F3C5F),
                              borderRadius: BorderRadius.all(
                                Radius.elliptical(81.46 / 2, 97.15 / 2),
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
          ],
        ),
      ),
    );
  }

  Widget _buildField(String label, String hint) {
    return SizedBox(
      width: 134.75,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              text: label,
              style: const TextStyle(
                fontSize: 10,
                fontFamily: 'Inter',
                color: Colors.black,
              ),
              children: const [
                TextSpan(
                  text: '*',
                  style: TextStyle(color: Color(0xFFF38BA0)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 5),
          TextField(
            style: const TextStyle(
              fontSize: 10,
              fontFamily: 'Inter',
              color: Color(0xFF727272),
            ),
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                fontSize: 10,
                color: Color(0xFF727272),
                fontFamily: 'Inter',
              ),
              isDense: true,
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 8,
                vertical: 10,
              ),
              filled: true,
              fillColor: const Color(0xFFF7F7F7),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(3),
                borderSide: BorderSide(color: Colors.white.withOpacity(0.3)),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(3),
                borderSide: const BorderSide(
                  color: Color(0xFFA9E26A),
                  width: 0.5,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildDropdownField(String label, String hint) {
    return SizedBox(
      width: 134.75,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          RichText(
            text: TextSpan(
              text: label,
              style: const TextStyle(
                fontSize: 10,
                fontFamily: 'Inter',
                color: Colors.black,
              ),
              children: const [
                TextSpan(
                  text: '*',
                  style: TextStyle(color: Color(0xFFF38BA0)),
                ),
              ],
            ),
          ),
          const SizedBox(height: 5),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            height: 22,
            decoration: BoxDecoration(
              color: const Color(0xFFF7F7F7),
              border: Border.all(
                color: Colors.black.withOpacity(0.2),
                width: 0.5,
              ),
              borderRadius: BorderRadius.circular(3),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  hint,
                  style: const TextStyle(
                    fontSize: 7,
                    color: Color(0xFF727272),
                    fontFamily: 'Inter',
                  ),
                ),
                const Icon(
                  Icons.keyboard_arrow_down,
                  size: 12,
                  color: Color(0xFF727272),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
