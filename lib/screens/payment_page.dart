import 'package:flutter/material.dart';
import 'package:my_app/components/custom_bottom_navbar.dart';
import 'package:my_app/components/custom_navbar.dart';
import 'package:my_app/screens/order_tracking_page.dart';
import 'package:my_app/screens/pricing_page.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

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
              color: const Color(0xFFF5F7EB), // Light grey background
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
                    const SizedBox(width: 4), // 👈 Tight spacing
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
            // Rest of the content WITH padding
            Container(
              width: double.infinity,
              // padding: const EdgeInsets.all(50),
              padding: const EdgeInsets.fromLTRB(40, 0, 40, 0),

              decoration: const BoxDecoration(color: Color(0xFFF5F7EB)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Center(
                    child: Text(
                      "Secure Your FreshFold Plan",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Roboto',
                        fontWeight: FontWeight.w700,
                        fontSize: 24,
                        height: 1.3,
                        color: Color(0xFF1F3C5F),
                      ),
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Center(
                    child: Text(
                      "Review your selection and proceed with secure payment.",
                      textAlign: TextAlign.center,
                      style: TextStyle(fontSize: 14, color: Colors.black87),
                    ),
                  ),
                  const SizedBox(height: 16),

                  const Text(
                    "Payment Method",
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w600,
                      fontSize: 18.11,
                      color: Colors.black,
                    ),
                  ),
                  const SizedBox(height: 8),

                  const Text(
                    "Add a new payment method to your account.",
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.w400,
                      fontSize: 11.32,
                      height: 1.4,
                      color: Colors.black87,
                    ),
                  ),
                  const SizedBox(height: 20),

                  Row(
                    children: [
                      Expanded(
                        child: _paymentOption("Card", Icons.credit_card, true),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _paymentOption(
                          "Paypal",
                          Icons.account_balance_wallet,
                          false,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Expanded(
                        child: _paymentOption("Apple", Icons.apple, false),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),

                  const Text(
                    "Name",
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.bold,
                      fontSize: 15.79,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _containerField("First Last"),
                  const SizedBox(height: 24),

                  const Text(
                    "Debit Card",
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.bold,
                      fontSize: 15.79,
                    ),
                  ),
                  const SizedBox(height: 10),

                  _containerFieldWithRow(
                    leading: "assets/mastercard.jpg",
                    title: "Axim Bank",
                    lastDigits: "4578",
                    isSelected: true,
                  ),
                  const SizedBox(height: 8),
                  _containerFieldWithRow(
                    leading: "assets/visa_logo.png",
                    title: "HDFC Bank",
                    lastDigits: "4521",
                    isSelected: false,
                  ),
                  const SizedBox(height: 8),
                  _containerFieldWithIcon(
                    icon: Icons.add_circle_outline,
                    text: "Add New Cards",
                    onTap: () {},
                  ),

                  const SizedBox(height: 16),
                  const Text(
                    "Card number",
                    style: TextStyle(
                      fontFamily: 'Inter',
                      fontWeight: FontWeight.bold,
                      fontSize: 15.79,
                    ),
                  ),
                  const SizedBox(height: 8),
                  _containerField("XXXX XXXX XXXX 1234"),
                  const SizedBox(height: 16),

                  Row(
                    children: [
                      Expanded(child: _dropdownField("Expires")),
                      const SizedBox(width: 8),
                      Expanded(child: _dropdownField("Year")),
                      const SizedBox(width: 8),
                      Expanded(child: _dropdownField("CVC")),
                    ],
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Checkbox(value: false, onChanged: (_) {}),
                      const Text("Save card details"),
                    ],
                  ),
                  const SizedBox(height: 16),
                  _containerFieldWithIcon(
                    icon: Icons.add_circle_outline,
                    text: "Add New Cards",
                    onTap: () {},
                  ),
                  const SizedBox(height: 20),
                  GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => OrderTrackingPage(),
                        ),
                      );
                    },
                    child: Container(
                      width: double.infinity,
                      padding: const EdgeInsets.symmetric(vertical: 10),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: const Color(0xFF1F3C5F),
                        borderRadius: BorderRadius.circular(4),
                        border: Border.all(color: Colors.black, width: 0.41),
                      ),
                      child: const Text(
                        "Pay",
                        style: TextStyle(
                          fontSize: 10,
                          color: Colors.white,
                          fontFamily: 'Roboto',
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),
                  const Text(
                    "Your personal data will be used to process your order, support your experience throughout this website, and for other purposes described in our privacy policy.",
                    style: TextStyle(fontSize: 12),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 24),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  static Widget _paymentOption(String label, IconData icon, bool isSelected) {
    return Container(
      height: 72,
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        border: Border.all(
          color: isSelected ? Colors.black : const Color(0xFF848484),
          width: isSelected ? 1.8 : 0.66,
        ),
        borderRadius: BorderRadius.circular(6.6),
        boxShadow: const [
          BoxShadow(
            color: Color(0x40000000),
            offset: Offset(0, 2.64),
            blurRadius: 2.64,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 18),
          const SizedBox(height: 4),
          Text(
            label,
            style: const TextStyle(fontFamily: 'Inter', fontSize: 13),
          ),
        ],
      ),
    );
  }

  static Widget _containerField(String placeholder) {
    return Container(
      height: 40,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6.61),
        border: Border.all(color: const Color(0xFFD3D3D3), width: 0.9),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, 1),
            blurRadius: 2,
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10.79),
      alignment: Alignment.centerLeft,
      child: Text(
        placeholder,
        style: const TextStyle(
          fontFamily: 'Inter',
          fontWeight: FontWeight.w400,
          fontSize: 11.05,
          color: Color(0xFF696969),
        ),
      ),
    );
  }

  static Widget _dropdownField(String label) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            fontFamily: 'Inter',
            fontWeight: FontWeight.bold,
            fontSize: 15.79,
          ),
        ),
        const SizedBox(height: 8),
        _containerField(label),
      ],
    );
  }

  static Widget _containerFieldWithRow({
    required String leading,
    required String title,
    required String lastDigits,
    required bool isSelected,
  }) {
    return Container(
      height: 48,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(6.61),
        border: Border.all(color: const Color(0xFFD3D3D3), width: 0.9),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            offset: const Offset(0, 1),
            blurRadius: 2,
          ),
        ],
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10.79),
      child: Row(
        children: [
          Image.asset(leading, width: 28),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              "$title **** **** $lastDigits",
              style: const TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 11.05,
                color: Color(0xFF696969),
              ),
            ),
          ),
          Icon(
            isSelected ? Icons.radio_button_checked : Icons.radio_button_off,
            color: isSelected ? Colors.blue : Colors.grey,
            size: 16,
          ),
        ],
      ),
    );
  }

  static Widget _containerFieldWithIcon({
    required IconData icon,
    required String text,
    required VoidCallback onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: 40,
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(6.61),
          border: Border.all(color: const Color(0xFFD3D3D3), width: 0.9),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.05),
              offset: const Offset(0, 1),
              blurRadius: 2,
            ),
          ],
        ),
        padding: const EdgeInsets.symmetric(horizontal: 10.79),
        alignment: Alignment.centerLeft,
        child: Row(
          children: [
            Icon(icon, size: 18, color: Colors.grey),
            const SizedBox(width: 8),
            Text(
              text,
              style: const TextStyle(
                fontFamily: 'Inter',
                fontWeight: FontWeight.w400,
                fontSize: 11.05,
                color: Color(0xFF696969),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
