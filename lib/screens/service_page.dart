import 'package:flutter/material.dart';
import 'package:my_app/components/custom_bottom_navbar.dart';
import 'package:my_app/components/custom_navbar.dart';
import 'package:my_app/screens/pricing_page.dart';
import 'package:my_app/screens/schedule_a_pickup.dart';

class ServicePage extends StatelessWidget {
  const ServicePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenHeight < 700; // Adjust threshold as needed

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomNavbar(),
      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 0),
      body: SingleChildScrollView(
        child: Stack(
          children: [
            Column(
              children: [
                // 🟦 Section 1: Original layout (text-left, image-right)
                Container(
                  width: screenWidth,
                  height: isSmallScreen ? 250 : 295,
                  color: const Color(0xFFF7F7F7),
                  child: Stack(
                    children: [
                      // Blue Ellipse (left)
                      Positioned(
                        top: isSmallScreen ? 190 : 235,
                        left: -61,
                        child: Transform.rotate(
                          angle: 30 * 3.1415926535 / 180,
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
                                'Our Laundry Services',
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
                                'Premium-quality laundry services that make life easier—fresh, clean, and perfectly cared-for garments every time.',
                                style: TextStyle(
                                  fontFamily: 'Roboto',
                                  fontSize: 10,
                                  fontWeight: FontWeight.w400,
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 8),
                              ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: const Color(0xFF1F3C5F),
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                    vertical: 4,
                                  ),
                                  minimumSize: const Size(101, 26),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(3),
                                    side: const BorderSide(
                                      color: Colors.black,
                                      width: 0.5,
                                    ),
                                  ),
                                  elevation: 2,
                                  shadowColor: Colors.black.withOpacity(0.25),
                                ),
                                onPressed: () {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (context) => PricingPage(),
                                    ),
                                  );
                                },
                                child: const Text(
                                  'Book a Service Now',
                                  style: TextStyle(
                                    fontFamily: 'Roboto',
                                    fontSize: 10,
                                    fontWeight: FontWeight.w400,
                                    color: Colors.white,
                                  ),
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
                                  height: isSmallScreen ? 150 : 190,
                                  decoration: const BoxDecoration(
                                    image: DecorationImage(
                                      image: AssetImage('assets/img14.jpg'),
                                      fit: BoxFit.cover,
                                    ),
                                  ),
                                ),
                                Container(
                                  width: double.infinity,
                                  padding: const EdgeInsets.all(10),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      const Text(
                                        'Fresh Clothes, Zero Hassle!',
                                        style: TextStyle(
                                          fontFamily: 'Roboto',
                                          fontWeight: FontWeight.w700,
                                          fontSize: 11,
                                          height: 1.4,
                                        ),
                                      ),
                                      const SizedBox(height: 3),
                                      const Text(
                                        'Professional Laundry & Dry Cleaning at Your Doorstep.',
                                        style: TextStyle(
                                          fontFamily: 'Roboto',
                                          fontWeight: FontWeight.w400,
                                          fontSize: 9,
                                          height: 1.5,
                                        ),
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.spaceBetween,
                                        children: [
                                          Row(
                                            children: [
                                              dot(active: true),
                                              dot(),
                                              dot(),
                                            ],
                                          ),
                                          Row(
                                            children: [
                                              circularArrowButton(
                                                Icons.arrow_back,
                                              ),
                                              const SizedBox(width: 6),
                                              circularArrowButton(
                                                Icons.arrow_forward,
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ],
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

                // 🟢 Section 2: Center heading + green ellipse + search bar
                Stack(
                  children: [
                    // Green ellipse (right top corner)
                    Positioned(
                      top: 10,
                      left: screenWidth - 50 / 2,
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

                    // Heading and Search bar
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 18),
                      child: Column(
                        children: [
                          const SizedBox(height: 20),
                          Text(
                            'Our Laundry Services',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontFamily: 'Roboto',
                              fontWeight: FontWeight.w700,
                              fontSize: isSmallScreen ? 20 : 24,
                              color: const Color(0xFF1F3C5F),
                            ),
                          ),
                          const SizedBox(height: 15),
                          Container(
                            width: double.infinity,
                            height: 36,
                            padding: const EdgeInsets.symmetric(horizontal: 12),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(
                                color: const Color(0xFFE9EAF0),
                                width: 0.75,
                              ),
                              boxShadow: const [
                                BoxShadow(
                                  color: Color(0x40000000),
                                  offset: Offset(0, 4),
                                  blurRadius: 4,
                                ),
                              ],
                              borderRadius: BorderRadius.circular(5),
                            ),
                            child: const Row(
                              children: [
                                Icon(
                                  Icons.search,
                                  size: 18,
                                  color: Color(0xFF1D2026),
                                ),
                                SizedBox(width: 10),
                                Text(
                                  'Wash & Fold',
                                  style: TextStyle(
                                    fontFamily: 'Inter',
                                    fontWeight: FontWeight.w500,
                                    fontSize: 10.48,
                                    color: Color(0xFF1D2026),
                                    letterSpacing: -0.01,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          //section 3
                          // 🔶 Top Actions Section
                          Container(
                            width: double.infinity,
                            padding: const EdgeInsets.symmetric(vertical: 8),
                            margin: const EdgeInsets.only(bottom: 10),
                            child: Column(
                              children: [
                                // First Row: Filter + Sort By
                                Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    // Filter Button
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 16,
                                      ),
                                      height: 34,
                                      decoration: BoxDecoration(
                                        color: Colors.white,
                                        border: Border.all(
                                          color: const Color(0xFF7ED321),
                                          width: 0.69,
                                        ),
                                        boxShadow: const [
                                          BoxShadow(
                                            color: Color(0x40000000),
                                            offset: Offset(0, 4),
                                            blurRadius: 4,
                                          ),
                                        ],
                                        borderRadius: BorderRadius.circular(4),
                                      ),
                                      child: Row(
                                        children: const [
                                          Icon(
                                            Icons.tune,
                                            size: 14,
                                            color: Colors.black,
                                          ),
                                          SizedBox(width: 8),
                                          Text(
                                            "Filter",
                                            style: TextStyle(
                                              fontFamily: 'Inter',
                                              fontWeight: FontWeight.w600,
                                              fontSize: 11,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),

                                    // Sort by dropdown
                                    Row(
                                      children: [
                                        const Text(
                                          "Sort by:",
                                          style: TextStyle(
                                            fontFamily: 'Inter',
                                            fontWeight: FontWeight.bold,
                                            fontSize: 9.4,
                                          ),
                                        ),
                                        const SizedBox(width: 5),
                                        Container(
                                          height: 32,
                                          width: 83,
                                          padding: const EdgeInsets.symmetric(
                                            horizontal: 8,
                                          ),
                                          decoration: BoxDecoration(
                                            color: Colors.white,
                                            border: Border.all(
                                              width: 0.67,
                                              color: Colors.white,
                                            ),
                                            boxShadow: const [
                                              BoxShadow(
                                                color: Color(0x40000000),
                                                offset: Offset(0, 4),
                                                blurRadius: 4,
                                              ),
                                            ],
                                          ),
                                          child: const Center(
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Text(
                                                  'Trending',
                                                  style: TextStyle(
                                                    fontSize: 10,
                                                    fontFamily: 'Inter',
                                                    fontWeight: FontWeight.bold,
                                                  ),
                                                ),
                                                SizedBox(width: 4),
                                                Icon(
                                                  Icons.keyboard_arrow_down,
                                                  size: 16,
                                                ),
                                              ],
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ],
                                ),
                                const SizedBox(height: 8),

                                // Second Row: Filters tags
                                SingleChildScrollView(
                                  scrollDirection: Axis.horizontal,
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: const [
                                      Text(
                                        'Suggestions:',
                                        style: TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 9,
                                          color: Color(0xFF1D2026),
                                        ),
                                      ),
                                      SizedBox(width: 2),
                                      Text(
                                        'Normal Wash',
                                        style: TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 9,
                                          color: Color(0xFF1F3C5F),
                                        ),
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        'Regular Wash & Fold',
                                        style: TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 9,
                                          color: Color(0xFF1F3C5F),
                                        ),
                                      ),
                                      SizedBox(width: 5),
                                      Text(
                                        'Premium Wash & Fold',
                                        style: TextStyle(
                                          fontFamily: 'Inter',
                                          fontSize: 9,
                                          color: Color(0xFF1F3C5F),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(height: 8),

                                // Result Text
                                const Align(
                                  alignment: Alignment.centerLeft,
                                  child: Text(
                                    '3,145,684 results found for "Wash & Fold"',
                                    style: TextStyle(
                                      fontFamily: 'Inter',
                                      fontWeight: FontWeight.w500,
                                      fontSize: 9,
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 12),

                                // 🧺 Grid of Cards
                                GridView.builder(
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  itemCount: 8,
                                  gridDelegate:
                                      SliverGridDelegateWithFixedCrossAxisCount(
                                        crossAxisCount: 2,
                                        crossAxisSpacing: 10,
                                        mainAxisSpacing: 12,
                                        childAspectRatio: isSmallScreen
                                            ? 0.65
                                            : 0.75,
                                        mainAxisExtent: isSmallScreen
                                            ? 220
                                            : 220, // Fixed height
                                      ),
                                  itemBuilder: (context, index) {
                                    return buildWashFoldCard(
                                      index,
                                      isSmallScreen,
                                    );
                                  },
                                ),
                                // Add this after the GridView.builder in your ServicePage widget
                                const SizedBox(height: 20),
                                staticPaginationBar(),
                                // =====ye container hai
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SingleChildScrollView(
                  child: Container(
                    width: double.infinity,
                    color: const Color(0xFFF7F7F7),
                    child: Stack(
                      clipBehavior: Clip.none,
                      children: [
                        Positioned(
                          top: -10,
                          right: -60,
                          child: Transform.rotate(
                            angle: 10 * 3.1415926535 / 180,
                            child: Container(
                              width: 81.47,
                              height: 97.16,
                              decoration: BoxDecoration(
                                color: const Color(0xFF1F3C5F),
                                borderRadius: const BorderRadius.all(
                                  Radius.elliptical(81.47 / 2, 97.16 / 2),
                                ),
                              ),
                            ),
                          ),
                        ),

                        // 🟢 Green Ellipse (Left-Side)
                        Positioned(
                          top: 264.91,
                          left: -57.75,
                          child: Transform.rotate(
                            angle: 30 * 3.1416 / 180,
                            child: Container(
                              width: 78.91,
                              height: 75.54,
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

                        // 🧱 Your Main Content
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,

                          children: [
                            // Responsive Heading
                            LayoutBuilder(
                              builder: (context, constraints) {
                                double width = constraints.maxWidth;
                                return Padding(
                                  padding: const EdgeInsets.only(
                                    top: 18.89,
                                    left: 8,
                                    right: 8,
                                  ),
                                  child: Center(
                                    child: SizedBox(
                                      width: width > 600
                                          ? 600
                                          : double.infinity,
                                      child: const Text(
                                        "Explore Our Comprehensive Service Offerings",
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

                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              child: const Center(
                                child: Text(
                                  "We provide a range of services tailored to meet your needs. From seamless payment integration to efficient delivery scheduling, we've got you covered.",
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontFamily: 'Roboto',
                                    fontSize: 14,
                                    fontWeight: FontWeight.w400,
                                    height: 1.5,
                                    color: Colors.black87,
                                  ),
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),

                            // ✅ CARD 1
                            Center(
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    ClipRRect(
                                      child: Image.asset(
                                        "assets/img23.jpg",
                                        width: 294,
                                        height: 152,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    const SizedBox(height: 9),
                                    const Text(
                                      "Flexible Payment Options for Everyone",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontFamily: 'Roboto',
                                        fontWeight: FontWeight.w700,
                                        fontSize: 15,
                                        height: 1.3,
                                        color: Colors.black,
                                      ),
                                    ),
                                    const SizedBox(height: 7),
                                    Center(
                                      child: ConstrainedBox(
                                        constraints: const BoxConstraints(
                                          maxWidth: 600,
                                        ),
                                        child: const Text(
                                          "Choose from various payment methods, including UPI, cards, and wallets.",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontFamily: 'Roboto',
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                            height: 1.5,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),

                            // ✅ CARD 2
                            Center(
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    ClipRRect(
                                      child: Image.asset(
                                        "assets/img24.jpg",
                                        width: 294,
                                        height: 152,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    const SizedBox(height: 9),
                                    const Text(
                                      "Dynamic Pricing for Localized Rates",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontFamily: 'Roboto',
                                        fontWeight: FontWeight.w700,
                                        fontSize: 15,
                                        height: 1.3,
                                        color: Colors.black,
                                      ),
                                    ),
                                    const SizedBox(height: 7),
                                    Center(
                                      child: ConstrainedBox(
                                        constraints: const BoxConstraints(
                                          maxWidth: 600,
                                        ),
                                        child: const Text(
                                          "Get real-time pricing updates based on your location.",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontFamily: 'Roboto',
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                            height: 1.5,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 12),

                            // ✅ CARD 3
                            Center(
                              child: Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(12),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    ClipRRect(
                                      child: Image.asset(
                                        "assets/img25.jpg",
                                        width: 294,
                                        height: 152,
                                        fit: BoxFit.cover,
                                      ),
                                    ),
                                    const SizedBox(height: 9),
                                    const Text(
                                      "Convenient Scheduling for Pickup and Delivery",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontFamily: 'Roboto',
                                        fontWeight: FontWeight.w700,
                                        fontSize: 15,
                                        height: 1.3,
                                        color: Colors.black,
                                      ),
                                    ),
                                    const SizedBox(height: 7),
                                    Center(
                                      child: ConstrainedBox(
                                        constraints: const BoxConstraints(
                                          maxWidth: 600,
                                        ),
                                        child: const Text(
                                          "Select your preferred dates and time slots easily.",
                                          textAlign: TextAlign.center,
                                          style: TextStyle(
                                            fontFamily: 'Roboto',
                                            fontWeight: FontWeight.w400,
                                            fontSize: 14,
                                            height: 1.5,
                                            color: Colors.black,
                                          ),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),

                            const SizedBox(height: 24),

                            Center(
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 7.45,
                                      horizontal: 14.91,
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border.all(
                                        color: const Color(0xFF7ED321),
                                        width: 0.69,
                                      ),
                                      borderRadius: BorderRadius.circular(3.11),
                                      color: Colors.transparent,
                                    ),
                                    child: const Text(
                                      'Learn More',
                                      style: TextStyle(
                                        fontFamily: 'Roboto',
                                        fontSize: 12,
                                        fontWeight: FontWeight.w400,
                                        height: 1.5,
                                        color: Colors.black,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 14.91),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      vertical: 7.45,
                                      horizontal: 14.91,
                                    ),
                                    child: Row(
                                      children: const [
                                        Text(
                                          'Sign Up',
                                          style: TextStyle(
                                            fontFamily: 'Roboto',
                                            fontSize: 12,
                                            fontWeight: FontWeight.w400,
                                            height: 1.5,
                                            color: Colors.black,
                                          ),
                                        ),
                                        SizedBox(width: 4.97),
                                        Icon(
                                          Icons.chevron_right,
                                          size: 14.91,
                                          color: Colors.black,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            // SizedBox(height: 30),
                            // ...
                            SizedBox(height: 30),

                            // 🔽 ADD THIS WIDGET (provided earlier)
                            // const JoinUsContainer(),

                            // // 🔽 Optional: spacing after this
                            // SizedBox(height: 40),
                            // 🔽 JOIN US CONTAINER (Already there)
                            const JoinUsContainer(),

                            SizedBox(height: 30),

                            // ✅ FAQ HEADING
                            LayoutBuilder(
                              builder: (context, constraints) {
                                double width = constraints.maxWidth;
                                return Padding(
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 16,
                                  ),
                                  child: Center(
                                    child: SizedBox(
                                      width: width > 600
                                          ? 600
                                          : double.infinity,
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.center,
                                        children: const [
                                          Text(
                                            'FAQs',
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontFamily: 'Roboto',
                                              fontWeight: FontWeight.w700,
                                              fontSize: 26,
                                              height: 1.2,
                                              color: Color(0xFF1F3C5F),
                                            ),
                                          ),
                                          SizedBox(height: 10),
                                          Text(
                                            'Find answers to your most pressing questions about our payment and delivery services.',
                                            textAlign: TextAlign.center,
                                            style: TextStyle(
                                              fontFamily: 'Roboto',
                                              fontWeight: FontWeight.w400,
                                              fontSize: 10,
                                              height: 1.5,
                                              color: Colors.black,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                  ),
                                );
                              },
                            ),

                            SizedBox(height: 24),

                            // ✅ FAQ ACCORDION
                            const Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16),
                              child: FAQAccordion(),
                            ),

                            // SizedBox(height: 10),

                            // ye yha tak hai
                          ],
                        ),
                      ],
                    ),
                  ),
                ),
                // ye columm hai
                Container(
                  // margin: const EdgeInsets.symmetric(
                  //   horizontal: 16,
                  //   vertical: 30,
                  // ),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.05),
                        blurRadius: 4,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // 🟢 Left Side: Text Content
                      Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: const [
                            Text(
                              'Stay Updated with Our Newsletter',
                              style: TextStyle(
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w700,
                                fontSize: 18,
                                height: 1.2,
                                color: Color(0xFF1F3C5F),
                              ),
                            ),
                            SizedBox(height: 8),
                            Text(
                              'Lorem ipsum dolor sit amet, consectetur',
                              style: TextStyle(
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w400,
                                fontSize: 10,
                                height: 1.5,
                                color: Colors.black,
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(width: 20),

                      // 🔵 Right Side: Form
                      Expanded(
                        flex: 1,
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                // 🔹 Text Input
                                Expanded(
                                  child: Container(
                                    height: 32,
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 8,
                                    ),
                                    decoration: BoxDecoration(
                                      color: Colors.white,
                                      border: Border.all(
                                        color: Color(0xFF7ED321),
                                        width: 0.31,
                                      ),
                                      borderRadius: BorderRadius.circular(2),
                                      boxShadow: [
                                        BoxShadow(
                                          color: Colors.black.withOpacity(0.25),
                                          blurRadius: 1.2,
                                          offset: const Offset(0, 1),
                                        ),
                                      ],
                                    ),
                                    child: const TextField(
                                      decoration: InputDecoration(
                                        border: InputBorder.none,
                                        hintText: 'Enter your email',
                                        hintStyle: TextStyle(
                                          fontSize: 10,
                                          color: Colors.grey,
                                        ),
                                        isDense: true,
                                        contentPadding: EdgeInsets.symmetric(
                                          vertical: 6,
                                        ),
                                      ),
                                      style: TextStyle(fontSize: 10),
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 8),

                                // 🔹 Join Us Button
                                Container(
                                  height: 32,
                                  padding: const EdgeInsets.symmetric(
                                    horizontal: 8,
                                  ),
                                  decoration: BoxDecoration(
                                    color: Color(0xFF1F3C5F),
                                    border: Border.all(
                                      color: Colors.black,
                                      width: 0.31,
                                    ),
                                    borderRadius: BorderRadius.circular(2),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.black.withOpacity(0.25),
                                        blurRadius: 1.22,
                                        offset: const Offset(0, 1),
                                      ),
                                    ],
                                  ),
                                  child: const Center(
                                    child: Text(
                                      'Join Us',
                                      style: TextStyle(
                                        fontFamily: 'Roboto',
                                        fontWeight: FontWeight.w400,
                                        fontSize: 7,
                                        height: 1.5,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            const Text(
                              'By clicking Join Us, you agree to our Terms and Conditions.',
                              style: TextStyle(
                                fontFamily: 'Roboto',
                                fontWeight: FontWeight.w400,
                                fontSize: 7,
                                height: 1.5,
                                color: Colors.black,
                              ),
                            ),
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

  static Widget buildWashFoldCard(int index, bool isSmallScreen) {
    final titles = [
      'Wash & Fold',
      'Dry Cleaning',
      'Stain Removal',
      'Wash & Fold',
      'Ironing',
      'Dry Cleaning',
      'Dry Cleaning',
      'Wash & Fold',
    ];

    final prices = [
      '₹50/kg',
      '₹120/item',
      '₹30/item',
      '₹50/kg',
      '₹15/item',
      '₹120/item',
      '₹120/item',
      '₹50/kg',
    ];

    final descriptions = [
      'Clothes are washed, dried, and neatly folded.',
      'Specialized cleaning for delicate fabrics.',
      'Tough stain removal using fabric-safe methods.',
      'Clothes are washed, dried, and neatly folded.',
      'Professional wrinkle-free ironing for all fabrics.',
      'Specialized cleaning for delicate fabrics.',
      'Specialized cleaning for delicate fabrics.',
      'Clothes are washed, dried, and neatly folded.',
    ];

    final ratings = ['4.9', '4.6', '4.7', '4.8', '4.5', '4.3', '4.4', '4.9'];

    final badgeColors = [
      Color(0xFFFFEEE8),
      Color(0xFFEBEBFF),
      Color(0xFFEBEBFF),
      Color(0xFFFFEEE8),
      Color(0xFFFFEEE8),
      Color(0xFFEBEBFF),
      Color(0xFFEBEBFF),
      Color(0xFFFFEEE8),
    ];
    final labelColors = [
      Color(0xFF993D20),
      Color(0xFF342F98),
      Color(0xFF342F98),
      Color(0xFF993D20),
      Color(0xFF993D20),
      Color(0xFF342F98),
      Color(0xFF342F98),
      Color(0xFF993D20),
    ];

    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: const Color(0xFFE9EAF0), width: 0.62),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min, // 👈 Adjust height based on content
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: double.infinity,
            height: isSmallScreen ? 50 : 120,
            decoration: BoxDecoration(
              image: DecorationImage(
                image: AssetImage('assets/img${index + 15}.jpg'),
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(height: 5),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 6,
                    vertical: 3,
                  ),
                  decoration: BoxDecoration(
                    color: badgeColors[index],
                    borderRadius: BorderRadius.circular(2),
                  ),
                  child: Text(
                    titles[index],
                    style: TextStyle(
                      fontSize: isSmallScreen ? 8 : 9,
                      fontWeight: FontWeight.w500,
                      fontFamily: 'Inter',
                      color: labelColors[index],
                    ),
                  ),
                ),
                Text(
                  prices[index],
                  style: TextStyle(
                    fontSize: isSmallScreen ? 10 : 11,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF1F3C5F),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 4),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Text(
              descriptions[index],
              style: TextStyle(
                fontSize: isSmallScreen ? 8 : 9.8,
                fontWeight: FontWeight.w500,
                fontFamily: 'Inter',
                color: const Color(0xFF1D2026),
                height: 1.3,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ),
          const SizedBox(height: 4),
          const Divider(
            thickness: 0.62,
            height: 10,
            color: Color(0xFFE9EAF0),
          ), // ⬅ reduced height
          Padding(
            padding: const EdgeInsets.symmetric(
              horizontal: 8,
              vertical: 6,
            ), // ⬅ reduced vertical space
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    Icon(
                      Icons.star,
                      size: isSmallScreen ? 10 : 12,
                      color: Colors.orange,
                    ),
                    const SizedBox(width: 4),
                    Text(
                      ratings[index], // 👈 dynamic rating
                      style: TextStyle(fontSize: isSmallScreen ? 10 : 11),
                    ),
                  ],
                ),
                Row(
                  children: [
                    Text(
                      'View Details',
                      style: TextStyle(fontSize: isSmallScreen ? 8 : 9),
                    ),
                    const SizedBox(width: 4),
                    RotatedBox(
                      quarterTurns: 1,
                      child: Icon(
                        Icons.chevron_right_outlined,
                        size: isSmallScreen ? 8 : 10,
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Call this widget where you want to show the pagination bar
  Widget staticPaginationBar() {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 16),
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),

      child: Center(
        child: Wrap(
          alignment: WrapAlignment.center,
          spacing: 8, // Horizontal space between items
          children: [
            _arrowButton(Icons.arrow_back),
            _staticPageNumber('01'),
            _staticPageNumber('02', isActive: true),
            _staticPageNumber('03'),
            _staticPageNumber('04'),
            _staticPageNumber('05'),
            _arrowButton(Icons.arrow_forward),
          ],
        ),
      ),
    );
  }

  // 🔘 Single page number button
  Widget _staticPageNumber(String number, {bool isActive = false}) {
    return Container(
      width: 28,
      height: 28,
      decoration: BoxDecoration(
        color: isActive ? const Color(0xFF1F3C5F) : Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFE9EAF0), width: 0.5),
      ),
      child: Center(
        child: Text(
          number,
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w600,
            fontFamily: 'Inter',
            color: isActive ? Colors.white : const Color(0xFF1F3C5F),
          ),
        ),
      ),
    );
  }

  // 🔄 Arrow button (← or →)
  Widget _arrowButton(IconData icon) {
    return Container(
      width: 28,
      height: 28,
      // decoration: BoxDecoration(
      //   shape: BoxShape.circle,
      color: const Color(0xFF1F3C5F),
      //   // border: Border.all(color: Colors.white, width: 0.4),
      // ),
      child: Icon(icon, size: 14, color: Colors.white),
    );
  }

  static Widget dot({bool active = false}) {
    return Container(
      margin: const EdgeInsets.only(right: 4),
      width: 2.44,
      height: 2.44,
      decoration: BoxDecoration(
        color: active
            ? const Color(0xFF1F3C5F)
            : const Color(0xFF1F3C5F).withOpacity(0.2),
        borderRadius: BorderRadius.circular(10),
      ),
    );
  }

  // Arrow button widget
  static Widget circularArrowButton(IconData icon) {
    return Container(
      width: 20,
      height: 20,
      decoration: BoxDecoration(
        color: const Color(0xFF1F3C5F),
        shape: BoxShape.circle,
        border: Border.all(width: 0.39, color: Colors.white),
      ),
      child: Icon(icon, size: 10, color: Colors.white),
    );
  }
}

class JoinUsContainer extends StatelessWidget {
  const JoinUsContainer({super.key});

  @override
  Widget build(BuildContext context) {
    double screenWidth = MediaQuery.of(context).size.width;
    bool isMobile = screenWidth < 500;

    return Center(
      child: Container(
        color: Colors.white,
        // width: screenWidth > 600 ? 600 : screenWidth * 0.95,
        width: double.infinity,
        padding: const EdgeInsets.all(20),
        child: isMobile
            ? Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(child: _buildTextContent()),
                  const SizedBox(width: 9.78),
                  _buildImage(isMobile),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 2, child: _buildTextContent()),
                  const SizedBox(width: 16),
                  Expanded(flex: 1, child: _buildImage(isMobile)),
                ],
              ),
      ),
    );
  }

  Widget _buildTextContent() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Join Us for Exclusive Offers',
          style: TextStyle(
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w700,
            fontSize: 24,
            height: 1.2,
            color: Color(0xFF1F3C5F),
          ),
        ),
        const SizedBox(height: 7),
        const Text(
          'Sign up today to unlock special discounts and streamline your payment experience with us.',
          style: TextStyle(
            fontFamily: 'Roboto',
            fontWeight: FontWeight.w400,
            fontSize: 10,
            height: 1.5,
            color: Colors.black,
          ),
        ),
        const SizedBox(height: 12),
        Row(
          children: [
            Expanded(
              child: Container(
                height: 32,
                padding: const EdgeInsets.symmetric(horizontal: 8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(4),
                  border: Border.all(
                    color: const Color(0xFF7ED321),
                    width: 0.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.25),
                      blurRadius: 2,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
                child: const TextField(
                  decoration: InputDecoration(
                    isDense: true, // 👈 Makes the input more compact
                    contentPadding: EdgeInsets.symmetric(
                      vertical: 8,
                    ), // 👈 Centers the text
                    border: InputBorder.none,
                    hintText: 'Enter your email',
                    hintStyle: TextStyle(fontSize: 10),
                  ),
                  style: TextStyle(fontSize: 10),
                ),
              ),
            ),
            const SizedBox(width: 8),
            Container(
              padding: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
              decoration: BoxDecoration(
                color: Color(0xFF1F3C5F),
                borderRadius: BorderRadius.circular(4),
                border: Border.all(color: Colors.black, width: 0.4),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.25),
                    blurRadius: 2,
                    offset: const Offset(0, 1),
                  ),
                ],
              ),
              child: const Text(
                'Sign Up',
                style: TextStyle(
                  fontFamily: 'Roboto',
                  fontSize: 10,
                  fontWeight: FontWeight.w400,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const Text.rich(
          TextSpan(
            children: [
              TextSpan(
                text:
                    "By clicking Sign Up you're confirming that you agree with our ",
                style: TextStyle(
                  fontSize: 8,
                  fontFamily: 'Roboto',
                  color: Colors.black,
                  height: 1.5,
                ),
              ),
              TextSpan(
                text: 'Terms and Conditions.',
                style: TextStyle(
                  fontSize: 8,
                  fontFamily: 'Roboto',
                  decoration: TextDecoration.underline,
                  color: Colors.black,
                  height: 1.5,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildImage(bool isMobile) {
    return Align(
      alignment: Alignment.centerRight,
      child: ClipRRect(
        // borderRadius: BorderRadius.circular(16),
        child: Image.asset(
          'assets/img26.jpg',
          width: isMobile ? 120 : double.infinity,
          height: 122.22,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}

class FAQAccordion extends StatefulWidget {
  const FAQAccordion({super.key});

  @override
  State<FAQAccordion> createState() => _FAQAccordionState();
}

class _FAQAccordionState extends State<FAQAccordion> {
  final Set<int> openedIndexes = {};

  final List<Map<String, String>> faqData = [
    {
      'question': 'What payment methods are available?',
      'answer':
          'We accept a variety of payment methods including UPI, credit/debit cards, net banking, and digital wallets. This ensures a seamless and secure transaction experience for all users. Choose the option that suits you best at checkout.',
    },
    {
      'question': 'How does dynamic pricing work?',
      'answer':
          'Our dynamic pricing adjusts based on your selected city or pin code. This means you’ll see the most accurate rates for your area. Simply enter your location to view local pricing.',
    },
    {
      'question': 'Can I schedule delivery?',
      'answer':
          'Yes, you can easily schedule your pickup and delivery using our calendar interface. Select your preferred dates and available time slots at your convenience. We also offer an urgent delivery option for faster service.',
    },
    {
      'question': 'Is my payment secure?',
      'answer':
          'Absolutely! We prioritize your security with a robust payment gateway that encrypts your information. You can also choose to save your cards for future transactions, making it even more convenient.',
    },
    {
      'question': 'How do I contact support?',
      'answer':
          'If you have any questions or need assistance, feel free to reach out to our support team. You can contact us through the ‘Contact’ button above. We’re here to help you with any inquiries.',
    },
  ];

  @override
  void initState() {
    super.initState();
    // Open all questions by default
    for (int i = 0; i < faqData.length; i++) {
      openedIndexes.add(i);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        // 🟢 Green Ellipse – Top-right
        Positioned(
          top: -125,
          right: -65,
          child: Transform.rotate(
            angle: 30 * 3.1416 / 180,
            child: Container(
              width: 78.91,
              height: 75.54,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: Color(0xFFA9E26A), width: 12.5),
              ),
            ),
          ),
        ),

        // 🔵 Blue Ellipse – Bottom-left
        Positioned(
          top: 180,
          left: -60,
          child: Transform.rotate(
            angle: 150 * 3.1416 / 180,
            child: Container(
              width: 81.47,
              height: 97.16,
              decoration: const BoxDecoration(
                color: Color(0xFF1F3C5F),
                borderRadius: BorderRadius.all(
                  Radius.elliptical(81.47 / 2, 97.16 / 2),
                ),
              ),
            ),
          ),
        ),

        // 📦 FAQ + Bottom Section
        Container(
          margin: const EdgeInsets.symmetric(horizontal: 50),
          child: Column(
            children: [
              // 🔁 FAQ List
              ...List.generate(faqData.length, (index) {
                final item = faqData[index];
                final isOpen = openedIndexes.contains(index);

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      decoration: const BoxDecoration(
                        border: Border(
                          top: BorderSide(color: Colors.black, width: 0.31),
                          bottom: BorderSide(color: Colors.black, width: 0.31),
                        ),
                      ),
                      child: InkWell(
                        onTap: () {
                          setState(() {
                            if (isOpen) {
                              openedIndexes.remove(index);
                            } else {
                              openedIndexes.add(index);
                            }
                          });
                        },
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 6.11),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: Text(
                                  item['question']!,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              Icon(
                                isOpen ? Icons.expand_less : Icons.expand_more,
                                size: 12,
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                    if (isOpen)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 7.33, top: 4.89),
                        child: Text(
                          item['answer']!,
                          style: const TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.w400,
                            height: 1.4,
                          ),
                        ),
                      ),
                  ],
                );
              }),

              const SizedBox(height: 30),

              // 🧾 Extra Bottom Section
              Center(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      'Still have questions?',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w700,
                        fontSize: 15,
                        height: 1.3,
                        color: Colors.black,
                      ),
                    ),
                    const SizedBox(height: 7.33),
                    const Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16),
                      child: Text(
                        'Lorem ipsum dolor sit amet, consectetur adipiscing elit.',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w400,
                          fontSize: 10,
                          height: 1.5,
                          color: Colors.black,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        vertical: 7.45,
                        horizontal: 14.91,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(
                          color: const Color(0xFF7ED321),
                          width: 0.69,
                        ),
                        borderRadius: BorderRadius.circular(3.11),
                        color: Colors.transparent,
                      ),
                      child: const Text(
                        'Contact',
                        style: TextStyle(
                          fontFamily: 'Roboto',
                          fontSize: 12,
                          fontWeight: FontWeight.w400,
                          height: 1.5,
                          color: Colors.black,
                        ),
                      ),
                    ),

                    const SizedBox(height: 30),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
