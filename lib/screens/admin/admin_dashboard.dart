
import 'package:flutter/material.dart';
import 'package:venue_nexses/core/utilies/theme.dart';
import 'package:venue_nexses/screens/admin/hall_information.dart';

// ================= COLORS =================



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
          backgroundColor: AppColors.background,

          drawer: isDesktop
              ? null
              : Drawer(
                  backgroundColor: AppColors.darkBurgundy,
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
                          : selectedIndex == 1
                          ? HallInformationScreen()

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
      color: AppColors.darkBurgundy,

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
                color: AppColors.champagne,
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
                color: AppColors.champagne,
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
                                color: AppColors.champagne,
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
                              ? AppColors.champagne
                              : const Color(0xFFE7D8D8),
                        ),

                        const SizedBox(width: 12),

                        Expanded(
                          child: Text(
                            menuItems[index]['title'],
                            style: TextStyle(
                              fontSize: 10,
                              color: selected
                                  ? AppColors.champagne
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
                    color: AppColors.champagne,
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
                color: AppColors.lightChampagne,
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
                icon: const Icon(Icons.menu, color: AppColors.darkBurgundy),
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
                    color: AppColors.charcoal,
                  ),
                ),

                SizedBox(height: 3),

                Text(
                  'Lahore · Owner workspace',
                  style: TextStyle(
                    fontSize: 9,
                    color: AppColors.grey,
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
                    color: AppColors.grey,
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
                color: AppColors.grey,
              ),
            ),

            const SizedBox(width: 30),

            const Text(
              'Faisal Ahmed',
              style: TextStyle(
                fontSize: 10,
                color: AppColors.charcoal,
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
                            color: AppColors.darkBurgundy,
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
                            color: AppColors.charcoal,
                          ),
                        ),

                        SizedBox(height: 7),

                        Text(
                          'Tuesday, 17 November 2026 · A clear view of your hall today.',
                          style: TextStyle(
                            fontSize: 9,
                            color: AppColors.charcoal,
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
                        backgroundColor: AppColors.darkBurgundy,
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
                      backgroundColor: AppColors.darkBurgundy,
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
                    color: AppColors.darkBurgundy,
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
                color: AppColors.grey,
                fontSize: 9,
                fontWeight: FontWeight.normal,
              ),

              dataTextStyle: const TextStyle(
                fontSize: 9,
                color: AppColors.charcoal,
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
              color: AppColors.darkBurgundy,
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
              color: AppColors.grey,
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
                color: AppColors.darkBurgundy,
              ),
            ),
          ),

          const SizedBox(height: 7),

          const Text(
            'Ayesha Khan · VN102',
            style: TextStyle(
              fontSize: 9,
              color: AppColors.grey,
            ),
          ),

          const SizedBox(height: 12),

          const Text(
            'Advance Rs. 250,000 recorded',
            style: TextStyle(
              fontSize: 9,
              color: AppColors.grey,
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
              color: AppColors.darkBurgundy,
            ),
          ),

          const SizedBox(height: 8),

          const Text(
            'Ayesha Khan · 28 Nov · 500 guests',
            style: TextStyle(
              fontSize: 8,
              color: AppColors.darkBurgundy,
            ),
          ),

          const SizedBox(height: 18),

          const Text(
            'Reminder sent · Catering team',
            style: TextStyle(
              fontSize: 10,
              color: AppColors.charcoal,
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
          color: AppColors.darkBurgundy,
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
        color: AppColors.white,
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
          color: AppColors.background,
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
              color: AppColors.grey,
            ),
          ),

          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Text(
              value,
              style: const TextStyle(
                fontSize: 21,
                color: AppColors.darkBurgundy,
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
              color: AppColors.grey,
            ),
          ),

        ],
      ),
    );
  }
}


