import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';
import 'package:venue_nexses/core/utilies/theme.dart';
//import 'theme.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    double w = MediaQuery.of(context).size.width;
    bool isMobile = w < 600;
    bool isTablet = w >= 600 && w < 1024;
    bool isDesktop = w >= 1024;

    double sidePadding = isMobile ? 20 : (isTablet ? 30 : 60);
    double sectionPadding = isMobile ? 20 : 40;
    double heroTitleSize = isMobile ? 32 : (isTablet ? 40 : 50);

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        toolbarHeight: isMobile ? 110 : 85,
        backgroundColor: AppColors.background,
        elevation: 0,
        title: Container(
          height: isMobile ? 110 : 85,
          width: double.infinity,
          color: AppColors.background,
          padding: EdgeInsets.symmetric(
            horizontal: sidePadding,
          ),
          child: isMobile
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(
                          flex: 1,
                          child: Text(
                            "VenueNexus",
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: AppColors.primary,
                              fontSize: 22,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                        Expanded(
                          flex: 1,
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              TextButton(
                                onPressed: () {
                                  Get.toNamed('/login');
                                },
                                child: const Text(
                                  'Log in',
                                  style: TextStyle(
                                    color: AppColors.charcoal,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                              const SizedBox(width: 5),
                              Flexible(
                                child: ElevatedButton(
                                  onPressed: () { },
                                  child: const Text('Hall Owner',style: TextStyle(fontSize: 11),),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        TextButton(
                          onPressed: () {},
                          child: const Text("Home"),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text("About US"),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text("Contact US"),
                        ),
                        TextButton(
                          onPressed: () {},
                          child: const Text("Hall"),
                        ),
                      ],
                    ),
                  ],
                )
              : Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      flex: 1,
                      child: Text(
                        "VenueNexus",
                        textAlign: TextAlign.left,
                        style: TextStyle(
                          color: AppColors.primary,
                          fontSize: 30,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 2,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TextButton(
                            onPressed: () {},
                            child: const Text("Home"),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text("About US"),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text("Contact US"),
                          ),
                          TextButton(
                            onPressed: () {},
                            child: const Text("Hall"),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          TextButton(
                            onPressed: () {
                              Get.toNamed('/login');
                            },
                            child: const Text(
                              'Log in',
                              style: TextStyle(
                                color: AppColors.charcoal,
                                fontSize: 15,
                              ),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Flexible(
                            child: ElevatedButton(
                              onPressed: () {
                                Get.toNamed('/owner-login');
                              },
                              child:  Text('Hall Owner'),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            HeroSection(
              isMobile: isMobile,
              isDesktop: isDesktop,
              sectionPadding: sectionPadding,
              heroTitleSize: heroTitleSize,
            ),
            HallsSection(
              isMobile: isMobile,
              isTablet: isTablet,
              sectionPadding: sectionPadding,
            ),
            SearchBarSection(
              isMobile: isMobile,
              isTablet: isTablet,
              sidePadding: sidePadding,
            ),
            AiBannerSection(
              isMobile: isMobile,
              isTablet: isTablet,
              sectionPadding: sectionPadding,
            ),
            HowBookingWorksSection(
              isMobile: isMobile,
              isTablet: isTablet,
              sectionPadding: sectionPadding,
            ),
            TestimonialSection(
              isMobile: isMobile,
              sectionPadding: sectionPadding,
            ),
            FooterSection(
              isMobile: isMobile,
              sidePadding: sidePadding,
            ),
          ],
        ),
      ),
    );
  }
}

//   HERO SECTION
class HeroSection extends StatelessWidget {
  final bool isMobile;
  final bool isDesktop;
  final double sectionPadding;
  final double heroTitleSize;

  const HeroSection({
    super.key,
    required this.isMobile,
    required this.isDesktop,
    required this.sectionPadding,
    required this.heroTitleSize,
  });

  @override
  Widget build(BuildContext context) {
    Widget heroText = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "PAKISTAN'S WEDDING VENUE COMPANION",
          textAlign: TextAlign.left,
          style: TextStyle(
            color: AppColors.champagne,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Text(
          'Find Your Perfect',
          textAlign: TextAlign.left,
          style: TextStyle(
            color: AppColors.white,
            fontSize: heroTitleSize,
          ),
        ),
        const SizedBox(height: 10),
        Text(
          'Wedding Venue',
          textAlign: TextAlign.left,
          style: TextStyle(
            color: AppColors.white,
            fontSize: heroTitleSize,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Beautiful beginnings, thoughtfully planned.',
          textAlign: TextAlign.left,
          style: TextStyle(
            color: AppColors.champagne,
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 15),
        const Text(
          'Discover exceptional halls, explore thoughtful packages,\nand plan your celebration with a little help from AI.',
          textAlign: TextAlign.left,
          style: TextStyle(
            color: AppColors.white,
            fontSize: 15,
            height: 1.6,
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'Your celebration. Your language. Your VenueNexus.',
          textAlign: TextAlign.left,
          style: TextStyle(
            color: AppColors.champagne,
            fontSize: 12,
          ),
        ),
      ],
    );

    if (!isDesktop) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Container(
            color: AppColors.primary,
            width: double.infinity,
            padding: EdgeInsets.all(sectionPadding),
            child: heroText,
          ),
          Image.asset(
            'assets/images/3.jpeg',
            height: isMobile ? 300 : 400,
            width: double.infinity,
            fit: BoxFit.cover,
            alignment: Alignment.center,
          ),
        ],
      );
    }

    return Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          flex: 2,
          child: Container(
            color: AppColors.primary,
            height: 550,
            alignment: Alignment.centerLeft,
            padding: const EdgeInsets.all(50),
            child: heroText,
          ),
        ),
        Expanded(
          flex: 3,
          child: Image.asset(
            "assets/images/3.jpeg",
            height: 550,
            width: double.infinity,
            fit: BoxFit.fill,
            alignment: Alignment.center,
          ),
        ),
      ],
    );
  }
}

//   HALLS SECTION
class HallsSection extends StatelessWidget {
  final bool isMobile;
  final bool isTablet;
  final double sectionPadding;

  const HallsSection({
    super.key,
    required this.isMobile,
    required this.isTablet,
    required this.sectionPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      alignment: Alignment.topLeft,
      padding: EdgeInsets.all(sectionPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'HANDPICKED FOR YOUR BIG DAY',
            textAlign: TextAlign.left,
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 12,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 10),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  'Spaces made for celebration',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    color: AppColors.primary,
                    fontSize: isMobile ? 22 : 32,
                  ),
                ),
              ),
              const SizedBox(width: 10),
              TextButton(
                onPressed: () {},
                child: const Text('Explore Halls ->'),
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (isMobile || isTablet)
            const Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                HallCard(
                  image: "assets/images/1.jpeg",
                  title: 'Noor Wedding Lawn',
                  location: 'Bahria Town, Lahore',
                  guests: 'Up to 600 guests',
                  price: 'Rs. 2,200',
                ),
                SizedBox(height: 20),
                HallCard(
                  image: "assets/images/3.jpeg",
                  title: 'Royal Palace Banquet',
                  location: 'F-10, Islamabad',
                  guests: 'Up to 1,000 guests',
                  price: 'Rs. 2,600',
                ),
              ],
            )
          else
            const Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: HallCard(
                    image: "assets/images/1.jpeg",
                    title: 'Noor Wedding Lawn',
                    location: 'Bahria Town, Lahore',
                    guests: 'Up to 600 guests',
                    price: 'Rs. 2,200',
                  ),
                ),
                SizedBox(width: 20),
                Expanded(
                  child: HallCard(
                    image: "assets/images/3.jpeg",
                    title: 'Royal Palace Banquet',
                    location: 'F-10, Islamabad',
                    guests: 'Up to 1,000 guests',
                    price: 'Rs. 2,600',
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

class HallCard extends StatelessWidget {
  final String image;
  final String title;
  final String location;
  final String guests;
  final String price;

  const HallCard({
    super.key,
    required this.image,
    required this.title,
    required this.location,
    required this.guests,
    required this.price,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.white,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(12),
              topRight: Radius.circular(12),
            ),
            child: Image.asset(
              image,
              height: 400,
              width: double.infinity,
              fit: BoxFit.fill,
              alignment: Alignment.center,
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.left,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  location,
                  textAlign: TextAlign.left,
                  style: const TextStyle(
                    color: AppColors.grey,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  guests,
                  textAlign: TextAlign.left,
                  style: const TextStyle(
                    color: AppColors.grey,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Row(
                        children: [
                          Text(
                            price,
                            style: const TextStyle(
                              color: AppColors.primary,
                              fontSize: 12,
                            ),
                          ),
                          const SizedBox(width: 4),
                          const Flexible(
                            child: Text(
                              '/ guest',
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                color: AppColors.grey,
                                fontSize: 11,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'View hall ->',
                      style: TextStyle(
                        color: AppColors.primary,
                        fontSize: 11,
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
}

//  SEARCH BAR SECTION
class SearchBarSection extends StatelessWidget {
  final bool isMobile;
  final bool isTablet;
  final double sidePadding;

  const SearchBarSection({
    super.key,
    required this.isMobile,
    required this.isTablet,
    required this.sidePadding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      padding: EdgeInsets.only(
        left: sidePadding,
        right: sidePadding,
        top: 20,
        bottom: 20,
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: (isMobile || isTablet)
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SearchField(
                    label: 'EVENT DATE',
                    value: '20 November 2026',
                  ),
                  const SizedBox(height: 15),
                  const SearchField(
                    label: 'NUMBER OF GUESTS',
                    value: '500 guests',
                  ),
                  const SizedBox(height: 15),
                  const SearchField(
                    label: 'EVENT TYPE',
                    value: 'Barat',
                  ),
                  const SizedBox(height: 15),
                  ElevatedButton(
                    onPressed: () {},
                    child: const Text('Search Halls'),
                  ),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    child: SearchField(
                      label: 'EVENT DATE',
                      value: '20 November 2026',
                    ),
                  ),
                  const SizedBox(width: 20),
                  const Expanded(
                    child: SearchField(
                      label: 'NUMBER OF GUESTS',
                      value: '500 guests',
                    ),
                  ),
                  const SizedBox(width: 20),
                  const Expanded(
                    child: SearchField(
                      label: 'EVENT TYPE',
                      value: 'Barat',
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {},
                      child: const Text('Search Halls'),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}

class SearchField extends StatelessWidget {
  final String label;
  final String value;

  const SearchField({
    super.key,
    required this.label,
    required this.value,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          textAlign: TextAlign.left,
          style: const TextStyle(
            color: AppColors.grey,
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 10),
        Container(
          padding: const EdgeInsets.symmetric(
            horizontal: 12,
            vertical: 12,
          ),
          decoration: BoxDecoration(
            border: Border.all(
              color: AppColors.lightGrey,
            ),
            borderRadius: BorderRadius.circular(9),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  value,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: AppColors.charcoal,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              const Text(
                'v',
                style: TextStyle(
                  color: AppColors.grey,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

//   AI BANNER SECTION
class AiBannerSection extends StatelessWidget {
  final bool isMobile;
  final bool isTablet;
  final double sectionPadding;

  const AiBannerSection({
    super.key,
    required this.isMobile,
    required this.isTablet,
    required this.sectionPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      padding: EdgeInsets.symmetric(
        horizontal: sectionPadding,
        vertical: 20,
      ),
      child: Container(
        padding: EdgeInsets.all(
          (isMobile || isTablet) ? 20 : 40,
        ),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(12),
        ),
        child: (isMobile || isTablet)
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    'A little guidance,',
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 28,
                    ),
                  ),
                  const Text(
                    'in your own language.',
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 28,
                    ),
                  ),
                  const SizedBox(height: 15),
                  const Text(
                    'Ask about capacity, dates, menus and pricing.\nStored hall information first. Honest estimates when needed.',
                    textAlign: TextAlign.left,
                    style: TextStyle(
                      color: AppColors.white,
                      fontSize: 14,
                      height: 1.6,
                    ),
                  ),
                  const SizedBox(height: 20),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.white,
                        foregroundColor: AppColors.primary,
                      ),
                      child: const Text('Ask AI Assistant'),
                    ),
                  ),
                  const SizedBox(height: 10),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.white,
                        foregroundColor: AppColors.primary,
                      ),
                      child: const Text('Estimate my event'),
                    ),
                  ),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  const Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'A little guidance,',
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 32,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          'in your own language.',
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 32,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 30),
                  Expanded(
                    flex: 3,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Ask about capacity, dates, menus and pricing.\nStored hall information first. Honest estimates when needed.',
                          textAlign: TextAlign.left,
                          style: TextStyle(
                            color: AppColors.white,
                            fontSize: 14,
                            height: 1.6,
                          ),
                        ),
                        const SizedBox(height: 30),
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.white,
                                  foregroundColor: AppColors.primary,
                                ),
                                child: const Text('Ask AI Assistant'),
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: AppColors.white,
                                  foregroundColor: AppColors.primary,
                                ),
                                child: const Text('Estimate my event'),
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

//  HOW BOOKING WORKS SECTION
class HowBookingWorksSection extends StatelessWidget {
  final bool isMobile;
  final bool isTablet;
  final double sectionPadding;

  const HowBookingWorksSection({
    super.key,
    required this.isMobile,
    required this.isTablet,
    required this.sectionPadding,
  });

  @override
  Widget build(BuildContext context) {
    Widget step(
      String num,
      String title,
      String desc,
    ) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          Text(
            num,
            style: const TextStyle(
              color: AppColors.champagne,
              fontSize: 22,
            ),
          ),
          const SizedBox(width: 15),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  title,
                  textAlign: TextAlign.left,
                  style: const TextStyle(
                    color: AppColors.primary,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  desc,
                  textAlign: TextAlign.left,
                  style: const TextStyle(
                    color: AppColors.grey,
                    fontSize: 13,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      );
    }

    return Container(
      color: AppColors.background,
      alignment: Alignment.topLeft,
      padding: EdgeInsets.all(sectionPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text(
            'HOW BOOKING WORKS',
            textAlign: TextAlign.left,
            style: TextStyle(
              color: AppColors.primary,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 30),
          if (isMobile || isTablet)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                step(
                  '01',
                  'Find your hall',
                  'Explore photos, packages and dates.',
                ),
                const SizedBox(height: 20),
                step(
                  '02',
                  'Make it yours',
                  'Choose your menu and arrangements.',
                ),
                const SizedBox(height: 20),
                step(
                  '03',
                  'Request & confirm',
                  'The hall team reviews your booking.',
                ),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: step(
                    '01',
                    'Find your hall',
                    'Explore photos, packages and dates.',
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: step(
                    '02',
                    'Make it yours',
                    'Choose your menu and arrangements.',
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: step(
                    '03',
                    'Request & confirm',
                    'The hall team reviews your booking.',
                  ),
                ),
              ],
            ),
        ],
      ),
    );
  }
}

//  TESTIMONIAL SECTION
class TestimonialSection extends StatelessWidget {
  final bool isMobile;
  final double sectionPadding;

  const TestimonialSection({
    super.key,
    required this.isMobile,
    required this.sectionPadding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.background,
      alignment: Alignment.centerLeft,
      padding: EdgeInsets.only(
        left: sectionPadding,
        right: sectionPadding,
        bottom: 40,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: AppColors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '"Everything we needed to plan our Barat, in one place."',
              textAlign: TextAlign.left,
              style: TextStyle(
                color: AppColors.primary,
                fontSize: isMobile ? 18 : 24,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'Ayesha & Hamza · Lahore  /  The Grand Marquee',
              textAlign: TextAlign.left,
              style: TextStyle(
                color: AppColors.grey,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// FOOTER SECTION
class FooterSection extends StatelessWidget {
  final bool isMobile;
  final double sidePadding;

  const FooterSection({
    super.key,
    required this.isMobile,
    required this.sidePadding,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primary,
      width: double.infinity,
      alignment: Alignment.topLeft,
      padding: EdgeInsets.symmetric(
        horizontal: sidePadding,
        vertical: 20,
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (isMobile)
            Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Text(
                  "VenueNexus",
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    color: AppColors.background,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 10),
                const Text(
                  'Beautiful beginnings. Effortless planning.\nMade for marriage halls in Pakistan.',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    color: AppColors.background,
                    fontSize: 14,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Explore',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    color: AppColors.champagne,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'Marriage halls',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    color: AppColors.background,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 15),
                const Text(
                  'Get in touch',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    color: AppColors.champagne,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const Text(
                  'hello@venuenexus.pk',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    color: AppColors.background,
                    fontSize: 14,
                  ),
                ),
                const Text(
                  '+92 300 00000000',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    color: AppColors.background,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 20),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    const Text(
                      "Urdu/English",
                      style: TextStyle(
                        fontSize: 14,
                        color: AppColors.background,
                      ),
                    ),
                    ElevatedButton(
                      onPressed: () {
                        showDialog(
                          context: context,
                          builder: (context) =>
                              const BookingQuestionsPopup(),
                        );
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: AppColors.white,
                        foregroundColor: AppColors.primary,
                      ),
                      child: const Text('Book Now'),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                const Text(
                  '© 2026 VenueNexus. All rights reserved.',
                  textAlign: TextAlign.left,
                  style: TextStyle(
                    color: AppColors.background,
                    fontSize: 12,
                  ),
                ),
              ],
            )
          else
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "VenueNexus",
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: AppColors.background,
                              fontSize: 20,
                            ),
                          ),
                          SizedBox(height: 15),
                          Text(
                            'Beautiful beginnings. Effortless planning.\nMade for marriage halls in Pakistan.',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: AppColors.background,
                              fontSize: 14,
                              height: 1.6,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Explore',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: AppColors.champagne,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          SizedBox(height: 18),
                          Text(
                            'Marriage halls',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: AppColors.background,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Packages & menus',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: AppColors.background,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            'Booking process',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: AppColors.background,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Get in touch',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: AppColors.champagne,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          SizedBox(height: 18),
                          Text(
                            'hello@venuenexus.pk',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: AppColors.background,
                              fontSize: 14,
                            ),
                          ),
                          SizedBox(height: 8),
                          Text(
                            '+92 300 00000000',
                            textAlign: TextAlign.left,
                            style: TextStyle(
                              color: AppColors.background,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 15),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    const Expanded(
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.play_circle_fill,
                            color: AppColors.background,
                          ),
                          SizedBox(width: 8),
                          Flexible(
                            child: Text(
                              "2026 VenueNexus. All rights reserved.",
                              overflow: TextOverflow.ellipsis,
                              style: TextStyle(
                                fontSize: 14,
                                color: AppColors.background,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.end,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        const Text(
                          "Urdu/English",
                          style: TextStyle(
                            fontSize: 14,
                            color: AppColors.background,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
               // Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ElevatedButton(
                              onPressed: () {
                                showDialog(
                                  context: context,
                                  builder: (context) =>
                                      const BookingQuestionsPopup(),
                                );
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: AppColors.white,
                                foregroundColor: AppColors.primary,
                              ),
                              child: Text('Chat with AI'),
                            ),
                  ],
                ),
              ],
            ),
        ],
      ),
    );
  }
}

// BOOKING POPUP
class BookingQuestionsPopup extends StatefulWidget {
  const BookingQuestionsPopup({super.key});

  @override
  State<BookingQuestionsPopup> createState() =>
      _BookingQuestionsPopupState();
}

class _BookingQuestionsPopupState extends State<BookingQuestionsPopup> {
  String selectedEvent = 'Wedding';
  final TextEditingController guestsController = TextEditingController();
  final TextEditingController nameController = TextEditingController();
  final TextEditingController phoneController = TextEditingController();
  String selectedArrangement = 'Indoor';
  DateTime? selectedDate;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.white,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
      ),
      title: const Text(
        'Apni Details Batayen',
        textAlign: TextAlign.left,
        style: TextStyle(
          color: AppColors.primary,
          fontWeight: FontWeight.bold,
        ),
      ),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              '1. What event do you want?',
              textAlign: TextAlign.left,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.charcoal,
              ),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: selectedEvent,
              items: ['Wedding', 'Mehndi', 'Barat', 'Walima', 'Birthday', 'Nikkah', 'Other']
                  .map(
                    (e) => DropdownMenuItem(
                      value: e,
                      child: Text(e),
                    ),
                  )
                  .toList(),
              onChanged: (v) {
                setState(() {
                  selectedEvent = v!;
                });
              },
            ),
            const SizedBox(height: 16),
            const Text(
              '2. How many guests / Mehman honge?',
              textAlign: TextAlign.left,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.charcoal,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: guestsController,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                hintText: 'e.g. 500',
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              '3. Arrangement kahan chahiye?',
              textAlign: TextAlign.left,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.charcoal,
              ),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: RadioListTile(
                    title: const Text('Indoor'),
                    value: 'Indoor',
                    groupValue: selectedArrangement,
                    activeColor: AppColors.primary,
                    contentPadding: EdgeInsets.zero,
                    onChanged: (v) {
                      setState(() {
                        selectedArrangement = v!;
                      });
                    },
                  ),
                ),
                Expanded(
                  child: RadioListTile(
                    title: const Text('Outdoor'),
                    value: 'Outdoor',
                    groupValue: selectedArrangement,
                    activeColor: AppColors.primary,
                    contentPadding: EdgeInsets.zero,
                    onChanged: (v) {
                      setState(() {
                        selectedArrangement = v!;
                      });
                    },
                  ),
                ),
              ],
            ),
            const SizedBox(height: 8),
            const Text(
              '4. Date konsi hai?',
              textAlign: TextAlign.left,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.charcoal,
              ),
            ),
            const SizedBox(height: 8),
            InkWell(
              onTap: () async {
                DateTime? picked = await showDatePicker(
                  context: context,
                  firstDate: DateTime.now(),
                  lastDate: DateTime(2030),
                  initialDate: DateTime.now(),
                );
                if (picked != null) {
                  setState(() {
                    selectedDate = picked;
                  });
                }
              },
              child: Container(
                width: double.infinity,
                alignment: Alignment.centerLeft,
                padding: const EdgeInsets.all(14),
                decoration: BoxDecoration(
                  color: AppColors.inputBackground,
                  border: Border.all(
                    color: AppColors.lightGrey,
                  ),
                  borderRadius: BorderRadius.circular(9),
                ),
                child: Text(
                  selectedDate == null
                      ? 'Date Select Karein'
                      : '${selectedDate!.day}/${selectedDate!.month}/${selectedDate!.year}',
                  textAlign: TextAlign.left,
                  style: const TextStyle(
                    color: AppColors.charcoal,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            const Text(
              '5. Apna Naam aur Number?',
              textAlign: TextAlign.left,
              style: TextStyle(
                fontWeight: FontWeight.bold,
                color: AppColors.charcoal,
              ),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                hintText: 'Apna Naam',
              ),
            ),
            const SizedBox(height: 10),
            TextField(
              controller: phoneController,
              keyboardType: TextInputType.phone,
              decoration: const InputDecoration(
                hintText: '03xx-xxxxxxx',
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);
          },
          child: const Text('Cancel'),
        ),
        ElevatedButton(
          onPressed: () {
            Navigator.pop(context);
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(
                content: Text(
                  'Request Send Ho Gayi! Hum aap se rabta karenge.',
                ),
              ),
            );
          },
          child: const Text('Submit'),
        ),
      ],
    );
  }
}