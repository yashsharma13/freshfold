import 'package:flutter/material.dart';
import 'package:my_app/components/custom_navbar.dart';
import 'package:fl_chart/fl_chart.dart';

class AdminDashboard extends StatelessWidget {
  const AdminDashboard({super.key});

  Widget buildStatCard({
    required String title,
    required String value,
    required String subtitle,
    required Color subtitleColor,
    required IconData icon,
    required Color iconColor,
    required IconData trendIcon,
  }) {
    return LayoutBuilder(
      builder: (context, constraints) {
        double cardWidth = constraints.maxWidth < 400
            ? constraints.maxWidth * 0.9
            : constraints.maxWidth < 900
            ? 400
            : 500;

        return Center(
          child: Container(
            width: cardWidth,
            height: 190,
            margin: const EdgeInsets.symmetric(vertical: 12),
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16.24),
              boxShadow: const [
                BoxShadow(
                  color: Color(0x1A000000),
                  blurRadius: 62.66,
                  offset: Offset(6.96, 6.96),
                ),
              ],
            ),
            child: Stack(
              children: [
                Positioned(
                  top: 20,
                  right: 20,
                  child: Icon(icon, color: iconColor, size: 24.75),
                ),
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 4),
                      Text(
                        title,
                        style: const TextStyle(
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w600,
                          fontSize: 18.56,
                          color: Colors.black54,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        value,
                        style: const TextStyle(
                          fontFamily: 'Nunito Sans',
                          fontWeight: FontWeight.w700,
                          fontSize: 32.49,
                          letterSpacing: 1.16,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Icon(trendIcon, color: subtitleColor, size: 20),
                          const SizedBox(width: 8),
                          Flexible(
                            child: RichText(
                              text: TextSpan(
                                children: [
                                  TextSpan(
                                    text: '${subtitle.split(' ')[0]} ',
                                    style: TextStyle(
                                      fontFamily: 'Nunito Sans',
                                      fontWeight: FontWeight.w600,
                                      fontSize: 18.56,
                                      color: subtitleColor,
                                    ),
                                  ),
                                  TextSpan(
                                    text: subtitle.substring(
                                      subtitle.indexOf(' ') + 1,
                                    ),
                                    style: const TextStyle(
                                      fontFamily: 'Nunito Sans',
                                      fontWeight: FontWeight.w600,
                                      fontSize: 18.56,
                                      color: Color(0xFF606060),
                                    ),
                                  ),
                                ],
                              ),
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
      },
    );
  }

  Widget buildSalesDetailsChartCard() {
    return Container(
      padding: const EdgeInsets.all(16),
      margin: const EdgeInsets.only(top: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: const [
          BoxShadow(color: Colors.black12, blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Expanded(
                child: Text(
                  "Sales Details",
                  style: TextStyle(
                    fontFamily: 'Roboto',
                    fontWeight: FontWeight.w700,
                    fontSize: 25,
                    color: Colors.black,
                  ),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 3, vertical: 0),
                decoration: BoxDecoration(
                  border: Border.all(color: const Color(0xFF7ED321)),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: DropdownButtonHideUnderline(
                  child: SizedBox(
                    height: 30,
                    child: DropdownButton<String>(
                      value: 'October',
                      isDense: true,
                      iconEnabledColor: Colors.black,
                      dropdownColor: Colors.white,
                      style: const TextStyle(fontSize: 12, color: Colors.black),
                      items: ['October', 'September', 'August']
                          .map(
                            (e) => DropdownMenuItem(value: e, child: Text(e)),
                          )
                          .toList(),
                      onChanged: (value) {},
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 190,
            child: LineChart(
              LineChartData(
                backgroundColor: Colors.white,
                minY: 0,
                maxY: 100,
                titlesData: FlTitlesData(
                  leftTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 20,
                      getTitlesWidget: (value, meta) => Text(
                        '${value.toInt()}%',
                        style: const TextStyle(
                          fontSize: 6,
                          fontWeight: FontWeight.w600,
                          color: Colors.black,
                        ),
                      ),
                      reservedSize: 28,
                    ),
                  ),
                  bottomTitles: AxisTitles(
                    sideTitles: SideTitles(
                      showTitles: true,
                      interval: 5,
                      getTitlesWidget: (value, meta) => Text(
                        '${value.toInt()}k',
                        style: const TextStyle(fontSize: 10),
                      ),
                    ),
                  ),
                  topTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                  rightTitles: AxisTitles(
                    sideTitles: SideTitles(showTitles: false),
                  ),
                ),
                gridData: FlGridData(show: false),
                borderData: FlBorderData(show: false),
                lineBarsData: [
                  LineChartBarData(
                    isCurved: false,
                    color: const Color(0xFF1F3C5F),
                    barWidth: 2.5,
                    dotData: FlDotData(
                      show: true,
                      getDotPainter: (spot, percent, barData, index) =>
                          FlDotCirclePainter(
                            radius: 3,
                            color: const Color(0xFF1F3C5F),
                            strokeWidth: 0,
                          ),
                    ),
                    belowBarData: BarAreaData(
                      show: true,
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          const Color.fromRGBO(67, 121, 238, 0.16),
                          const Color.fromRGBO(255, 255, 255, 0.176942),
                        ],
                      ),
                    ),
                    spots: const [
                      FlSpot(5, 20),
                      FlSpot(10, 40),
                      FlSpot(15, 60),
                      FlSpot(20, 80),
                      FlSpot(25, 60),
                      FlSpot(30, 55),
                      FlSpot(35, 40),
                      FlSpot(40, 70),
                      FlSpot(45, 90),
                      FlSpot(50, 80),
                      FlSpot(55, 60),
                      FlSpot(60, 100),
                    ],
                  ),
                ],
                lineTouchData: LineTouchData(
                  touchTooltipData: LineTouchTooltipData(
                    tooltipBorderRadius: BorderRadius.circular(8),
                    tooltipPadding: const EdgeInsets.all(8),
                    tooltipMargin: 8,
                    fitInsideHorizontally: true,
                    fitInsideVertically: true,
                    getTooltipItems: (touchedSpots) {
                      return touchedSpots.map((spot) {
                        return LineTooltipItem(
                          '₹${(spot.y * 1000).toStringAsFixed(2)}',
                          const TextStyle(
                            color: Colors.black,
                            fontWeight: FontWeight.bold,
                            fontSize: 12,
                          ),
                        );
                      }).toList();
                    },
                  ),
                  handleBuiltInTouches: true,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget buildDealsDetailsCard() {
    return LayoutBuilder(
      builder: (context, constraints) {
        return ConstrainedBox(
          constraints: BoxConstraints(minWidth: constraints.maxWidth),
          child: Container(
            margin: const EdgeInsets.only(top: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(12),
              boxShadow: const [
                BoxShadow(
                  color: Colors.black12,
                  blurRadius: 8,
                  offset: Offset(0, 2),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Header Row with Responsive Dropdown on Right
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        "Deals Details",
                        style: TextStyle(
                          fontFamily: 'Roboto',
                          fontWeight: FontWeight.w700,
                          fontSize: 25,
                          color: Colors.black,
                        ),
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    const SizedBox(width: 8), // optional spacing
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 3,
                        vertical: 0,
                      ),
                      decoration: BoxDecoration(
                        border: Border.all(color: const Color(0xFF7ED321)),
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: DropdownButtonHideUnderline(
                        child: SizedBox(
                          height: 30,
                          child: DropdownButton<String>(
                            value: 'October',
                            isDense: true,
                            iconEnabledColor: Colors.black,
                            dropdownColor: Colors.white,
                            style: const TextStyle(
                              fontSize: 12,
                              color: Colors.black,
                            ),
                            items: ['October', 'September', 'August']
                                .map(
                                  (e) => DropdownMenuItem(
                                    value: e,
                                    child: Text(e),
                                  ),
                                )
                                .toList(),
                            onChanged: (value) {},
                          ),
                        ),
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 16),

                // Scrollable Table Section
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: ConstrainedBox(
                    constraints: BoxConstraints(minWidth: constraints.maxWidth),
                    child: Column(
                      // crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        // Table Header
                        Container(
                          padding: const EdgeInsets.symmetric(vertical: 9),
                          decoration: BoxDecoration(
                            color: const Color(0xFF7ED321),
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Row(
                            children: const [
                              SizedBox(width: 12),
                              SizedBox(
                                width: 100,
                                child: Center(
                                  child: Text(
                                    "Service Name",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 150,
                                child: Center(
                                  child: Text(
                                    "Location",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 160,
                                child: Center(
                                  child: Text(
                                    "Date - Time",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 60,
                                child: Center(
                                  child: Text(
                                    "Piece",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 80,
                                child: Center(
                                  child: Text(
                                    "Amount",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(
                                width: 80,
                                child: Center(
                                  child: Text(
                                    "Status",
                                    style: TextStyle(
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 12),

                        // Rows
                        buildDealRow(
                          "Dry Cleaning",
                          "6096 Marjolaine Landing",
                          "12.09.2019 - 12.53 PM",
                          "423",
                          "₹5000",
                          "Delivered",
                          Colors.green,
                          'assets/img16.jpg',
                        ),
                        buildDealRow(
                          "Wash & Fold",
                          "6096 Marjolaine Landing",
                          "12.09.2019 - 12.53 PM",
                          "423",
                          "₹5000",
                          "Pending",
                          Colors.orange,
                          'assets/img17.jpg',
                        ),
                        buildDealRow(
                          "Ironing",
                          "6096 Marjolaine Landing",
                          "12.09.2019 - 12.53 PM",
                          "423",
                          "₹5000",
                          "Pending",
                          Colors.orange,
                          'assets/img18.jpg',
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }

  // Widget buildDealRow(
  //   String service,
  //   String location,
  //   String dateTime,
  //   String piece,
  //   String amount,
  //   String status,
  //   Color statusColor,
  //   String imagePath,
  // ) {
  //   return Column(
  //     children: [
  //       Padding(
  //         padding: const EdgeInsets.symmetric(vertical: 8),
  //         child: Row(
  //           children: [
  //             const SizedBox(width: 12),
  //             SizedBox(
  //               width: 100,
  //               child: Row(
  //                 mainAxisAlignment: MainAxisAlignment.center,
  //                 children: [
  //                   Container(
  //                     width: 12.56,
  //                     height: 12.56,
  //                     decoration: BoxDecoration(
  //                       shape: BoxShape.circle,
  //                       image: DecorationImage(
  //                         image: AssetImage(imagePath),
  //                         fit: BoxFit.cover,
  //                       ),
  //                       boxShadow: [
  //                         BoxShadow(
  //                           color: Colors.black.withOpacity(0.21),
  //                           blurRadius: 1.4,
  //                           offset: const Offset(0, 1.4),
  //                         ),
  //                       ],
  //                     ),
  //                   ),
  //                   const SizedBox(width: 6),
  //                   Flexible(
  //                     child: Text(
  //                       service,
  //                       textAlign: TextAlign.center,
  //                       style: const TextStyle(
  //                         color: Color(0xFF606060),
  //                         fontWeight: FontWeight.w600,
  //                       ),
  //                     ),
  //                   ),
  //                 ],
  //               ),
  //             ),
  //             SizedBox(
  //               width: 150,
  //               child: Text(
  //                 location,
  //                 textAlign: TextAlign.center,
  //                 style: const TextStyle(
  //                   color: Color(0xFF606060),
  //                   fontWeight: FontWeight.w600,
  //                 ),
  //               ),
  //             ),
  //             SizedBox(
  //               width: 160,
  //               child: Text(
  //                 dateTime,
  //                 textAlign: TextAlign.center,
  //                 style: const TextStyle(
  //                   color: Color(0xFF606060),
  //                   fontWeight: FontWeight.w600,
  //                 ),
  //               ),
  //             ),
  //             SizedBox(
  //               width: 60,
  //               child: Text(
  //                 piece,
  //                 textAlign: TextAlign.center,
  //                 style: const TextStyle(
  //                   color: Color(0xFF606060),
  //                   fontWeight: FontWeight.w600,
  //                 ),
  //               ),
  //             ),
  //             SizedBox(
  //               width: 80,
  //               child: Text(
  //                 amount,
  //                 textAlign: TextAlign.center,
  //                 style: const TextStyle(
  //                   color: Color(0xFF606060),
  //                   fontWeight: FontWeight.w600,
  //                 ),
  //               ),
  //             ),
  //             SizedBox(
  //               width: 80,
  //               child: Container(
  //                 padding: const EdgeInsets.symmetric(
  //                   vertical: 4,
  //                   horizontal: 8,
  //                 ),
  //                 decoration: BoxDecoration(
  //                   color: statusColor,
  //                   borderRadius: BorderRadius.circular(6),
  //                 ),
  //                 child: Text(
  //                   status,
  //                   textAlign: TextAlign.center,
  //                   style: const TextStyle(
  //                     color: Colors.white,
  //                     fontWeight: FontWeight.w600,
  //                   ),
  //                 ),
  //               ),
  //             ),
  //           ],
  //         ),
  //       ),
  //       const Divider(color: Colors.black, thickness: 1.2, height: 16),
  //     ],
  //   );
  // }
  Widget buildDealRow(
    String service,
    String location,
    String dateTime,
    String piece,
    String amount,
    String status,
    Color statusColor,
    String imagePath,
  ) {
    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            children: [
              const SizedBox(width: 12),
              SizedBox(
                width: 100,
                child: Row(
                  // mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: 12.56,
                      height: 15,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        image: DecorationImage(
                          image: AssetImage(imagePath),
                          fit: BoxFit.cover,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withAlpha(51),
                            blurRadius: 1.4,
                            offset: const Offset(0, 1.4),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 6),
                    Flexible(
                      child: Text(
                        service,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFF606060),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: 150,
                child: Text(
                  location,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF606060),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(
                width: 160,
                child: Text(
                  dateTime,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF606060),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(
                width: 60,
                child: Text(
                  piece,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF606060),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(
                width: 80,
                child: Text(
                  amount,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: Color(0xFF606060),
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              SizedBox(
                width: 80,
                child: Container(
                  padding: const EdgeInsets.symmetric(
                    vertical: 4,
                    horizontal: 8,
                  ),
                  decoration: BoxDecoration(
                    color: statusColor,
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    status,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        Container(
          width: 600,
          height: 0.35,
          margin: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            border: Border.all(color: const Color(0xFF979797), width: 0.14),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomNavbar(),
      backgroundColor: Colors.white,
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(14),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Dashboard',
              style: TextStyle(fontWeight: FontWeight.w700, fontSize: 20),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  const SizedBox(height: 16),
                  buildStatCard(
                    title: 'Total User',
                    value: '40,689',
                    subtitle: '8.5% Up from yesterday',
                    subtitleColor: const Color(0xFF00B69B),
                    icon: Icons.people_alt_rounded,
                    iconColor: const Color(0xFF8280FF),
                    trendIcon: Icons.trending_up,
                  ),
                  buildStatCard(
                    title: 'Total Order',
                    value: '10,293',
                    subtitle: '1.3% Up from past week',
                    subtitleColor: const Color(0xFF00B69B),
                    icon: Icons.inventory_2_rounded,
                    iconColor: const Color(0xFFFEC53D),
                    trendIcon: Icons.trending_up,
                  ),
                  buildStatCard(
                    title: 'Total Sales',
                    value: '\$89,000',
                    subtitle: '4.3% Down from yesterday',
                    subtitleColor: Colors.red,
                    icon: Icons.show_chart,
                    iconColor: const Color(0xFF4AD991),
                    trendIcon: Icons.trending_down,
                  ),
                  buildStatCard(
                    title: 'Total Pending',
                    value: '2040',
                    subtitle: '1.8% Up from yesterday',
                    subtitleColor: const Color(0xFF00B69B),
                    icon: Icons.pending_actions,
                    iconColor: const Color(0xFFFF9066),
                    trendIcon: Icons.trending_up,
                  ),
                  const SizedBox(height: 16),
                  buildSalesDetailsChartCard(),
                  const SizedBox(height: 24),
                  buildDealsDetailsCard(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
