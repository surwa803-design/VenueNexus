
import 'package:flutter/material.dart';

// ================= COLORS =================

const Color burgundy = Color(0xFF651C32);
const Color darkBurgundy = Color(0xFF58182C);
const Color champagne = Color(0xFFD4AF70);
const Color backgroundColor = Color(0xFFFAF7F2);
const Color cardColor = Colors.white;
const Color textColor = Color(0xFF292929);
const Color greyColor = Color(0xFF8B8585);

class AdminDashboard extends StatefulWidget {
  const AdminDashboard({super.key});

  @override
  State<AdminDashboard> createState() => _AdminDashboardState();
}

class _AdminDashboardState extends State<AdminDashboard> {

  int selectedIndex = 0;

  final List<Map<String, dynamic>> menuItems = [
    {'title': 'Dashboard', 'icon': Icons.home_outlined},
    {'title': 'Hall Information', 'icon': Icons.location_city_outlined},
    {'title': 'Bookings', 'icon': Icons.receipt_long_outlined},
    {'title': 'Calendar', 'icon': Icons.calendar_month_outlined},
    {'title': 'Packages & Menus', 'icon': Icons.inventory_2_outlined},
    {'title': 'Customers', 'icon': Icons.people_outline},
    {'title': 'Payments', 'icon': Icons.credit_card_outlined},
    {'title': 'Task Management', 'icon': Icons.assignment_turned_in_outlined},
    {'title': 'AI Management Assistant', 'icon': Icons.mic_none},
    {'title': 'AI Predictions', 'icon': Icons.auto_awesome_outlined},
    {'title': 'Reports', 'icon': Icons.bar_chart},
    {'title': 'Notifications', 'icon': Icons.notifications_none},
    {'title': 'Settings', 'icon': Icons.settings_outlined},
    {'title': 'Logout', 'icon': Icons.logout},
  ];

  @override
  Widget build(BuildContext context) {

    return LayoutBuilder(
      builder: (context, constraints) {

        bool isDesktop = constraints.maxWidth >= 900;

        return Scaffold(
          backgroundColor: backgroundColor,

          drawer: isDesktop
              ? null
              : Drawer(
                  backgroundColor: burgundy,
                  child: SafeArea(
                    child: _buildSidebar(),
                  ),
                ),

          body: Row(
            children: [

              // DESKTOP SIDEBAR
              if (isDesktop)
                SizedBox(
                  width: 184,
                  child: _buildSidebar(),
                ),

              // MAIN DASHBOARD
              Expanded(
                child: Column(
                  children: [

                    _buildTopBar(isDesktop),

                    Expanded(
                      child: selectedIndex == 0
                          ? _buildDashboardContent(isDesktop)
                          : _buildOtherPage(),
                    ),

                  ],
                ),
              ),

            ],
          ),
        );
      },
    );
  }

  // ================= SIDEBAR =================

