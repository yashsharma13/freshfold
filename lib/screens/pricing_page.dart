import 'package:flutter/material.dart';
import 'package:my_app/components/custom_bottom_navbar.dart';
import 'package:my_app/components/custom_navbar.dart';
import 'package:my_app/screens/payment_page.dart';

class PricingPage extends StatelessWidget {
  const PricingPage({super.key});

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
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(16),
              decoration: const BoxDecoration(
                color: Color(0xFFF5F7EB), // light green background
              ),
              child: Column(
                children: [
                  const SizedBox(height: 25),
                  const Text(
                    "Choose Your Monthly Laundry Plan",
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
                    "Flexible monthly plans tailored to your laundry needs. Pick the perfect one for you!",
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      InkWell(
                        onTap: () {},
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
                            "Monthly",
                            style: TextStyle(fontSize: 12, color: Colors.white),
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
                          child: const Text(
                            "Yearly",
                            style: TextStyle(fontSize: 12, color: Colors.black),
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  // 🧺 Pricing Plans
                  SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: const EdgeInsets.symmetric(horizontal: 12),
                    child: Row(
                      children: [
                        // Left Plan
                        _buildPlanCard(
                          title: "Basic Plan",
                          price: "₹199/mo",
                          features: [
                            "Wash & Fold (5kg limit)",
                            "2-Day Delivery",
                            "Basic Stain Removal",
                            "No Subscription Perks",
                          ],
                        ),
                        const SizedBox(width: 16),

                        // Center Premium Plan
                        Container(
                          width: 256,
                          padding: const EdgeInsets.all(13),
                          decoration: BoxDecoration(
                            color: Colors.white,
                            borderRadius: BorderRadius.circular(4.92),
                            boxShadow: [
                              BoxShadow(
                                color: Colors.black.withOpacity(0.25),
                                offset: const Offset(0, 1.64),
                                blurRadius: 1.64,
                              ),
                            ],
                          ),
                          child: Column(
                            children: [
                              const Text(
                                "Premium Plan",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'Roboto',
                                  fontWeight: FontWeight.w700,
                                  fontSize: 34.88,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                "₹499/mo",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: 'Roboto',
                                  fontWeight: FontWeight.w700,
                                  fontSize: 32.2,
                                  height: 1.3,
                                ),
                              ),
                              const SizedBox(height: 10),
                              const _PlanFeature(
                                "Wash, Fold & Iron (Unlimited)",
                                horizontalPadding: 50,
                              ),
                              const _PlanFeature(
                                "Same-Day Delivery",
                                horizontalPadding: 50,
                              ),
                              const _PlanFeature(
                                "Advanced Stain Removal",
                                horizontalPadding: 50,
                              ),
                              const _PlanFeature(
                                "Free Pickup & Delivery",
                                horizontalPadding: 50,
                              ),
                              const SizedBox(height: 12),

                              Container(
                                width: 150,
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 20,
                                ),
                                padding: const EdgeInsets.symmetric(
                                  vertical: 6,
                                ),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: const Color(0xFF1F3C5F),
                                  borderRadius: BorderRadius.circular(4),
                                  border: Border.all(
                                    color: Colors.black,
                                    width: 0.41,
                                  ),
                                ),
                                child: const Text(
                                  "Get started",
                                  style: TextStyle(
                                    fontSize: 6.56,
                                    color: Colors.white,
                                    fontFamily: 'Roboto',
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 16),

                        // Right Plan
                        _buildPlanCard(
                          title: "Elite Plan",
                          price: "₹999/mo",
                          features: [
                            "All Premium Services  ",
                            "Customized Laundry Care",
                            "Dedicated Account Manager",
                            "Additional Discounts on Add-ons",
                            "Priority Service",
                          ],
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
            Column(
              children: [
                const SizedBox(height: 25),
                const Text(
                  "Experience the Power of  FreshFold!",
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontWeight: FontWeight.w700,
                    fontSize: 24,
                    height: 1.3,
                    // color: Color(0xFF1F3C5F),
                    color: Colors.black,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  "Enjoy a month of hassle-free laundry with FreshFold. Try any plan for FREE and discover the convenience you deserve!",
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 14, color: Colors.black87),
                ),
                const SizedBox(height: 16),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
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
                        child: const Text(
                          "Try Yourself",
                          style: TextStyle(fontSize: 12, color: Colors.black),
                        ),
                      ),
                    ),
                    const SizedBox(width: 8),

                    InkWell(
                      onTap: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => PaymentPage(),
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
                              "Get started",
                              style: TextStyle(
                                fontSize: 12,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(width: 6), // spacing between text and icon
                            Icon(
                              Icons.north_east, // or Icons.chevron_right
                              size: 14,
                              color: Colors.white,
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 24),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // 🔹 Left and Right Cards Reusable
  Widget _buildPlanCard({
    required String title,
    required String price,
    required List<String> features,
  }) {
    return Container(
      width: 169,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(3.67),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.25),
            blurRadius: 1.22,
            offset: const Offset(0, 1.22),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              fontFamily: 'Roboto',
            ),
          ),
          const SizedBox(height: 6),
          Text(
            price,
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.w700,
              fontFamily: 'Roboto',
            ),
          ),
          const SizedBox(height: 10),
          for (final feature in features) _PlanFeature(feature),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 4),
            decoration: BoxDecoration(
              color: const Color(0xFF1F3C5F),
              borderRadius: BorderRadius.circular(2),
              border: Border.all(color: Colors.black, width: 0.31),
            ),
            child: const Text(
              "Get started",
              style: TextStyle(
                fontSize: 6.56,
                fontFamily: 'Roboto',
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _PlanFeature extends StatelessWidget {
  final String text;
  final double horizontalPadding;

  const _PlanFeature(this.text, {this.horizontalPadding = 30});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 2),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(width: horizontalPadding), // ⬅ dynamic padding
          const Icon(Icons.check, size: 10),
          const SizedBox(width: 6),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(fontSize: 6.56, fontFamily: 'Roboto'),
            ),
          ),
        ],
      ),
    );
  }
}
