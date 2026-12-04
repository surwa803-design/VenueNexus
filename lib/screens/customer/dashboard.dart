import 'package:flutter/material.dart';
import '../../core/utilies/theme.dart';

class CustomerDashboard extends StatelessWidget {
  const CustomerDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, size) {
        bool isWide = size.maxWidth > 1000;

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: AppBar(
            backgroundColor: AppColors.white,
            toolbarHeight: 76,
            iconTheme: const IconThemeData(color: AppColors.primary),
            title: const Text(
              'VenueNexus',
              style: TextStyle(
                color: AppColors.primary,
                fontSize: 28,
                fontWeight: FontWeight.bold,
                fontFamily: 'Georgia',
              ),
            ),
            actions: isWide
                ? [
                    TextButton(
                      onPressed: () {},
                      child: const Text('Home'),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text('Explore Halls'),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text('Packages'),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text('About Us'),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text('Contact Us'),
                    ),
                    TextButton(
                      onPressed: () {},
                      child: const Text(
                        'Ayesha',
                        style: TextStyle(color: AppColors.primary),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(right: 20),
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.white,
                        ),
                        child: const Text('Logout'),
                      ),
                    ),
                  ]
                : null,
          ),
          drawer: isWide
              ? null
              : Drawer(
                  backgroundColor: AppColors.white,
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
                            color: AppColors.primary,
                          ),
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.symmetric(horizontal: 20),
                        child: Text(
                          'Ayesha',
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            color: AppColors.champagne,
                          ),
                        ),
                      ),
                      const Divider(color: AppColors.lightGrey),
                      TextButton(
                        onPressed: () {},
                        child: const Text('Home'),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text('Explore Halls'),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text('Packages'),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text('About Us'),
                      ),
                      TextButton(
                        onPressed: () {},
                        child: const Text('Contact Us'),
                      ),
                      Padding(
                        padding: const EdgeInsets.all(20),
                        child: ElevatedButton(
                          onPressed: () {},
                          style: ElevatedButton.styleFrom(
                            backgroundColor: AppColors.primary,
                            foregroundColor: AppColors.white,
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
                                color: AppColors.primary,
                              ),
                            ),
                            SizedBox(height: 25),
                            Text(
                              'Welcome back, Ayesha.',
                              style: TextStyle(
                                fontSize: 40,
                                fontFamily: 'Georgia',
                                color: AppColors.primary,
                              ),
                            ),
                            SizedBox(height: 12),
                            Text(
                              'Your celebrations, bookings and updates in one place.',
                              style: TextStyle(color: AppColors.charcoal),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 30),
                      const Expanded(child: ProfileCard()),
                    ],
                  )
                else
                  const Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'MY VENUE NEXUS',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.primary,
                        ),
                      ),
                      SizedBox(height: 20),
                      Text(
                        'Welcome back, Ayesha.',
                        style: TextStyle(
                          fontSize: 28,
                          fontFamily: 'Georgia',
                          color: AppColors.primary,
                        ),
                      ),
                      SizedBox(height: 12),
                      Text(
                        'Your celebrations, bookings and updates in one place.',
                        style: TextStyle(color: AppColors.charcoal),
                      ),
                      SizedBox(height: 25),
                      ProfileCard(),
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
                            StatsSection(isWide: isWide),
                            const SizedBox(height: 30),
                            CelebrationCard(isWide: isWide),
                          ],
                        ),
                      ),
                      const SizedBox(width: 28),
                      const Expanded(
                        flex: 3,
                        child: Column(
                          children: [
                            NotificationCard(),
                            SizedBox(height: 20),
                            EventDetailsButton(),
                          ],
                        ),
                      ),
                    ],
                  )
                else
                  Column(
                    children: [
                      StatsSection(isWide: isWide),
                      const SizedBox(height: 25),
                      CelebrationCard(isWide: isWide),
                      const SizedBox(height: 25),
                      const NotificationCard(),
                      const SizedBox(height: 20),
                      const EventDetailsButton(),
                    ],
                  ),
                const SizedBox(height: 30),
                BookingHistory(isWide: isWide),
              ],
            ),
          ),
        );
      },
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.lightGrey),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Ayesha Khan',
            style: TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          SizedBox(height: 8),
          Text(
            '+92 300 765 4321',
            style: TextStyle(color: AppColors.charcoal),
          ),
          SizedBox(height: 8),
          Text(
            'ayesha.khan@example.com',
            style: TextStyle(color: AppColors.charcoal),
          ),
        ],
      ),
    );
  }
}

