import 'package:flutter/material.dart';
import 'package:my_app/components/custom_navbar.dart';
import 'package:my_app/screens/home_page.dart';

String? selectedOption;

class ContactUs extends StatelessWidget {
  const ContactUs({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: CustomNavbar(),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              color: const Color(0xFFF5F7EB),
              padding: const EdgeInsets.all(16.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 50),
                  const Text(
                    "Get in Touch",
                    style: TextStyle(
                      fontFamily: 'Roboto',
                      fontWeight: FontWeight.w700,
                      fontSize: 24,
                      height: 1.3,
                      color: Color(0xFF1F3C5F),
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    "We're here to assist you with any inquiries.",
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.black,
                      fontWeight: FontWeight.w400,
                    ),
                  ),
                  const SizedBox(height: 20),
                  const Row(
                    children: [
                      Icon(Icons.email_outlined, size: 20),
                      SizedBox(width: 10),
                      Text(
                        "support@freshfold.com",
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Row(
                    children: [
                      Icon(Icons.phone, size: 20),
                      SizedBox(width: 8),
                      Text("+91 98765 43210", style: TextStyle(fontSize: 14)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  const Row(
                    children: [
                      Icon(Icons.location_on_outlined, size: 20),
                      SizedBox(width: 8),
                      Text(
                        "123 Sample St, Sydney NSW 2000 AU",
                        style: TextStyle(fontSize: 14),
                      ),
                    ],
                  ),
                  const SizedBox(height: 30),

                  // First + Last Name
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'First Name',
                              style: TextStyle(fontSize: 14),
                            ),
                            const SizedBox(height: 6),
                            TextFormField(
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                                hintText: 'Enter first name',
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 16),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Last Name',
                              style: TextStyle(fontSize: 14),
                            ),
                            const SizedBox(height: 6),
                            TextFormField(
                              decoration: const InputDecoration(
                                border: OutlineInputBorder(),
                                hintText: 'Enter last name',
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 16),

                  // Email
                  const Text('Email', style: TextStyle(fontSize: 14)),
                  const SizedBox(height: 6),
                  TextFormField(
                    decoration: const InputDecoration(
                      hintText: 'Enter your email',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.emailAddress,
                  ),
                  const SizedBox(height: 16),

                  // Phone Number
                  const Text('Phone Number', style: TextStyle(fontSize: 14)),
                  const SizedBox(height: 6),
                  TextFormField(
                    decoration: const InputDecoration(
                      hintText: 'Enter phone number',
                      border: OutlineInputBorder(),
                    ),
                    keyboardType: TextInputType.phone,
                  ),
                  const SizedBox(height: 16),

                  // Dropdown
                  const Text('Select a Topic', style: TextStyle(fontSize: 14)),
                  const SizedBox(height: 6),
                  DropdownButtonFormField<String>(
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      hintText: 'Choose a topic',
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'general',
                        child: Text('General Inquiry'),
                      ),
                      DropdownMenuItem(
                        value: 'support',
                        child: Text('Support'),
                      ),
                      DropdownMenuItem(
                        value: 'feedback',
                        child: Text('Feedback'),
                      ),
                    ],
                    onChanged: (value) {},
                  ),
                  const SizedBox(height: 20),

                  // Radio Options
                  const Text(
                    'How can we help you?',
                    style: TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 12),
                  Column(
                    children: List.generate(3, (rowIndex) {
                      final List<Map<String, String>> helpOptions = [
                        {'value': 'option1', 'label': 'General Inquiry'},
                        {'value': 'option2', 'label': 'Technical Support'},
                        {'value': 'option3', 'label': 'Billing Question'},
                        {'value': 'option4', 'label': 'Feedback Request'},
                        {'value': 'option5', 'label': 'Other Inquiry'},
                        {'value': 'option6', 'label': 'Other'},
                      ];
                      final index1 = rowIndex * 2;
                      final index2 = index1 + 1;
                      return Row(
                        children: [
                          Expanded(
                            child: Row(
                              children: [
                                Radio<String>(
                                  value: helpOptions[index1]['value']!,
                                  groupValue: selectedOption,
                                  onChanged: (value) {},
                                  visualDensity: VisualDensity.compact,
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                Flexible(
                                  child: Text(
                                    helpOptions[index1]['label']!,
                                    style: TextStyle(fontSize: 13),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Row(
                              children: [
                                Radio<String>(
                                  value: helpOptions[index2]['value']!,
                                  groupValue: selectedOption,
                                  onChanged: (value) {},
                                  visualDensity: VisualDensity.compact,
                                  materialTapTargetSize:
                                      MaterialTapTargetSize.shrinkWrap,
                                ),
                                Flexible(
                                  child: Text(
                                    helpOptions[index2]['label']!,
                                    style: TextStyle(fontSize: 13),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }),
                  ),
                  const SizedBox(height: 20),

                  // Message Box
                  const Text("Message", style: TextStyle(fontSize: 14)),
                  const SizedBox(height: 8),

                  TextField(
                    minLines: 5,
                    maxLines: null,
                    keyboardType: TextInputType.multiline,
                    decoration: const InputDecoration(
                      hintText: "Write your message here...",
                      hintStyle: TextStyle(fontSize: 13),
                      border: OutlineInputBorder(),
                      focusedBorder: OutlineInputBorder(),
                      contentPadding: EdgeInsets.all(12),
                      filled: true,
                      fillColor: Colors.white,
                    ),
                  ),

                  const SizedBox(height: 4),

                  // Checkbox
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Transform.translate(
                        offset: Offset(-4, -1), // slight left & upward shift
                        child: Checkbox(
                          value: false,
                          onChanged: (_) {},
                          visualDensity: VisualDensity.compact,
                          materialTapTargetSize:
                              MaterialTapTargetSize.shrinkWrap,
                        ),
                      ),
                      const Text(
                        "I agree to Terms",
                        style: TextStyle(fontSize: 13),
                      ),
                    ],
                  ),

                  const SizedBox(height: 20),
                  Container(
                    padding: const EdgeInsets.symmetric(
                      vertical: 10,
                      horizontal: 20,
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
                    child: const Text(
                      'Submit',
                      style: TextStyle(
                        fontSize: 12,
                        color: Colors.white,
                        fontFamily: 'Roboto',
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 30),

            // FAQ Heading
            LayoutBuilder(
              builder: (context, constraints) {
                double width = constraints.maxWidth;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16),
                  child: Center(
                    child: SizedBox(
                      width: width > 600 ? 600 : double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: const [
                          Text(
                            'FAQs',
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
                            'Explore our frequently asked questions to find quick solutions to your queries.',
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

            const SizedBox(height: 24),

            // FAQ Accordion
            FAQAccordion(), // make sure this widget is defined
            const SizedBox(height: 20),
            // 🌿 Freshfold Footer Section
            Container(
              color: const Color(0xFFF5F7EB),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Logo Row
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 0,
                      vertical: 0,
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Image.asset(
                          'assets/LOGO.png', // ✅ Your logo path
                          width: 120, // 👈 Increase width
                          height: 80, // 👈 Increase height
                          fit: BoxFit.contain,
                        ),
                      ],
                    ),
                  ),

                  // Get in Touch
                  const Padding(
                    padding: EdgeInsets.only(left: 16, bottom: 8),
                    child: Text(
                      'Get in Touch',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  footerLink('Contact Us'),
                  footerLink('Support Center'),
                  footerLink('Help Desk'),
                  footerLink('FAQs'),
                  footerLink('Feedback Form'),

                  // Follow Us
                  const Padding(
                    padding: EdgeInsets.only(left: 16, top: 20, bottom: 8),
                    child: Text(
                      'Follow Us',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  footerLink('Instagram Page'),
                  footerLink('LinkedIn Profile'),
                  footerLink('YouTube Channel'),
                  footerLink('Community Forum'),
                  footerLink('Blog Posts'),

                  // Stay Updated
                  const Padding(
                    padding: EdgeInsets.only(left: 16, top: 20, bottom: 8),
                    child: Text(
                      'Stay Updated',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  footerLink('Email Alerts'),
                  footerLink('Newsletters'),
                  footerLink('Special Offers'),
                  footerLink('Contact Support'),
                  footerLink('Help Center'),

                  // Subscribe
                  const Padding(
                    padding: EdgeInsets.only(left: 16, top: 20, bottom: 8),
                    child: Text(
                      'Subscribe',
                      style: TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16),
                    child: Text(
                      'Sign up for our newsletter to receive the latest updates and offers.',
                      style: TextStyle(fontSize: 12),
                    ),
                  ),

                  // Email Field
                  Padding(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 10,
                    ),
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: 'Your Email Here',
                        border: OutlineInputBorder(),
                        contentPadding: EdgeInsets.symmetric(horizontal: 10),
                      ),
                    ),
                  ),

                  // Space between
                  const SizedBox(height: 8),

                  // Contact Button (Same size as input)
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    child: SizedBox(
                      height: 48, // 👈 Same height as TextField
                      width: double.infinity,
                      child: OutlinedButton(
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(
                            color: Color(0xFF7ED321), // Border color
                            width: 0.69,
                          ),
                          backgroundColor: Colors.transparent,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(3.11),
                          ),
                        ),
                        onPressed: () {
                          // Add your action here
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (context) => HomePage()),
                          );
                        },
                        child: const Text(
                          'Join',
                          style: TextStyle(
                            fontFamily: 'Roboto',
                            fontSize: 16,
                            fontWeight: FontWeight.w400,
                            height: 1.5,
                            color: Colors.black,
                          ),
                        ),
                      ),
                    ),
                  ),

                  const Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'By subscribing, you consent to our Privacy Policy and receive updates.',
                      style: TextStyle(fontSize: 11, color: Colors.black),
                    ),
                  ),
                  const SizedBox(height: 30),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Divider with spacing
                      const Divider(
                        thickness: 1,
                        color: Colors.grey,
                        indent: 16,
                        endIndent: 16,
                      ),

                      // 1️⃣ SOCIAL MEDIA ICONS ROW
                      Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 12,
                        ),
                        child: Row(
                          children: [
                            socialIcon('assets/Social Links.png'),
                            // socialIcon('assets/google.png'),
                            // socialIcon('assets/facebook.png'), // Twitter/X
                            // socialIcon('assets/facebook.png'),
                            // socialIcon('assets/facebook.png'),
                          ],
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.only(left: 16, top: 10),
                        child: Text(
                          'Privacy Policy',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            decoration: TextDecoration
                                .underline, // ✅ This gives underline like MS Word
                            decorationThickness:
                                1.5, // Optional: thickness of the underline
                            decorationColor:
                                Colors.black, // Optional: underline color
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.only(left: 16, top: 10),
                        child: Text(
                          'Terms of Service',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            decoration: TextDecoration.underline,
                            decorationThickness: 1.5,
                            decorationColor: Colors.black,
                          ),
                        ),
                      ),

                      Padding(
                        padding: const EdgeInsets.only(left: 16, top: 10),
                        child: Text(
                          'Cookie Settings',
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            decoration: TextDecoration.underline,
                            decorationThickness: 1.5,
                            decorationColor: Colors.black,
                          ),
                        ),
                      ),

                      // 4️⃣ COPYRIGHT
                      const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 20,
                        ),
                        child: Text(
                          '© 2024 FreshFold. All rights reserved.',
                          style: TextStyle(fontSize: 11, color: Colors.black),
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
    );
  }
}

Widget footerLink(String text) {
  return Padding(
    padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
    child: Text(
      text,
      style: const TextStyle(fontSize: 13, color: Colors.black87),
    ),
  );
}

Widget socialIcon(String path) {
  return Padding(
    padding: const EdgeInsets.only(right: 12),
    child: Image.asset(path, width: 150, height: 24),
  );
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
      'question': 'How to schedule pickup?',
      'answer':
          "You can schedule a pickup by logging into your account and selecting the 'Schedule Pickup' option. Choose your preferred date and time, and confirm your request. Our team will be notified and will arrive at the scheduled time.",
    },
    {
      'question': 'Estimated delivery time?',
      'answer':
          'The estimated delivery time typically ranges from 3 to 5 business days. This may vary based on your location and the service selected. You will receive a tracking link via email once your order has shipped.',
    },
    {
      'question': 'Update subscription plan?',
      'answer':
          "To update your subscription plan, log into your account and navigate to the 'Subscription' section. Here, you can select a new plan and confirm your changes. Any adjustments will take effect at the end of your current billing cycle.",
    },
    {
      'question': 'Payment options available?',
      'answer':
          'We accept various payment methods, including credit and debit cards, PayPal, and bank transfers. You can choose your preferred option during checkout. All transactions are secured for your peace of mind.',
    },
    {
      'question': 'Cancel my subscription?',
      'answer':
          "To cancel your subscription, log into your account and go to the 'Subscription' settings. Click on 'Cancel Subscription' and follow the prompts to confirm. You will receive a confirmation email once the cancellation is processed.",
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
                        "We're here to help you!",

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
