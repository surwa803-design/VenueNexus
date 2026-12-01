import 'package:flutter/material.dart';

const Color maroon = Color(0xFF651C32);
const Color gold = Color(0xFFD4AF70);
const Color cream = Color(0xFFFAF7F2);
const Color dark = Color(0xFF292929);
const Color border = Color(0xFFEAE2D9);

class CustomerDashboard extends StatelessWidget {
  const CustomerDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, size) {
        bool isWide = size.maxWidth > 1000;

        return Scaffold(
          backgroundColor: cream,
          appBar: AppBar(
            backgroundColor: Colors.white,
            toolbarHeight: 76,
            iconTheme: const IconThemeData(color: maroon),
            title: const Text(
              'VenueNexus',
              style: TextStyle(
                color: maroon,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                fontFamily: 'Georgia',
              ),
            ),
            actions: isWide ?
                 [
                    TextButton(onPressed: () {}, child: const Text('Home')),
                    TextButton(onPressed: () {}, child: const Text('Explore Halls')),
                    TextButton(onPressed: () {}, child: const Text('Packages')),
                    TextButton(onPressed: () {}, child: const Text('About Us')),
                    TextButton(onPressed: () {}, child: const Text('Contact Us')),
                    TextButton(
                      onPressed: () {},
                      child: const Text('Ayesha', style: TextStyle(color: maroon)),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: maroon,
                          foregroundColor: Colors.white,
                        ),
                        child: const Text('Logout'),
                      ),
                    ),
                  ]
                : null,
          ),
          drawer: isWide ? null
              
              : Drawer(
                  backgroundColor: Colors.white,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 40),
                      const Padding(
                        padding: EdgeInsets.all(20),
                        child: Text(
                          'VenueNexus',
                          style: TextStyle(
                            fontSize: 24,
                            fontWeight: FontWeight.bold,
                            color: maroon,
                          ),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          'Ayesha',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: gold,
                          ),
                        ),
                      ),
                      const Divider(color: border),
                      TextButton(onPressed: () {}, child: const Text('Home')),
                      TextButton(onPressed: () {}, child: const Text('Explore Halls')),
                      TextButton(onPressed: () {}, child: const Text('Packages')),
                      TextButton(onPressed: () {}, child: const Text('About Us')),
                      TextButton(onPressed: () {}, child: const Text('Contact Us')),
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: maroon,
                            foregroundColor: Colors.white,
                          ),
                          child: const Text('Logout'),
                        ),
                      ),
                    ],
                  ),
                ),
          body: SingleChildScrollView(
            padding: EdgeInsets.symmetric(
              horizontal: isWide ? 48 : 18,
              vertical: 40,
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (isWide)
                  Row(
                    children: [
                      const Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'MY VENUE NEXUS',
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                color: maroon,
                              ),
                            ),
                            SizedBox(height: 25),
                            Text(
                              'Welcome back, Ayesha.',
                              style: TextStyle(
                                fontSize: 40,
                                fontFamily: 'Georgia',
                                color: maroon,
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Your celebrations, bookings and updates in one place.',
                              style: TextStyle(color: dark),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 30),
                      Expanded(child: profileCard()),
                    ],
                  )
                else
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'MY VENUE NEXUS',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: maroon,
                        ),
                      ),
                      const SizedBox(height: 20),
                      const Text(
                        'Welcome back, Ayesha.',
                        style: TextStyle(
                          fontSize: 28,
                          fontFamily: 'Georgia',
                          color: maroon,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        'Your celebrations, bookings and updates in one place.',
                        style: TextStyle(color: dark),
                      ),
                      const SizedBox(height: 25),
                      profileCard(),
                    ],
                  ),
                const SizedBox(height: 40),
                if (isWide)
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        flex: 7,
                        child: Column(
                          children: [
                            statsSection(isWide),
                            const SizedBox(height: 30),
                            celebrationCard(isWide),
                          ],
                        ),
                      ),
                      const SizedBox(width: 28),
                      Expanded(flex: 3, child: notificationCard()),
                    ],
                  )
                else
                  Column(
                    children: [
                      statsSection(isWide),
                      const SizedBox(height: 25),
                      celebrationCard(isWide),
                      const SizedBox(height: 25),
                      notificationCard(),
                    ],
                  ),
                const SizedBox(height: 30),
                bookingHistory(isWide),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget profileCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ayesha Khan',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: maroon,
            ),
          ),
          SizedBox(height: 8),
          Text('+92 300 765 4321', style: TextStyle(color: dark)),
          SizedBox(height: 8),
          Text('ayesha.khan@example.com', style: TextStyle(color: dark)),
        ],
      ),
    );
  }

  Widget statsSection(bool isWide) {
    return isWide ?
         Row(
            children: [
              Expanded(child: statCard('My bookings', '2')),
              const SizedBox(width: 22),
              Expanded(child: statCard('Upcoming events', '1')),
              const SizedBox(width: 22),
              Expanded(child: statCard('Pending requests', '1')),
            ],
          ):
         Column(
            children: [
              statCard('My bookings', '2'),
              const SizedBox(height: 15),
              statCard('Upcoming events', '1'),
              const SizedBox(height: 15),
              statCard('Pending requests', '1'),
            ],
          );
  }

  Widget statCard(String title, String number) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: dark)),
          const SizedBox(height: 18),
          Text(
            number,
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: maroon,
            ),
          ),
        ],
      ),
    );
  }

  Widget celebrationCard(bool isWide) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isWide)
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                const Text(
                  'Your next celebration',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: maroon,
                  ),
                ),
                statusCard(),
              ],
            )
          else
            const Text(
              'Your next celebration',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: maroon,
              ),
            ),
          if (!isWide) ...[
            const SizedBox(height: 15),
            statusCard(),
          ],
          const SizedBox(height: 28),
          const Text(
            'Barat · The Grand Marquee',
            style: TextStyle(
              fontSize: 22,
              color: maroon,
              fontFamily: 'Georgia',
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            '28 November 2026 · 7–10 PM · 500 guests',
            style: TextStyle(color: dark),
          ),
          const SizedBox(height: 18),
          const Text(
            'VN128 · Standard package · Estimated Rs. 1,300,000',
            style: TextStyle(color: dark),
          ),
          const SizedBox(height: 28),
          if (isWide)
            Row(
              children: [
                bookingButton(),
                const SizedBox(width: 30),
                const Expanded(
                  child: Text(
                    'Advance payment: not yet recorded',
                    style: TextStyle(color: dark),
                  ),
                ),
              ],
            )
          else
            SizedBox(
              width: double.infinity,
              child: bookingButton(),
            ),
        ],
      ),
    );
  }

  Widget statusCard() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
      decoration: BoxDecoration(
        color: cream,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: border),
      ),
      child: const Text(
        'Pending review',
        style: TextStyle(color: gold),
      ),
    );
  }

  Widget bookingButton() {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: maroon,
        foregroundColor: Colors.white,
        padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: const Text('View booking'),
    );
  }

  Widget notificationCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Center(
            child: Text(
              'Notifications',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: maroon,
              ),
            ),
          ),
          const SizedBox(height: 35),
          const Text(
            'Your booking is under review',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: dark,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'The hall team will contact you to confirm your date and payment arrangements.',
            style: TextStyle(color: dark, height: 1.5),
          ),
          const SizedBox(height: 25),
          const Text(
            'Today · 10:42 AM',
            style: TextStyle(fontSize: 12, color: dark),
          ),
          const SizedBox(height: 50),
          const Text(
            'A little help, any time.',
            style: TextStyle(
              fontSize: 22,
              color: maroon,
              fontFamily: 'Georgia',
            ),
          ),
          const SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: maroon,
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 16),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: const Text('Chat with AI Assistant'),
            ),
          ),
        ],
      ),
    );
  }

  Widget bookingHistory(bool isWide) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Booking history & payment information',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: maroon,
            ),
          ),
          const SizedBox(height: 30),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: isWide ? 1050 : 750,
              child: const Column(
                children: [
                  Row(
                    children: [
                      Expanded(child: Text('Reference')),
                      Expanded(child: Text('Event')),
                      Expanded(child: Text('Date')),
                      Expanded(child: Text('Amount')),
                      Expanded(child: Text('Payment')),
                      Expanded(child: Text('Status')),
                    ],
                  ),
                  SizedBox(height: 20),
                  Divider(color: border),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Text('VN128', style: TextStyle(color: maroon)),
                      ),
                      Expanded(child: Text('Barat')),
                      Expanded(child: Text('28 Nov 2026')),
                      Expanded(child: Text('Rs. 1,300,000')),
                      Expanded(child: Text('Not recorded')),
                      Expanded(child: Text('Pending')),
                    ],
                  ),
                  SizedBox(height: 25),
                  Divider(color: border),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Text('VN074', style: TextStyle(color: maroon)),
                      ),
                      Expanded(child: Text('Nikah')),
                      Expanded(child: Text('12 Aug 2026')),
                      Expanded(child: Text('Rs. 360,000')),
                      Expanded(child: Text('Paid in full')),
                      Expanded(child: Text('Completed')),
                    ],
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}