class StatsSection extends StatelessWidget {
  final bool isWide;

  const StatsSection({super.key, required this.isWide});

  @override
  Widget build(BuildContext context) {
    return isWide
        ? Row(
            children: [
              const Expanded(
                child: StatCard(title: 'My bookings', number: '2'),
              ),
              const SizedBox(width: 22),
              const Expanded(
                child: StatCard(title: 'Upcoming events', number: '1'),
              ),
              const SizedBox(width: 22),
              const Expanded(
                child: StatCard(title: 'Pending requests', number: '1'),
              ),
            ],
          )
        : const Column(
            children: [
              StatCard(title: 'My bookings', number: '2'),
              SizedBox(height: 15),
              StatCard(title: 'Upcoming events', number: '1'),
              SizedBox(height: 15),
              StatCard(title: 'Pending requests', number: '1'),
            ],
          );
  }
}

class StatCard extends StatelessWidget {
  final String title;
  final String number;

  const StatCard({
    super.key,
    required this.title,
    required this.number,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.lightGrey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(color: AppColors.charcoal),
          ),
          const SizedBox(height: 18),
          Text(
            number,
            style: const TextStyle(
              fontSize: 30,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }
}

class CelebrationCard extends StatelessWidget {
  final bool isWide;

  const CelebrationCard({super.key, required this.isWide});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.lightGrey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isWide)
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Your next celebration',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primary,
                  ),
                ),
                StatusCard(),
              ],
            )
          else
            const Text(
              'Your next celebration',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: AppColors.primary,
              ),
            ),
          if (!isWide) ...[
            const SizedBox(height: 15),
            const StatusCard(),
          ],
          const SizedBox(height: 28),
          const Text(
            'Barat · The Grand Marquee',
            style: TextStyle(
              fontSize: 22,
              color: AppColors.primary,
              fontFamily: 'Georgia',
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            '28 November 2026 · 7-10 PM · 500 guests',
            style: TextStyle(color: AppColors.charcoal),
          ),
          const SizedBox(height: 18),
          const Text(
            'VN128 · Standard package · Estimated Rs. 1,300,000',
            style: TextStyle(color: AppColors.charcoal),
          ),
          const SizedBox(height: 28),
          if (isWide)
            const Row(
              children: [
                BookingButton(),
                SizedBox(width: 30),
                Expanded(
                  child: Text(
                    'Advance payment: not yet recorded',
                    style: TextStyle(color: AppColors.charcoal),
                  ),
                ),
              ],
            )
          else
            const SizedBox(
              width: double.infinity,
              child: BookingButton(),
            ),
        ],
      ),
    );
  }
}

class StatusCard extends StatelessWidget {
  const StatusCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
      decoration: BoxDecoration(
        color: AppColors.background,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(color: AppColors.lightGrey),
      ),
      child: const Text(
        'Pending review',
        style: TextStyle(color: AppColors.champagne),
      ),
    );
  }
}

class BookingButton extends StatelessWidget {
  const BookingButton({super.key});

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {},
      style: ElevatedButton.styleFrom(
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.white,
        padding: const EdgeInsets.symmetric(horizontal: 35, vertical: 16),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(10),
        ),
      ),
      child: const Text('View booking'),
    );
  }
}

class NotificationCard extends StatelessWidget {
  const NotificationCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.lightGrey),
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
                color: AppColors.primary,
              ),
            ),
          ),
          const SizedBox(height: 35),
          const Text(
            'Your booking is under review',
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: AppColors.charcoal,
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'The hall team will contact you to confirm your date and payment arrangements.',
            style: TextStyle(color: AppColors.charcoal, height: 1.5),
          ),
          const SizedBox(height: 25),
          const Text(
            'Today · 10:42 AM',
            style: TextStyle(fontSize: 12, color: AppColors.charcoal),
          ),
          const SizedBox(height: 50),
          const Text(
            'A little help, any time.',
            style: TextStyle(
              fontSize: 22,
              color: AppColors.primary,
              fontFamily: 'Georgia',
            ),
          ),
          const SizedBox(height: 15),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.white,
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
}

