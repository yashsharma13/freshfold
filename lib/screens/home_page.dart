import 'package:flutter/material.dart';
import 'package:my_app/components/custom_bottom_navbar.dart';
import 'package:my_app/components/custom_navbar.dart';
import 'package:my_app/screens/service_page.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomNavbar(),

      bottomNavigationBar: const CustomBottomNavBar(currentIndex: 0),

      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.all(16),
              child: Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(color: Colors.white),
                child: Column(
                  children: [
                    const Text(
                      "Hassle-Free Laundry Service at Your Doorstep!",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w700,
                        fontSize: 24,
                        height: 1.3,
                        color: Color(0xFF1F3C5F),
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      "We pick up, clean, fold, and deliver fresh clothes right to your door.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => ServicePage(),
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
                            child: const Text(
                              "Schedule a pickup",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 8),
                        InkWell(
                          onTap: () {},
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 12,
                              vertical: 6,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: Colors.black,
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
                            child: const Text(
                              "Pick Up",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.black,
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      height: 80,
                      child: Align(
                        alignment: Alignment.center,
                        child: ListView(
                          shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          children: const [
                            SizedBox(width: 8),
                            ImageBox("assets/img1.jpg"),
                            ImageBox("assets/img2.jpg"),
                            ImageBox("assets/img3.jpg"),
                            ImageBox("assets/img4.jpg"),
                            ImageBox("assets/img5.jpg"),
                            ImageBox("assets/img6.jpg"),
                            SizedBox(width: 8),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            // Responsive Heading
            LayoutBuilder(
              builder: (context, constraints) {
                double width = constraints.maxWidth;
                return Padding(
                  padding: const EdgeInsets.only(top: 18.89, left: 8, right: 8),
                  child: Center(
                    child: SizedBox(
                      width: width > 600 ? 600 : double.infinity,
                      child: const Text(
                        "Why Our Laundry Service Stands Out",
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
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 12),
              child: Center(
                child: Text(
                  "Experience the convenience of our laundry service. We prioritize your needs with our reliable and efficient solutions.",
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
                        "assets/img7.jpg",
                        width: 294,
                        height: 152,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 9),
                    const Text(
                      "Free Pickup & Delivery Right to Your Door",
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
                        constraints: BoxConstraints(maxWidth: 600),
                        child: const Text(
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse varius enim in eros elementum tristique. Duis cursus, mi quis viverra ornare, eros dolor interdum nulla.",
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
                        "assets/img8.jpg",
                        width: 294,
                        height: 152,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 9),
                    const Text(
                      "Affordable Pricing with No Hidden Fees",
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
                        constraints: BoxConstraints(maxWidth: 600),
                        child: const Text(
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse varius enim in eros elementum tristique. Duis cursus, mi quis viverra ornare, eros dolor interdum nulla.",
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
                        "assets/img9.jpg",
                        width: 294,
                        height: 152,
                        fit: BoxFit.cover,
                      ),
                    ),
                    const SizedBox(height: 9),
                    const Text(
                      "Eco-Friendly Products for a Greener Clean",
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
                        constraints: BoxConstraints(maxWidth: 600),
                        child: const Text(
                          "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Suspendisse varius enim in eros elementum tristique. Duis cursus, mi quis viverra ornare, eros dolor interdum nulla.",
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
                      border: Border.all(color: Color(0xFF7ED321), width: 0.69),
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
            SizedBox(height: 24),

            Container(
              width: double.infinity,
              color: const Color(0xFFF7F7F7),
              padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 16),
              child: Column(
                children: [
                  // Main Title
                  Container(
                    padding: const EdgeInsets.all(8),
                    child: const Center(
                      child: Text(
                        "Simple Steps to Fresh, Clean Laundry",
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
                  // Subtitle
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.all(8),
                    child: const Center(
                      child: Text(
                        "Lorem ipsum dolor sit amet, consectetur adipiscing elit.",
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontFamily: 'Roboto',
                          fontSize: 14,
                          fontWeight: FontWeight.w400,
                          height: 1.5,
                          color: Colors.black,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Vertical Stepper with Circles
                  Column(
                    children: [
                      // Step 1
                      buildStepItem(
                        imagePath: 'assets/img10.jpg',
                        title: 'Schedule Your Pickup',
                        description: 'Select a time that works best for you.',
                        isImageLeft: false,
                        stepNumber: 1,
                      ),
                      buildDottedConnector(),

                      // Step 2
                      buildStepItem(
                        imagePath: 'assets/img11.jpg',
                        title: 'We Handle the Cleaning',
                        description:
                            'Our experts will wash and dry clean your fabrics.',
                        isImageLeft: true,
                        stepNumber: 2,
                      ),
                      buildDottedConnector(),

                      // Step 3
                      buildStepItem(
                        imagePath: 'assets/img12.jpg',
                        title: 'Enjoy Fast Delivery',
                        description:
                            'Receive your freshly cleaned clothes right at home.',
                        isImageLeft: false,
                        stepNumber: 3,
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  // Bottom Buttons
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.symmetric(
                          vertical: 7.45,
                          horizontal: 14.91,
                        ),
                        decoration: BoxDecoration(
                          border: Border.all(
                            color: Color(0xFF7ED321),
                            width: 0.62,
                          ),
                          borderRadius: BorderRadius.circular(3.11),
                        ),
                        child: const Text(
                          'Get Started',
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
                              'Learn More',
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
                ],
              ),
            ),
            const SizedBox(height: 16),
            const TestimonialCard(),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }

  Widget buildDottedConnector() {
    return SizedBox(
      height: 40,
      child: CustomPaint(painter: DottedLinePainter(vertical: true)),
    );
  }

  Widget buildStepItem({
    required String imagePath,
    required String title,
    required String description,
    required bool isImageLeft,
    required int stepNumber,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 1, horizontal: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // Left column
          Expanded(
            child: isImageLeft
                ? const SizedBox()
                : buildTextContent(title, description),
          ),

          // Center image + step badge (alternating position)
          Stack(
            clipBehavior: Clip.none,
            children: [
              // Decorative circle (only for step 2)
              if (stepNumber == 2)
                Positioned(
                  left: -195,
                  top: 10,
                  child: Transform.rotate(
                    angle: 0.5236, // 30 degrees in radians
                    child: Container(
                      width: 78,
                      height: 75,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(
                          color: const Color(0xFFA9E26A),
                          width: 12.5,
                        ),
                      ),
                    ),
                  ),
                ),
              buildImageCircle(
                imagePath,
                stepNumber,
                isBadgeLeft: stepNumber % 2 != 0,
              ),
            ],
          ),

          // Right column
          Expanded(
            child: isImageLeft
                ? buildTextContent(title, description)
                : const SizedBox(),
          ),
        ],
      ),
    );
  }

  Widget buildImageCircle(
    String path,
    int stepNumber, {
    required bool isBadgeLeft,
  }) {
    return Stack(
      alignment: isBadgeLeft ? Alignment.bottomLeft : Alignment.bottomRight,
      children: [
        Container(
          width: 96,
          height: 96,
          decoration: const BoxDecoration(
            shape: BoxShape.circle,
            boxShadow: [
              BoxShadow(
                color: Color(0x40000000),
                blurRadius: 1.6,
                offset: Offset(0, 1.6),
              ),
            ],
          ),
          child: ClipOval(child: Image.asset(path, fit: BoxFit.cover)),
        ),
        Positioned(
          bottom: 0,
          left: isBadgeLeft ? 0 : null,
          right: isBadgeLeft ? null : 0,
          child: CircleAvatar(
            radius: 12,
            backgroundColor: const Color(0xFF7ED321),
            child: Text(
              stepNumber.toString(),
              style: const TextStyle(
                color: Colors.white,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget buildTextContent(String title, String description) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        const SizedBox(height: 12),
        SizedBox(
          width: 145,
          child: Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Roboto',
              fontWeight: FontWeight.w700,
              fontSize: 13,
              height: 1.3,
              color: Colors.black,
            ),
          ),
        ),
        const SizedBox(height: 6),
        SizedBox(
          width: 114,
          child: Text(
            description,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontFamily: 'Roboto',
              fontWeight: FontWeight.w400,
              fontSize: 10,
              height: 1.5,
              color: Colors.black87,
            ),
          ),
        ),
      ],
    );
  }
}

class DottedLinePainter extends CustomPainter {
  final bool vertical;

  DottedLinePainter({this.vertical = false});

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Color(0xFF7ED321)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final dashWidth = 5.0;
    final dashSpace = 3.0;
    final startX = 0.0;
    final startY = 0.0;

    if (vertical) {
      double currentY = startY;
      while (currentY < size.height) {
        canvas.drawLine(
          Offset(size.width / 2, currentY),
          Offset(size.width / 2, currentY + dashWidth),
          paint,
        );
        currentY += dashWidth + dashSpace;
      }
    } else {
      double currentX = startX;
      while (currentX < size.width) {
        canvas.drawLine(
          Offset(currentX, size.height / 2),
          Offset(currentX + dashWidth, size.height / 2),
          paint,
        );
        currentX += dashWidth + dashSpace;
      }
    }
  }

  @override
  bool shouldRepaint(CustomPainter oldDelegate) => false;
}

class ImageBox extends StatelessWidget {
  final String imagePath;
  const ImageBox(this.imagePath, {super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 4),
      child: Image.asset(imagePath, width: 80, fit: BoxFit.cover),
    );
  }
}

class TestimonialCard extends StatelessWidget {
  const TestimonialCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // Main Container
          SizedBox(
            width: 440,
            height: 264,
            child: Stack(
              children: [
                // Image inside container (Responsive)
                Positioned(
                  top: 34.22,
                  left: 19.56,
                  child: ClipRRect(
                    child: Image.asset(
                      'assets/img13.jpg',
                      width: 188.22,
                      height: 195.55,
                      fit: BoxFit.cover, // cover full area
                    ),
                  ),
                ),

                // 5 Stars
                Positioned(
                  top: 93,
                  left: 232,
                  child: Row(
                    children: List.generate(
                      5,
                      (index) => Padding(
                        padding: const EdgeInsets.only(right: 2.51),
                        child: Icon(
                          Icons.star,
                          size: 11.85,
                          color: Colors.amber,
                        ),
                      ),
                    ),
                  ),
                ),

                // Review Text
                Positioned(
                  top: 115.18,
                  left: 232.22,
                  child: SizedBox(
                    width: 188.22,
                    height: 51,
                    child: Text(
                      '"Fast, friendly, and eco-conscious! I recommend them to everyone I know."',
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        height: 1.4,
                        color: Colors.black,
                      ),
                    ),
                  ),
                ),

                // Name
                Positioned(
                  top: 176,
                  left: 232,
                  child: Text(
                    'David Brown',
                    style: TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      height: 1.5,
                      color: Colors.black,
                    ),
                  ),
                ),

                // Role
                Positioned(
                  top: 187,
                  left: 232,
                  child: Text(
                    'Tech Lead, Innovate',
                    style: TextStyle(
                      fontFamily: 'Roboto',
                      fontSize: 10,
                      fontWeight: FontWeight.w400,
                      height: 1.5,
                      color: Colors.black,
                    ),
                  ),
                ),

                // Dots (left) and Arrows (right)
                Positioned(
                  top: 239.25,
                  left: 20.78,
                  right: 20.78,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // Dots - LEFT SIDE
                      Row(
                        children: [
                          Container(
                            width: 2.44,
                            height: 2.44,
                            decoration: BoxDecoration(
                              color: Color(0xFF1F3C5F),
                              shape: BoxShape.circle,
                            ),
                          ),
                          const SizedBox(width: 2.44),
                          Container(
                            width: 2.44,
                            height: 2.44,
                            decoration: BoxDecoration(
                              color: Color(0xFF1F3C5F).withOpacity(0.2),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ],
                      ),

                      // Arrows - RIGHT SIDE
                      Row(
                        children: [
                          // Back Arrow
                          Container(
                            width: 20.1,
                            height: 20.1,
                            padding: const EdgeInsets.all(5.02),
                            decoration: BoxDecoration(
                              color: Color(0xFF1F3C5F),
                              borderRadius: BorderRadius.circular(20.93),
                              border: Border.all(width: 0.42),
                            ),
                            child: Icon(
                              Icons.arrow_back,
                              color: Colors.white,
                              size: 10,
                            ),
                          ),
                          const SizedBox(width: 6.7),
                          // Forward Arrow
                          Container(
                            width: 20.1,
                            height: 20.1,
                            padding: const EdgeInsets.all(5.02),
                            decoration: BoxDecoration(
                              color: Color(0xFF1F3C5F),
                              borderRadius: BorderRadius.circular(20.93),
                              border: Border.all(width: 0.42),
                            ),
                            child: Icon(
                              Icons.arrow_forward,
                              color: Colors.white,
                              size: 10,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // Ellipse at Top Right
          Positioned(
            top: -25.36,
            left: 380.42,
            child: Transform.rotate(
              angle: 30 * 3.1416 / 180,
              child: Container(
                width: 81.46,
                height: 97.15,
                decoration: BoxDecoration(
                  color: Color(0xFF1F3C5F),
                  shape: BoxShape.circle,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