  Widget _buildSidebar() {

    return Container(
      color: burgundy,

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Padding(
            padding: EdgeInsets.fromLTRB(20, 25, 10, 4),
            child: Text(
              'VenueNexus',
              style: TextStyle(
                fontSize: 23,
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontFamily: 'Times New Roman',
              ),
            ),
          ),

          const Padding(
            padding: EdgeInsets.only(left: 21),
            child: Text(
              'HALL MANAGEMENT',
              style: TextStyle(
                fontSize: 8,
                letterSpacing: 1,
                color: champagne,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          const SizedBox(height: 28),

          const Padding(
            padding: EdgeInsets.only(left: 22, bottom: 12),
            child: Text(
              'THE GRAND MARQUEE',
              style: TextStyle(
                fontSize: 9,
                color: champagne,
                letterSpacing: 0.5,
              ),
            ),
          ),

          Expanded(
            child: ListView.builder(
              padding: EdgeInsets.zero,
              itemCount: menuItems.length,
              itemBuilder: (context, index) {

                bool selected = selectedIndex == index;

                return InkWell(
                  onTap: () {

                    setState(() {
                      selectedIndex = index;
                    });

                    if (Scaffold.of(context).isDrawerOpen) {
                      Navigator.pop(context);
                    }
                  },

                  child: Container(
                    height: 43,

                    decoration: BoxDecoration(
                      color: selected
                          ? const Color(0xFF713044)
                          : Colors.transparent,

                      border: selected
                          ? const Border(
                              left: BorderSide(
                                color: champagne,
                                width: 3,
                              ),
                            )
                          : null,
                    ),

                    padding: const EdgeInsets.symmetric(
                      horizontal: 20,
                    ),

                    child: Row(
                      children: [

                        Icon(
                          menuItems[index]['icon'],
                          size: 16,
                          color: selected
                              ? champagne
                              : const Color(0xFFE7D8D8),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Text(
                            menuItems[index]['title'],
                            style: TextStyle(
                              fontSize: 10,
                              color: selected
                                  ? champagne
                                  : Colors.white,
                              fontWeight: selected
                                  ? FontWeight.w600
                                  : FontWeight.normal,
                            ),
                          ),
                        ),

                      ],
                    ),
                  ),
                );
              },
            ),
          ),

          // LANGUAGE ASSISTANT BOX

          Container(
            margin: const EdgeInsets.all(14),
            padding: const EdgeInsets.all(11),

            decoration: BoxDecoration(
              color: const Color(0xFF713044),
              borderRadius: BorderRadius.circular(10),
            ),

            child: const Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  'Your hall. Your language.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  'Ask in Urdu, Punjabi,\nRoman Urdu or English.',
                  style: TextStyle(
                    color: Color(0xFFE8D9DD),
                    fontSize: 9,
                    height: 1.5,
                  ),
                ),

                SizedBox(height: 10),

                Text(
                  'Open voice assistant →',
                  style: TextStyle(
                    color: champagne,
                    fontSize: 9,
                  ),
                ),

              ],
            ),
          ),

          const Padding(
            padding: EdgeInsets.only(
              left: 20,
              bottom: 20,
            ),
            child: Text(
              'Desktop app · v1.0',
              style: TextStyle(
                color: Color(0xFFD8BEC5),
                fontSize: 9,
              ),
            ),
          ),

        ],
      ),
    );
  }

  // ================= TOP BAR =================

  Widget _buildTopBar(bool isDesktop) {

    return Container(
      height: 62,
      color: Colors.white,

      padding: const EdgeInsets.symmetric(horizontal: 20),

      child: Row(
        children: [

          if (!isDesktop)
            Builder(
              builder: (context) => IconButton(
                icon: const Icon(Icons.menu, color: burgundy),
                onPressed: () {
                  Scaffold.of(context).openDrawer();
                },
              ),
            ),

          const Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  'The Grand Marquee',
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: textColor,
                  ),
                ),

                SizedBox(height: 3),

                Text(
                  'Lahore · Owner workspace',
                  style: TextStyle(
                    fontSize: 9,
                    color: greyColor,
                  ),
                ),

              ],
            ),
          ),

          if (isDesktop) ...[

            const Icon(
              Icons.circle,
              color: Color(0xFF477C5B),
              size: 7,
            ),

            const SizedBox(width: 5),

            const Text(
              'Connected',
              style: TextStyle(
                fontSize: 9,
                color: Color(0xFF477C5B),
              ),
            ),

            const SizedBox(width: 35),

            const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [

                Text(
                  'Last sync 10:42 AM',
                  style: TextStyle(
                    fontSize: 8,
                    color: greyColor,
                  ),
                ),

              ],
            ),

            const SizedBox(width: 30),

          ],

          IconButton(
            onPressed: () {},
            icon: const Icon(
              Icons.notifications_none,
              color: Color(0xFF6F6060),
              size: 18,
            ),
          ),

          if (isDesktop) ...[

            const SizedBox(width: 12),

            const Text(
              'English⌄',
              style: TextStyle(
                fontSize: 9,
                color: greyColor,
              ),
            ),

            const SizedBox(width: 30),

            const Text(
              'Faisal Ahmed',
              style: TextStyle(
                fontSize: 10,
                color: textColor,
              ),
            ),

            const SizedBox(width: 12),

          ],

        ],
      ),
    );
  }

  // ================= DASHBOARD CONTENT =================

  Widget _buildDashboardContent(bool isDesktop) {

    return LayoutBuilder(
      builder: (context, constraints) {

        int columns;

        if (constraints.maxWidth >= 1100) {
          columns = 6;
        } else if (constraints.maxWidth >= 700) {
          columns = 3;
        } else {
          columns = 2;
        }

        return SingleChildScrollView(
          padding: const EdgeInsets.all(24),

          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [

              // TITLE AND BUTTON

              Row(
                children: [

                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [

                        Text(
                          'OVERVIEW',
                          style: TextStyle(
                            fontSize: 8,
                            color: burgundy,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.7,
                          ),
                        ),

                        SizedBox(height: 10),

                        Text(
                          'Dashboard',
                          style: TextStyle(
                            fontSize: 25,
                            fontWeight: FontWeight.bold,
                            color: textColor,
                          ),
                        ),

                        SizedBox(height: 7),

                        Text(
                          'Tuesday, 17 November 2026 · A clear view of your hall today.',
                          style: TextStyle(
                            fontSize: 9,
                            color: greyColor,
                          ),
                        ),

                      ],
                    ),
                  ),

                  if (constraints.maxWidth > 500)
                    ElevatedButton.icon(
                      onPressed: () {},
                      icon: const Icon(
                        Icons.add,
                        size: 14,
                      ),
                      label: const Text(
                        'Add New Booking',
                        style: TextStyle(fontSize: 10),
                      ),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: burgundy,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 20,
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(9),
                        ),
                      ),
                    ),

                ],
              ),

              if (constraints.maxWidth <= 500) ...[

                const SizedBox(height: 15),

                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: () {},
                    icon: const Icon(Icons.add, size: 15),
                    label: const Text('Add New Booking'),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: burgundy,
                      foregroundColor: Colors.white,
                    ),
                  ),
                ),

              ],

              const SizedBox(height: 25),

              // STATISTICS CARDS

              GridView.count(
                crossAxisCount: columns,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                childAspectRatio: constraints.maxWidth > 1000
                    ? 1.05
                    : constraints.maxWidth > 500
                        ? 2.1
                        : 1.5,

                children: const [

                  StatCard(
                    title: 'Total bookings',
                    value: '128',
                    subtitle: 'November 2026',
                  ),

                  StatCard(
                    title: 'Upcoming events',
                    value: '18',
                    subtitle: 'Next 30 days',
                  ),

                  StatCard(
                    title: 'Pending bookings',
                    value: '7',
                    subtitle: 'Awaiting review',
                  ),

                  StatCard(
                    title: 'Payments received',
                    value: 'Rs. 8.45M',
                    subtitle: 'Recorded this month',
                  ),

                  StatCard(
                    title: 'Pending payments',
                    value: 'Rs. 1.86M',
                    subtitle: 'Outstanding balance',
                  ),

                  StatCard(
                    title: 'Incomplete tasks',
                    value: '12',
                    subtitle: '3 overdue',
                  ),

                ],
              ),

              const SizedBox(height: 16),

              // CHARTS

              if (constraints.maxWidth >= 700)

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Expanded(
                      flex: 6,
                      child: _buildMonthlyChart(),
                    ),

                    const SizedBox(width: 16),

                    Expanded(
                      flex: 4,
                      child: _buildRevenueChart(),
                    ),

                  ],
                )

              else

                Column(
                  children: [
                    _buildMonthlyChart(),
                    const SizedBox(height: 16),
                    _buildRevenueChart(),
                  ],
                ),

              const SizedBox(height: 18),

              // UPCOMING EVENTS

              _buildUpcomingEvents(),

              const SizedBox(height: 18),

              // BOTTOM CARDS

              if (constraints.maxWidth >= 850)

                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [

                    Expanded(child: _buildPendingTasks()),
                    const SizedBox(width: 16),

                    Expanded(child: _buildPaymentAlerts()),
                    const SizedBox(width: 16),

                    Expanded(child: _buildRecentUpdates()),

                  ],
                )

              else

                Column(
                  children: [

                    _buildPendingTasks(),
                    const SizedBox(height: 16),

                    _buildPaymentAlerts(),
                    const SizedBox(height: 16),

                    _buildRecentUpdates(),

                  ],
                ),

            ],
          ),
        );
      },
    );
  }

  // ================= MONTHLY BOOKINGS CHART =================

  Widget _buildMonthlyChart() {

    final values = [37.0, 50, 45, 65, 72, 62, 80, 92];
    final months = [
      'Apr', 'May', 'Jun', 'Jul',
      'Aug', 'Sep', 'Oct', 'Nov'
    ];

    return _whiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            'Monthly bookings',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            '2026 · Confirmed and pending bookings',
            style: TextStyle(
              fontSize: 9,
              color: greyColor,
            ),
          ),

          const SizedBox(height: 20),

          SizedBox(
            height: 120,

            child: Row(
              crossAxisAlignment: CrossAxisAlignment.end,
              children: List.generate(8, (index) {

                return Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [

                      Expanded(
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [

                            Container(
                              width: 18,
                              decoration: BoxDecoration(
                                color: burgundy,
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),

                            const SizedBox(width: 3),

                            Container(
                              width: 8,
                              height: values[index] * 0.12,
                              decoration: BoxDecoration(
                                color: champagne,
                                borderRadius: BorderRadius.circular(3),
                              ),
                            ),

                          ],
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        months[index],
                        style: const TextStyle(
                          fontSize: 8,
                          color: greyColor,
                        ),
                      ),

                    ],
                  ),
                );
              }),
            ),
          ),

        ],
      ),
    );
  }

  // ================= REVENUE CHART =================

  Widget _buildRevenueChart() {

    return _whiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            'Revenue overview',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Rs. 8.45M received · November',
            style: TextStyle(
              fontSize: 9,
              color: greyColor,
            ),
          ),

          const SizedBox(height: 15),

          SizedBox(
            height: 125,
            width: double.infinity,
            child: CustomPaint(
              painter: RevenueChartPainter(),
            ),
          ),

          const Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text('Apr', style: TextStyle(fontSize: 8, color: greyColor)),
              Text('May', style: TextStyle(fontSize: 8, color: greyColor)),
              Text('Jun', style: TextStyle(fontSize: 8, color: greyColor)),
              Text('Jul', style: TextStyle(fontSize: 8, color: greyColor)),
              Text('Aug', style: TextStyle(fontSize: 8, color: greyColor)),
              Text('Sep', style: TextStyle(fontSize: 8, color: greyColor)),
              Text('Oct', style: TextStyle(fontSize: 8, color: greyColor)),
              Text('Nov', style: TextStyle(fontSize: 8, color: greyColor)),
            ],
          ),

        ],
      ),
    );
  }

  // ================= UPCOMING EVENTS =================

  Widget _buildUpcomingEvents() {

    return _whiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [

              const Text(
                'Upcoming events',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.bold,
                ),
              ),

              TextButton(
                onPressed: () {
                  setState(() {
                    selectedIndex = 3;
                  });
                },
                child: const Text(
                  'View Calendar →',
                  style: TextStyle(
                    color: burgundy,
                    fontSize: 9,
                  ),
                ),
              ),

            ],
          ),

          const SizedBox(height: 12),

          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: DataTable(
              columnSpacing: 35,
              horizontalMargin: 0,
              headingRowHeight: 35,
              dataRowMinHeight: 42,
              dataRowMaxHeight: 45,

              headingTextStyle: const TextStyle(
                color: greyColor,
                fontSize: 9,
                fontWeight: FontWeight.normal,
              ),

              dataTextStyle: const TextStyle(
                fontSize: 9,
                color: textColor,
              ),

              columns: const [

                DataColumn(label: Text('Event / customer')),
                DataColumn(label: Text('Date & time')),
                DataColumn(label: Text('Guests')),
                DataColumn(label: Text('Package')),
                DataColumn(label: Text('Status')),

              ],

              rows: const [

                DataRow(
                  cells: [
                    DataCell(Text('Walima - Fatima Ali')),
                    DataCell(Text('19 Nov · 7–10 PM')),
                    DataCell(Text('350')),
                    DataCell(Text('Standard')),
                    DataCell(Text('Confirmed')),
                  ],
                ),

                DataRow(
                  cells: [
                    DataCell(Text('Barat - Ayesha Khan')),
                    DataCell(Text('20 Nov · 7–10 PM')),
                    DataCell(Text('500')),
                    DataCell(Text('Standard')),
                    DataCell(Text('Pending')),
                  ],
                ),

              ],
            ),
          ),

        ],
      ),
    );
  }

  // ================= PENDING TASKS =================

  Widget _buildPendingTasks() {

    return _whiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            'Pending tasks',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            'Confirm stage décor',
            style: TextStyle(fontSize: 10),
          ),

          const SizedBox(height: 7),

          const Text(
            'VN102 · Due today · High priority',
            style: TextStyle(
              fontSize: 8,
              color: burgundy,
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            'Arrange catering staff',
            style: TextStyle(fontSize: 10),
          ),

          const SizedBox(height: 7),

          const Text(
            'VN099 · Due 18 November',
            style: TextStyle(
              fontSize: 8,
              color: greyColor,
            ),
          ),

          const SizedBox(height: 12),

          _actionText('+ Add New Task →'),

        ],
      ),
    );
  }

  // ================= PAYMENT ALERTS =================

  Widget _buildPaymentAlerts() {

    return _whiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            'Pending payment alerts',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 18),

          const FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              'Rs. 1,050,000',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: burgundy,
              ),
            ),
          ),

          const SizedBox(height: 7),

          const Text(
            'Ayesha Khan · VN102',
            style: TextStyle(
              fontSize: 9,
              color: greyColor,
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'Advance Rs. 250,000 recorded',
            style: TextStyle(
              fontSize: 9,
              color: greyColor,
            ),
          ),

          const SizedBox(height: 25),

          _actionText('Record Payment →'),

        ],
      ),
    );
  }

  // ================= RECENT UPDATES =================

  Widget _buildRecentUpdates() {

    return _whiteCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [

          const Text(
            'Recent bookings & updates',
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.bold,
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            'New request · VN128',
            style: TextStyle(
              fontSize: 10,
              color: burgundy,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Ayesha Khan · 28 Nov · 500 guests',
            style: TextStyle(
              fontSize: 8,
              color: greyColor,
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            'Reminder sent · Catering team',
            style: TextStyle(
              fontSize: 10,
              color: textColor,
            ),
          ),

          const SizedBox(height: 22),

          _actionText('View notifications →'),

        ],
      ),
    );
  }

  // ================= OTHER PAGES =================

  Widget _buildOtherPage() {

    return Center(
      child: Text(
        menuItems[selectedIndex]['title'],
        style: const TextStyle(
          fontSize: 25,
          color: burgundy,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  // ================= REUSABLE CARD =================

  Widget _whiteCard({required Widget child}) {

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),

      decoration: BoxDecoration(
        color: cardColor,
        borderRadius: BorderRadius.circular(11),
      ),

      child: child,
    );
  }

  Widget _actionText(String text) {

    return InkWell(
      onTap: () {},
      child: Text(
        text,
        style: const TextStyle(
          color: burgundy,
          fontSize: 9,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

}

// ================= STATISTICS CARD =================

class StatCard extends StatelessWidget {

  final String title;
  final String value;
  final String subtitle;

  const StatCard({
    super.key,
    required this.title,
    required this.value,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {

    return Container(
      padding: const EdgeInsets.all(12),

      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(11),
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [

          Text(
            title,
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 9,
              color: greyColor,
            ),
          ),

          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 21,
                color: burgundy,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),

          Text(
            subtitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: const TextStyle(
              fontSize: 8,
              color: greyColor,
            ),
          ),

        ],
      ),
    );
  }
}

// ================= REVENUE CHART PAINTER =================

class RevenueChartPainter extends CustomPainter {

  @override
  void paint(Canvas canvas, Size size) {

    final points = [
      const Offset(0.0, 0.80),
      const Offset(0.14, 0.68),
      const Offset(0.28, 0.74),
      const Offset(0.43, 0.42),
      const Offset(0.57, 0.49),
      const Offset(0.71, 0.19),
      const Offset(0.85, 0.30),
      const Offset(1.0, 0.02),
    ];

    final path = Path();

    for (int i = 0; i < points.length; i++) {

      double x = points[i].dx * size.width;
      double y = points[i].dy * size.height;

      if (i == 0) {
        path.moveTo(x, y);
      } else {
        path.lineTo(x, y);
      }
    }

    final fillPath = Path.from(path)
      ..lineTo(size.width, size.height)
      ..lineTo(0, size.height)
      ..close();

    final fillPaint = Paint()
      ..color = const Color(0xFFFAF7F2)
      ..style = PaintingStyle.fill;

    canvas.drawPath(fillPath, fillPaint);

    final linePaint = Paint()
      ..color = burgundy
      ..strokeWidth = 2.2
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;

    canvas.drawPath(path, linePaint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return false;
  }
}