class BookingHistory extends StatelessWidget {
  final bool isWide;

  const BookingHistory({super.key, required this.isWide});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.lightGrey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Booking history & payment information',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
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
                  Divider(color: AppColors.lightGrey),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'VN128',
                          style: TextStyle(color: AppColors.primary),
                        ),
                      ),
                      Expanded(child: Text('Barat')),
                      Expanded(child: Text('28 Nov 2026')),
                      Expanded(child: Text('Rs. 1,300,000')),
                      Expanded(child: Text('Not recorded')),
                      Expanded(child: Text('Pending')),
                    ],
                  ),
                  SizedBox(height: 25),
                  Divider(color: AppColors.lightGrey),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          'VN074',
                          style: TextStyle(color: AppColors.primary),
                        ),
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

class EventDetailsButton extends StatelessWidget {
  const EventDetailsButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.lightGrey),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'Your Event Details',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
          const SizedBox(height: 8),
          const Text(
            'View your upcoming celebration information.',
            style: TextStyle(color: AppColors.charcoal),
          ),
          const SizedBox(height: 16),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () {
                showDialog(
                  context: context,
                  builder: (context) {
                    return Dialog(
                      backgroundColor: AppColors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: ConstrainedBox(
                        constraints: const BoxConstraints(maxWidth: 500),
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(24),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Booking Details',
                                    style: TextStyle(
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primary,
                                    ),
                                  ),
                                  IconButton(
                                    onPressed: () => Navigator.pop(context),
                                    icon: const Icon(Icons.close),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 12),
                              Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  const Text(
                                    'Barat',
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.bold,
                                      color: AppColors.primary,
                                      fontFamily: 'Georgia',
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 12,
                                      vertical: 7,
                                    ),
                                    decoration: BoxDecoration(
                                      color: AppColors.background,
                                      borderRadius: BorderRadius.circular(20),
                                    ),
                                    child: const Text(
                                      'Pending review',
                                      style: TextStyle(
                                        color: AppColors.warning,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 6),
                              const Text(
                                'The Grand Marquee',
                                style: TextStyle(color: AppColors.grey),
                              ),
                              const Divider(height: 30),
                              const EventDetailRow(
                                label: 'Event Date',
                                value: '28 November 2026',
                              ),
                              const EventDetailRow(
                                label: 'Time',
                                value: '7:00 PM - 10:00 PM',
                              ),
                              const EventDetailRow(
                                label: 'Guests',
                                value: '500',
                              ),
                              const EventDetailRow(
                                label: 'Package',
                                value: 'Standard',
                              ),
                              const EventDetailRow(
                                label: 'Booking ID',
                                value: 'VN128',
                              ),
                              const Divider(height: 30),
                              const Text(
                                'Payment Information',
                                style: TextStyle(
                                  fontSize: 17,
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.primary,
                                ),
                              ),
                              const SizedBox(height: 15),
                              const EventDetailRow(
                                label: 'Estimated Amount',
                                value: 'Rs. 1,300,000',
                              ),
                              const EventDetailRow(
                                label: 'Advance Payment',
                                value: 'Not recorded',
                              ),
                              const EventDetailRow(
                                label: 'Remaining Amount',
                                value: 'Rs. 1,300,000',
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'Your booking is currently under review. The hall team will contact you for confirmation.',
                                style: TextStyle(
                                  color: AppColors.charcoal,
                                  height: 1.5,
                                ),
                              ),
                              const SizedBox(height: 20),
                              SizedBox(
                                width: double.infinity,
                                child: ElevatedButton(
                                  onPressed: () => Navigator.pop(context),
                                  child: const Text('Close'),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  },
                );
              },
              child: const Text('View Event Details'),
            ),
          ),
        ],
      ),
    );
  }
}

class EventDetailRow extends StatelessWidget {
  final String label;
  final String value;

  const EventDetailRow({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Text(
              label,
              style: const TextStyle(color: AppColors.grey),
            ),
          ),
          const SizedBox(width: 12),
          Flexible(
            child: Text(
              value,
              textAlign: TextAlign.end,
              style: const TextStyle(
                color: AppColors.charcoal,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}