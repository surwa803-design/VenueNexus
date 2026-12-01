import 'package:material_ui/material_ui.dart';
import 'package:get/get.dart';

class HomePage extends StatelessWidget {
  HomePage({super.key});

  final Color burgundy = const Color(0xFF641B32);
  final Color cream = const Color(0xFFFAF6F1);
  final Color gold = const Color(0xFFD4AD70);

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
      backgroundColor: cream,
      appBar: AppBar(
        automaticallyImplyLeading: false,
        titleSpacing: 0,
        toolbarHeight: isMobile ? 70 : 85,
        backgroundColor: cream,
        elevation: 0,
        title: Container(
          height: isMobile ? 70 : 85,
          width: double.infinity,
          color: cream,
          padding: EdgeInsets.symmetric(horizontal: sidePadding),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                "VenueNexus",
                style: TextStyle(
                  color: burgundy,
                  fontSize: isMobile ? 22 : 30,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              if (!isMobile)
                TextButton(
                  onPressed: () {},
                  child: Text("Home"),
                ),
              if (!isMobile)
                TextButton(
                  onPressed: () {},
                  child: Text("About US"),
                ),
              if (!isMobile)
                TextButton(
                  onPressed: () {},
                  child: Text("Contact US"),
                ),
              if (!isMobile)
                TextButton(
                  onPressed: () {},
                  child: Text("Hall"),
                ),
              const Spacer(),
              TextButton(
                onPressed: () {
                  Get.toNamed('/login');
                },
                child: const Text(
                  'Log in',
                  style: TextStyle(
                    color: Colors.black87,
                    fontSize: 15,
                  ),
                ),
              ),
              const SizedBox(width: 15),
              ElevatedButton(
                onPressed: () {
                  Get.toNamed('/owner-login');
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: burgundy,
                  foregroundColor: Colors.white,
                  padding: EdgeInsets.symmetric(
                    horizontal: isMobile ? 15 : 25,
                    vertical: 18,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(8),
                  ),
                ),
                child: const Text('Hall Owner'),
              ),
            ],
          ),
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            HeroSection(
              isMobile: isMobile,isDesktop: isDesktop,sectionPadding: sectionPadding,heroTitleSize: heroTitleSize,burgundy: burgundy, gold: gold,
            ),
            HallsSection(
              isMobile: isMobile, isTablet: isTablet,  sectionPadding: sectionPadding,burgundy: burgundy,  cream: cream,
            ),
            SearchBarSection(
              isMobile: isMobile,  isTablet: isTablet,  sidePadding: sidePadding, burgundy: burgundy, cream: cream,
            ),
            AiBannerSection(
              isMobile: isMobile,  isTablet: isTablet,   sectionPadding: sectionPadding,  burgundy: burgundy,  cream: cream,
            ),
            HowBookingWorksSection(
              isMobile: isMobile,  isTablet: isTablet,  sectionPadding: sectionPadding,  burgundy: burgundy,  cream: cream,   gold: gold,
            ),
            TestimonialSection(
              isMobile: isMobile,  sectionPadding: sectionPadding,  burgundy: burgundy,   cream: cream,
            ),
            FooterSection(
              isMobile: isMobile,  sidePadding: sidePadding,  burgundy: burgundy,cream: cream,  gold: gold,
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
  final Color burgundy;
  final Color gold;

  const HeroSection({
    super.key,
    required this.isMobile,
    required this.isDesktop,
    required this.sectionPadding,
    required this.heroTitleSize,
    required this.burgundy,
    required this.gold,
  });

  @override
  Widget build(BuildContext context) {
    if (!isDesktop) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: burgundy,
            width: double.infinity,
            padding: EdgeInsets.all(sectionPadding),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "PAKISTAN'S WEDDING VENUE COMPANION",
                  style: TextStyle(
                    color: gold,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Find Your Perfect',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: heroTitleSize,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Wedding Venue',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: heroTitleSize,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Beautiful beginnings, thoughtfully planned.',
                  style: TextStyle(
                    color: gold,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  'Discover exceptional halls, explore thoughtful packages,\nand plan your celebration with a little help from AI.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Your celebration. Your language. Your VenueNexus.',
                  style: TextStyle(
                    color: gold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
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
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Expanded(
          flex: 2,
          child: Container(
            color: burgundy,
            height: 550,
            padding: const EdgeInsets.all(50),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "PAKISTAN'S WEDDING VENUE COMPANION",
                  style: TextStyle(
                    color: gold,
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 50),
                Text(
                  'Find Your Perfect',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: heroTitleSize,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  'Wedding Venue',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: heroTitleSize,
                  ),
                ),
                const SizedBox(height: 40),
                Text(
                  'Beautiful beginnings, thoughtfully planned.',
                  style: TextStyle(
                    color: gold,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Discover exceptional halls, explore thoughtful packages,\nand plan your celebration with a little help from AI.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    height: 1.6,
                  ),
                ),
                const Spacer(),
                Text(
                  'Your celebration. Your language. Your VenueNexus.',
                  style: TextStyle(
                    color: gold,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ),
        Expanded(
          flex: 3,
          child:Image.asset("assets/images/3.jpeg",
            height: 550,
            width: double.infinity,
            fit: BoxFit.cover,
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
  final Color burgundy;
  final Color cream;

  const HallsSection({
    super.key,
    required this.isMobile,
    required this.isTablet,
    required this.sectionPadding,
    required this.burgundy,
    required this.cream,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: cream,
      padding: EdgeInsets.all(sectionPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'HANDPICKED FOR YOUR BIG DAY',
            style: TextStyle(
              color: burgundy,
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
                  style: TextStyle(
                    color: burgundy,
                    fontSize: isMobile ? 22 : 32,
                  ),
                ),
              ),
              TextButton(
                onPressed: () {},
                child: Text(
                  'Explore Halls ->',
                  style: TextStyle(
                    color: burgundy,
                    fontSize: 14,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          if (isMobile || isTablet)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HallCard(
                  burgundy: burgundy,
                  image: "assets/images/1.jpeg",
                  isAsset: true,
                  title: 'Noor Wedding Lawn',
                  location: 'Bahria Town, Lahore',
                  guests: 'Up to 600 guests',
                  price: 'Rs. 2,200',
                ),
                const SizedBox(height: 20),
                HallCard(
                  burgundy: burgundy,
                  image: "assets/images/3.jpeg",
                  isAsset: true,
                  title: 'Royal Palace Banquet',
                  location: 'F-10, Islamabad',
                  guests: 'Up to 1,000 guests',
                  price: 'Rs. 2,600',
                ),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: HallCard(
                    burgundy: burgundy,
                    image: "assets/images/1.jpeg",
                    isAsset: true,
                    title: 'Noor Wedding Lawn',
                    location: 'Bahria Town, Lahore',
                    guests: 'Up to 600 guests',
                    price: 'Rs. 2,200',
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: HallCard(
                    burgundy: burgundy,
                    image: "assets/images/3.jpeg",
                    isAsset: true,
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
  final bool isAsset;
  final String title;
  final String location;
  final String guests;
  final String price;
  final Color burgundy;

  const HallCard({
    super.key,
    required this.image,
    required this.isAsset,
    required this.title,
    required this.location,
    required this.guests,
    required this.price,
    required this.burgundy,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white,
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
            child: isAsset
                ? Image.asset(
                    image,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
                    alignment: Alignment.center,
                  )
                : Image.network(
                    image,
                    height: 200,
                    width: double.infinity,
                    fit: BoxFit.cover,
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
                  style: TextStyle(
                    color: burgundy,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  location,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  guests,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Text(
                          price,
                          style: TextStyle(
                            color: burgundy,
                            fontSize: 12,
                            //fontWeight: FontWeight.bold,
                          ),
                        ),
                        const SizedBox(width: 4),
                        const Text(
                          '/ guest',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                    Text(
                      'View hall ->',
                      style: TextStyle(
                        color: burgundy,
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
  final Color burgundy;
  final Color cream;

  const SearchBarSection({
    super.key,
    required this.isMobile,
    required this.isTablet,
    required this.sidePadding,
    required this.burgundy,
    required this.cream,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: cream,
      padding: EdgeInsets.only(
        left: sidePadding,
        right: sidePadding,
        top: 20,
        bottom: 20,
      ),
      child: Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: (isMobile || isTablet)
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SearchField(
                    label: 'EVENT DATE',
                    value: '20 November 2026',
                  ),
                  const SizedBox(height: 15),
                  SearchField(
                    label: 'NUMBER OF GUESTS',
                    value: '500 guests',
                  ),
                  const SizedBox(height: 15),
                  SearchField(
                    label: 'EVENT TYPE',
                    value: 'Barat',
                  ),
                  const SizedBox(height: 15),
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: () {},
                      style: ElevatedButton.styleFrom(
                        backgroundColor: burgundy,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(
                          vertical: 15,
                        ),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8),
                        ),
                      ),
                      child: const Text('Search Halls'),
                    ),
                  ),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Expanded(
                    child: SearchField(
                      label: 'EVENT DATE',
                      value: '20 November 2026',
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: SearchField(
                      label: 'NUMBER OF GUESTS',
                      value: '500 guests',
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: SearchField(
                      label: 'EVENT TYPE',
                      value: 'Barat',
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: SizedBox(
                      width: double.infinity,
                      child: ElevatedButton(
                        onPressed: () {},
                        style: ElevatedButton.styleFrom(
                          backgroundColor: burgundy,
                          foregroundColor: Colors.white,
                          padding: const EdgeInsets.symmetric(
                            vertical: 15,
                          ),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: const Text('Search Halls'),
                      ),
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
          style: TextStyle(
            color: Colors.grey,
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
              color: Colors.grey.shade300,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(value),
              Text('v'),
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
  final Color burgundy;
  final Color cream;

  const AiBannerSection({
    super.key,
    required this.isMobile,
    required this.isTablet,
    required this.sectionPadding,
    required this.burgundy,
    required this.cream,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: cream,
      padding: EdgeInsets.symmetric(
        horizontal: sectionPadding,
        vertical: 20,
      ),
      child: Container(
        padding: EdgeInsets.all((isMobile || isTablet) ? 20 : 40),
        decoration: BoxDecoration(
          color: burgundy,
          borderRadius: BorderRadius.circular(12),
        ),
        child: (isMobile || isTablet)
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'A little guidance,',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                    ),
                  ),
                  Text(
                    'in your own language.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 28,
                    ),
                  ),
                  const SizedBox(height: 15),
                  Text(
                    'Ask about capacity, dates, menus and pricing.\nStored hall information first. Honest estimates when needed.',
                    style: TextStyle(
                      color: Colors.white,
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
                        backgroundColor: Colors.white,
                        foregroundColor: burgundy,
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
                        backgroundColor: Colors.white,
                        foregroundColor: burgundy,
                      ),
                      child: const Text('Estimate my event'),
                    ),
                  ),
                ],
              )
            : Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    flex: 2,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text(
                          'A little guidance,',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 32,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          'in your own language.',
                          style: TextStyle(
                            color: Colors.white,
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
                        Text(
                          'Ask about capacity, dates, menus and pricing.\nStored hall information first. Honest estimates when needed.',
                          style: TextStyle(
                            color: Colors.white,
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
                                  backgroundColor: Colors.white,
                                  foregroundColor: burgundy,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                ),
                                child: const Text('Ask AI Assistant'),
                              ),
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: ElevatedButton(
                                onPressed: () {},
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: Colors.white,
                                  foregroundColor: burgundy,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 16,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(8),
                                  ),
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
  final Color burgundy;
  final Color cream;
  final Color gold;

  const HowBookingWorksSection({
    super.key,
    required this.isMobile,
    required this.isTablet,
    required this.sectionPadding,
    required this.burgundy,
    required this.cream,
    required this.gold,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: cream,
      padding: EdgeInsets.all(sectionPadding),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'HOW BOOKING WORKS',
            style: TextStyle(
              color: burgundy,
              fontSize: 11,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 30),
          if (isMobile || isTablet)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '01  Find your hall',
                  style: TextStyle(
                    color: burgundy,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Explore photos, packages and dates.',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  '02  Make it yours',
                  style: TextStyle(
                    color: burgundy,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Choose your menu and arrangements.',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  '03  Request & confirm',
                  style: TextStyle(
                    color: burgundy,
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'The hall team reviews your booking.',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 13,
                  ),
                ),
              ],
            )
          else
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '01',
                        style: TextStyle(
                          color: gold,
                          fontSize: 22,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Find your hall',
                              style: TextStyle(
                                color: burgundy,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Explore photos, packages and dates.',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '02',
                        style: TextStyle(
                          color: gold,
                          fontSize: 22,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Make it yours',
                              style: TextStyle(
                                color: burgundy,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'Choose your menu and arrangements.',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 20),
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '03',
                        style: TextStyle(
                          color: gold,
                          fontSize: 22,
                        ),
                      ),
                      const SizedBox(width: 15),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Request & confirm',
                              style: TextStyle(
                                color: burgundy,
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              'The hall team reviews your booking.',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 13,
                                height: 1.5,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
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
  final Color burgundy;
  final Color cream;

  const TestimonialSection({
    super.key,
    required this.isMobile,
    required this.sectionPadding,
    required this.burgundy,
    required this.cream,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: cream,
      padding: EdgeInsets.only(
        left: sectionPadding,
        right: sectionPadding,
        bottom: 40,
      ),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(30),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              '"Everything we needed to plan our Barat, in one place."',
              style: TextStyle(
                color: burgundy,
                fontSize: isMobile ? 18 : 24,
              ),
            ),
            const SizedBox(height: 20),
            Text(
              'Ayesha & Hamza · Lahore  /  The Grand Marquee',
              style: TextStyle(
                color: Colors.grey,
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
  final Color burgundy;
  final Color cream;
  final Color gold;

  const FooterSection({
    super.key,
    required this.isMobile,
    required this.sidePadding,
    required this.burgundy,
    required this.cream,
    required this.gold,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: burgundy,
      width: double.infinity,
      padding: EdgeInsets.symmetric(
        horizontal: sidePadding,
        vertical: 20,
      ),
      child: isMobile
          ? Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "VenueNexus",
                  style: TextStyle(
                    color: cream,
                    fontSize: 20,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Beautiful beginnings. Effortless planning.\nMade for marriage halls in Pakistan.',
                  style: TextStyle(
                    color: cream,
                    fontSize: 14,
                    height: 1.6,
                  ),
                ),
                const SizedBox(height: 20),
                Text(
                  'Explore',
                  style: TextStyle(
                    color: gold,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'Marriage halls',
                  style: TextStyle(
                    color: cream,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  'Get in touch',
                  style: TextStyle(
                    color: gold,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Text(
                  'hello@venuenexus.pk',
                  style: TextStyle(
                    color: cream,
                    fontSize: 14,
                  ),
                ),
                Text(
                  '+92 300 00000000',
                  style: TextStyle(
                    color: cream,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 15),
                Text(
                  '© 2026 VenueNexus. All rights reserved.',
                  style: TextStyle(
                    color: cream,
                    fontSize: 12,
                  ),
                ),
              ],
            )
          : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 2,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "VenueNexus",
                            style: TextStyle(
                              color: cream,
                              fontSize: 20,
                              fontWeight: FontWeight.w100,
                            ),
                          ),
                          const SizedBox(height: 15),
                          Text(
                            'Beautiful beginnings. Effortless planning.\nMade for marriage halls in Pakistan.',
                            style: TextStyle(
                              color: cream,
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
                            style: TextStyle(
                              color: gold,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            'Marriage halls',
                            style: TextStyle(
                              color: cream,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Packages & menus',
                            style: TextStyle(
                              color: cream,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            'Booking process',
                            style: TextStyle(
                              color: cream,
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
                            style: TextStyle(
                              color: gold,
                              fontWeight: FontWeight.bold,
                              fontSize: 15,
                            ),
                          ),
                          const SizedBox(height: 18),
                          Text(
                            'hello@venuenexus.pk',
                            style: TextStyle(
                              color: cream,
                              fontSize: 14,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            '+92 300 00000000',
                            style: TextStyle(
                              color: cream,
                              fontSize: 14,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
    );
  }
}