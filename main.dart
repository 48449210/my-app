import 'package:flutter/material.dart';

void main() {
  runApp(const EstateEaseApp());
}

class EstateEaseApp extends StatelessWidget {
  const EstateEaseApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EstateEase',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        scaffoldBackgroundColor: const Color(0xFFF9FAFC),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF1E5BD7),
        ),
      ),
      home: const LoginScreen(),
    );
  }
}

class Property {
  final String title;
  final String location;
  final String price;
  final String image;
  final String status;
  final int beds;
  final int baths;
  final int area;
  final String description;

  Property({
    required this.title,
    required this.location,
    required this.price,
    required this.image,
    required this.status,
    required this.beds,
    required this.baths,
    required this.area,
    required this.description,
  });
}

final List<Property> propertyList = [
  Property(
    title: 'Skyline Modern Villa',
    location: 'Westside, Los Angeles, CA',
    price: '\$1,250,000',
    image: 'https://images.unsplash.com/photo-1613977257363-707ba9348227',
    status: 'For Sale',
    beds: 4,
    baths: 3,
    area: 3200,
    description:
        'This stunning contemporary villa offers luxury living, floor-to-ceiling windows, a private backyard, smart home features and a spacious garage.',
  ),
  Property(
    title: 'Modern Apartment in Canary Wharf',
    location: 'Marsh Wall, London E14',
    price: '£2,500/mo',
    image: 'https://images.unsplash.com/photo-1560448204-e02f11c3d0e2',
    status: 'New',
    beds: 2,
    baths: 2,
    area: 950,
    description:
        'A modern apartment close to transport, shopping centres and restaurants. Suitable for professionals and small families.',
  ),
  Property(
    title: 'Luxury Penthouse Suite',
    location: 'South Kensington, London SW7',
    price: '£4,800/mo',
    image: 'https://images.unsplash.com/photo-1600585154340-be6161a56a0c',
    status: 'Verified',
    beds: 3,
    baths: 3,
    area: 1420,
    description:
        'Premium penthouse with open plan layout, city views, modern kitchen, secure entry and convenient access to central London.',
  ),
  Property(
    title: 'Contemporary Studio',
    location: 'Shoreditch, London EC2',
    price: '£1,850/mo',
    image: 'https://images.unsplash.com/photo-1505693416388-ac5ce068fe85',
    status: 'Available',
    beds: 1,
    baths: 1,
    area: 550,
    description:
        'Compact and stylish studio apartment designed for students and young professionals seeking city convenience.',
  ),
];

class AppState {
  static final List<Property> savedProperties = [];
}

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: ListView(
            children: [
              const SizedBox(height: 50),
              const Icon(Icons.home_rounded,
                  size: 80, color: Color(0xFF1E5BD7)),
              const SizedBox(height: 24),
              const Center(
                child: Text(
                  'Welcome Back',
                  style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                ),
              ),
              const SizedBox(height: 8),
              const Center(
                child: Text(
                  'Access your saved listings and manage\nyour property bookings.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 16),
                ),
              ),
              const SizedBox(height: 40),
              appTextField(
                  'Email Address', Icons.email_outlined, 'name@example.com'),
              const SizedBox(height: 18),
              appTextField('Password', Icons.lock_outline, '••••••••',
                  obscure: true),
              const SizedBox(height: 30),
              primaryButton(
                text: 'Login',
                icon: Icons.arrow_forward,
                onTap: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (_) => const MainNavigation()),
                  );
                },
              ),
              const SizedBox(height: 26),
              const Center(child: Text('OR CONTINUE WITH')),
              const SizedBox(height: 16),
              Row(
                children: [
                  Expanded(child: outlineButton('Google')),
                  const SizedBox(width: 12),
                  Expanded(child: outlineButton('Apple')),
                ],
              ),
              const SizedBox(height: 40),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const SignUpScreen()),
                  );
                },
                child: const Text("Don't have an account? Sign Up"),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SignUpScreen extends StatelessWidget {
  const SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Create Account')),
      body: Padding(
        padding: const EdgeInsets.all(28),
        child: ListView(
          children: [
            const Icon(Icons.diamond_outlined,
                size: 78, color: Color(0xFF1E5BD7)),
            const SizedBox(height: 18),
            const Center(
              child: Text(
                'Join EstateEase',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
            ),
            const Center(
              child: Text(
                'Find your perfect home and book\ninspections with ease.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey),
              ),
            ),
            const SizedBox(height: 34),
            appTextField(
                'Full Name', Icons.person_outline, 'Enter your full name'),
            const SizedBox(height: 18),
            appTextField(
                'Email Address', Icons.email_outlined, 'name@example.com'),
            const SizedBox(height: 18),
            appTextField(
                'Password', Icons.lock_outline, 'Create a strong password',
                obscure: true),
            const SizedBox(height: 30),
            primaryButton(
              text: 'Create Account',
              onTap: () {
                Navigator.pushReplacement(
                  context,
                  MaterialPageRoute(builder: (_) => const MainNavigation()),
                );
              },
            ),
            const SizedBox(height: 24),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Already have an account? Login'),
            ),
          ],
        ),
      ),
    );
  }
}

class MainNavigation extends StatefulWidget {
  const MainNavigation({super.key});

  @override
  State<MainNavigation> createState() => _MainNavigationState();
}

class _MainNavigationState extends State<MainNavigation> {
  int index = 0;

  void refresh() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomeScreen(onChanged: refresh),
      SavedScreen(onChanged: refresh),
      const ProfileScreen(),
    ];

    return Scaffold(
      body: pages[index],
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) {
          setState(() => index = value);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), label: 'Home'),
          NavigationDestination(
              icon: Icon(Icons.bookmark_border), label: 'Saved'),
          NavigationDestination(
              icon: Icon(Icons.person_outline), label: 'Profile'),
        ],
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  final VoidCallback onChanged;

  const HomeScreen({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Row(
            children: [
              Expanded(
                child: Text(
                  'Hi, Alex\nDiscover your home',
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                ),
              ),
              CircleAvatar(child: Icon(Icons.person)),
            ],
          ),
          const SizedBox(height: 20),
          searchBox(),
          const SizedBox(height: 16),
          Row(
            children: [
              chip('Buy', selected: true),
              const SizedBox(width: 12),
              chip('Rent'),
            ],
          ),
          const SizedBox(height: 24),
          Row(
            children: [
              const Expanded(
                child: Text(
                  'Recommended',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
              ),
              TextButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (_) => SearchResultsScreen(onChanged: onChanged),
                    ),
                  );
                },
                child: const Text('See all'),
              ),
            ],
          ),
          ...propertyList.take(2).map(
                (p) => PropertyCard(property: p, onChanged: onChanged),
              ),
        ],
      ),
    );
  }
}

class SearchResultsScreen extends StatelessWidget {
  final VoidCallback onChanged;

  const SearchResultsScreen({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('London, UK'),
        actions: [
          IconButton(
            icon: const Icon(Icons.tune),
            onPressed: () {},
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(18),
        children: [
          const Text(
            '4 Properties found',
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
          ),
          const Text('Nearby within 5 miles',
              style: TextStyle(color: Colors.grey)),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            children: [
              chip('£1.5k - £5k'),
              chip('Apartment'),
              chip('2+ Bedrooms'),
              chip('Parking'),
            ],
          ),
          const SizedBox(height: 14),
          ...propertyList.map(
            (p) => PropertyCard(property: p, onChanged: onChanged),
          ),
        ],
      ),
    );
  }
}

class PropertyCard extends StatelessWidget {
  final Property property;
  final VoidCallback onChanged;

  const PropertyCard({
    super.key,
    required this.property,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isSaved = AppState.savedProperties.contains(property);

    return Card(
      margin: const EdgeInsets.only(bottom: 18),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
      clipBehavior: Clip.antiAlias,
      elevation: 3,
      child: InkWell(
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => PropertyDetailsScreen(
                property: property,
                onChanged: onChanged,
              ),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Image.network(
                  property.image,
                  height: 180,
                  width: double.infinity,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: 12,
                  left: 12,
                  child: label(property.status),
                ),
                Positioned(
                  top: 8,
                  right: 8,
                  child: CircleAvatar(
                    backgroundColor: Colors.white,
                    child: IconButton(
                      icon: Icon(
                        isSaved ? Icons.favorite : Icons.favorite_border,
                        color: isSaved ? Colors.red : Colors.black54,
                      ),
                      onPressed: () {
                        if (isSaved) {
                          AppState.savedProperties.remove(property);
                        } else {
                          AppState.savedProperties.add(property);
                        }
                        onChanged();
                      },
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.all(14),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    property.price,
                    style: const TextStyle(
                      color: Color(0xFF1E5BD7),
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    property.title,
                    style: const TextStyle(
                        fontSize: 19, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 4),
                  Row(
                    children: [
                      const Icon(Icons.location_on_outlined, size: 17),
                      Expanded(child: Text(property.location)),
                    ],
                  ),
                  const Divider(),
                  Row(
                    children: [
                      iconText(Icons.bed_outlined, '${property.beds} Beds'),
                      const SizedBox(width: 14),
                      iconText(
                          Icons.bathtub_outlined, '${property.baths} Baths'),
                      const SizedBox(width: 14),
                      iconText(Icons.square_foot, '${property.area} sqft'),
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

class PropertyDetailsScreen extends StatelessWidget {
  final Property property;
  final VoidCallback onChanged;

  const PropertyDetailsScreen({
    super.key,
    required this.property,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isSaved = AppState.savedProperties.contains(property);

    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: ListView(
              children: [
                Stack(
                  children: [
                    Image.network(
                      property.image,
                      height: 310,
                      width: double.infinity,
                      fit: BoxFit.cover,
                    ),
                    Positioned(
                      top: 45,
                      left: 16,
                      child: CircleAvatar(
                        backgroundColor: Colors.white,
                        child: IconButton(
                          icon: const Icon(Icons.arrow_back),
                          onPressed: () => Navigator.pop(context),
                        ),
                      ),
                    ),
                    Positioned(
                      bottom: 20,
                      left: 20,
                      child: label(property.status.toUpperCase()),
                    ),
                  ],
                ),
                Padding(
                  padding: const EdgeInsets.all(22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(
                            child: Text(
                              property.title,
                              style: const TextStyle(
                                fontSize: 30,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                          Text(
                            property.price,
                            style: const TextStyle(
                              color: Color(0xFF1E5BD7),
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Row(
                        children: [
                          const Icon(Icons.location_on_outlined),
                          Expanded(child: Text(property.location)),
                        ],
                      ),
                      const SizedBox(height: 22),
                      Row(
                        children: [
                          detailBox(
                              Icons.bed_outlined, '${property.beds}', 'BEDS'),
                          detailBox(Icons.bathtub_outlined, '${property.baths}',
                              'BATHS'),
                          detailBox(Icons.square_foot, '${property.area}',
                              'SQFT AREA'),
                        ],
                      ),
                      const SizedBox(height: 26),
                      const Text(
                        'About this property',
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        property.description,
                        style: const TextStyle(fontSize: 16, height: 1.5),
                      ),
                      const SizedBox(height: 24),
                      const Text(
                        'Top Features',
                        style: TextStyle(
                            fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                      const SizedBox(height: 12),
                      Wrap(
                        spacing: 12,
                        runSpacing: 12,
                        children: [
                          feature(Icons.pool, 'Private Pool'),
                          feature(Icons.wifi, 'Smart Home'),
                          feature(Icons.security, '24/7 Security'),
                          feature(Icons.garage, 'Garage'),
                        ],
                      ),
                      const SizedBox(height: 24),
                      Card(
                        child: ListTile(
                          leading:
                              const CircleAvatar(child: Icon(Icons.person)),
                          title: const Text('Sarah Jenkins'),
                          subtitle: const Text('Lead Realtor'),
                          trailing: TextButton(
                            onPressed: () {},
                            child: const Text('Contact'),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: Colors.black12)),
            ),
            child: Row(
              children: [
                OutlinedButton.icon(
                  onPressed: () {
                    if (isSaved) {
                      AppState.savedProperties.remove(property);
                    } else {
                      AppState.savedProperties.add(property);
                    }
                    onChanged();
                    Navigator.pop(context);
                  },
                  icon: Icon(isSaved ? Icons.favorite : Icons.favorite_border),
                  label: Text(isSaved ? 'Saved' : 'Save'),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: primaryButton(
                    text: 'Book Inspection',
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) =>
                              BookInspectionScreen(property: property),
                        ),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class BookInspectionScreen extends StatefulWidget {
  final Property property;

  const BookInspectionScreen({super.key, required this.property});

  @override
  State<BookInspectionScreen> createState() => _BookInspectionScreenState();
}

class _BookInspectionScreenState extends State<BookInspectionScreen> {
  final name = TextEditingController();
  final email = TextEditingController();
  final date = TextEditingController();
  final message = TextEditingController();

  @override
  void dispose() {
    name.dispose();
    email.dispose();
    date.dispose();
    message.dispose();
    super.dispose();
  }

  void submit() {
    if (name.text.isEmpty || email.text.isEmpty || date.text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please fill name, email and date')),
      );
      return;
    }

    Navigator.pushReplacement(
      context,
      MaterialPageRoute(
        builder: (_) => BookingConfirmationScreen(
          property: widget.property,
          date: date.text,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Book Inspection'),
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            shape:
                RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
            child: ListTile(
              leading: ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: Image.network(
                  widget.property.image,
                  height: 72,
                  width: 86,
                  fit: BoxFit.cover,
                ),
              ),
              title: Text(
                widget.property.price,
                style: const TextStyle(
                  color: Color(0xFF1E5BD7),
                  fontWeight: FontWeight.bold,
                ),
              ),
              subtitle: Text(widget.property.title),
            ),
          ),
          const SizedBox(height: 24),
          const Text(
            'Inspection Details',
            style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
          ),
          const Text(
            'Fill in your information to schedule a viewing.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          appTextField('Full Name', Icons.person_outline, 'John Doe',
              controller: name),
          const SizedBox(height: 16),
          appTextField(
              'Email Address', Icons.email_outlined, 'john@example.com',
              controller: email),
          const SizedBox(height: 16),
          appTextField(
              'Preferred Date', Icons.calendar_today, 'October 24, 2026',
              controller: date),
          const SizedBox(height: 16),
          TextField(
            controller: message,
            maxLines: 4,
            decoration: InputDecoration(
              labelText: 'Message Optional',
              hintText: "Anything specific you'd like to see?",
              prefixIcon: const Icon(Icons.message_outlined),
              border:
                  OutlineInputBorder(borderRadius: BorderRadius.circular(18)),
            ),
          ),
          const SizedBox(height: 20),
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: const Color(0xFFEFF4FF),
              borderRadius: BorderRadius.circular(18),
            ),
            child: const Text(
              'Your request will be sent directly to the agent. They will contact you within 24 hours to confirm the time.',
            ),
          ),
          const SizedBox(height: 24),
          primaryButton(text: 'Submit Request', onTap: submit),
        ],
      ),
    );
  }
}

class BookingConfirmationScreen extends StatelessWidget {
  final Property property;
  final String date;

  const BookingConfirmationScreen({
    super.key,
    required this.property,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(28),
          child: Column(
            children: [
              const SizedBox(height: 50),
              const Icon(Icons.check_circle_outline,
                  size: 95, color: Colors.cyan),
              const SizedBox(height: 24),
              const Text(
                'Inspection Booked!',
                style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 8),
              const Text(
                'The agent will contact you shortly to\nconfirm the appointment.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.grey, fontSize: 16),
              ),
              const SizedBox(height: 34),
              Card(
                shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(20)),
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    children: [
                      ListTile(
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(10),
                          child: Image.network(
                            property.image,
                            width: 70,
                            height: 70,
                            fit: BoxFit.cover,
                          ),
                        ),
                        title: Text(property.title),
                        subtitle:
                            Text('${property.location}\n${property.price}'),
                      ),
                      const Divider(),
                      ListTile(
                        leading: const Icon(Icons.calendar_today),
                        title: const Text('DATE'),
                        subtitle: Text(date),
                      ),
                      const ListTile(
                        leading: Icon(Icons.access_time),
                        title: Text('TIME'),
                        subtitle: Text('10:30 AM'),
                        trailing: Text('Confirmed'),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              primaryButton(
                text: 'Back to Home',
                icon: Icons.home_outlined,
                onTap: () {
                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(builder: (_) => const MainNavigation()),
                    (route) => false,
                  );
                },
              ),
              TextButton(
                onPressed: () {},
                child: const Text('Add to My Calendar'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class SavedScreen extends StatelessWidget {
  final VoidCallback onChanged;

  const SavedScreen({super.key, required this.onChanged});

  @override
  Widget build(BuildContext context) {
    final saved = AppState.savedProperties;

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Saved Properties',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 12),
          Text('${saved.length} Properties Found'),
          const SizedBox(height: 16),
          if (saved.isEmpty)
            const Padding(
              padding: EdgeInsets.only(top: 100),
              child: Center(
                child: Text(
                  'No saved properties yet.\nGo to Home and tap the heart icon.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.grey, fontSize: 17),
                ),
              ),
            )
          else
            ...saved.map(
              (p) => PropertyCard(property: p, onChanged: onChanged),
            ),
        ],
      ),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.all(22),
        children: [
          const Text(
            'Profile',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const SizedBox(height: 22),
          const CircleAvatar(
            radius: 55,
            child: Icon(Icons.person, size: 60),
          ),
          const SizedBox(height: 14),
          const Center(
            child: Text(
              'Alexander Bennett',
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
          ),
          const Center(
            child: Text('a.bennett@estateease.com'),
          ),
          const SizedBox(height: 8),
          const Center(
            child: Chip(label: Text('Gold Member')),
          ),
          const SizedBox(height: 24),
          sectionTitle('GENERAL'),
          profileTile(Icons.calendar_today, 'My Bookings',
              'Manage your property inspections'),
          profileTile(Icons.notifications_outlined, 'Notifications',
              'Alerts for new listings'),
          profileTile(Icons.bookmark_border, 'Saved Searches',
              'Your filtered property collections'),
          sectionTitle('PREFERENCES'),
          profileTile(Icons.dark_mode_outlined, 'Appearance',
              'Light & dark mode settings'),
          profileTile(Icons.language, 'Language', 'English United States'),
          sectionTitle('FEEDBACK & SUPPORT'),
          ListTile(
            leading: const Icon(Icons.bar_chart, color: Color(0xFF1E5BD7)),
            title: const Text('User Testing Report'),
            subtitle: const Text('View implemented design improvements'),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                    builder: (_) => const UserTestingReportScreen()),
              );
            },
          ),
          profileTile(Icons.security, 'Privacy & Security',
              'Manage your data and account'),
          const SizedBox(height: 20),
          ElevatedButton.icon(
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFFFE8EF),
              foregroundColor: Colors.red,
              elevation: 0,
            ),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(builder: (_) => const LoginScreen()),
                (route) => false,
              );
            },
            icon: const Icon(Icons.logout),
            label: const Text('Log Out'),
          ),
          const SizedBox(height: 12),
          const Center(child: Text('EstateEase Version 2.1.0')),
        ],
      ),
    );
  }
}

class UserTestingReportScreen extends StatelessWidget {
  const UserTestingReportScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final feedback = [
      'Search was functional, but advanced filtering was needed.',
      'Property cards needed cleaner price and feature hierarchy.',
      'Users wanted a heart button to save homes quickly.',
      'Booking form needed to be short and simple.',
      'More spacing was needed between action buttons.',
    ];

    final changes = [
      'Advanced filtering UI added.',
      'Clean card layout implemented.',
      'Saved properties feature added.',
      'Quick booking form created.',
      'Spacing and touch areas improved.',
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('User Testing Report')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Phase 1 Analysis',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
          ),
          const Text(
            'Reviewing direct feedback from 5 users and implemented design improvements.',
            style: TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 20),
          sectionTitle('DIRECT FEEDBACK'),
          ...feedback.map((item) => Card(
                child: ListTile(
                  leading: const Icon(Icons.comment, color: Color(0xFF1E5BD7)),
                  title: Text(item),
                ),
              )),
          const SizedBox(height: 20),
          sectionTitle('IMPLEMENTED CHANGES'),
          ...changes.map((item) => Card(
                child: ListTile(
                  leading: const Icon(Icons.check_circle_outline,
                      color: Colors.green),
                  title: Text(item),
                ),
              )),
        ],
      ),
    );
  }
}

Widget appTextField(
  String label,
  IconData icon,
  String hint, {
  bool obscure = false,
  TextEditingController? controller,
}) {
  return TextField(
    controller: controller,
    obscureText: obscure,
    decoration: InputDecoration(
      labelText: label,
      hintText: hint,
      prefixIcon: Icon(icon),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(18),
      ),
    ),
  );
}

Widget primaryButton({
  required String text,
  required VoidCallback onTap,
  IconData? icon,
}) {
  return ElevatedButton.icon(
    style: ElevatedButton.styleFrom(
      backgroundColor: const Color(0xFF1E5BD7),
      foregroundColor: Colors.white,
      padding: const EdgeInsets.symmetric(vertical: 16),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
    ),
    onPressed: onTap,
    icon: Icon(icon ?? Icons.arrow_forward),
    label: Text(
      text,
      style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
    ),
  );
}

Widget outlineButton(String text) {
  return OutlinedButton(
    onPressed: () {},
    style: OutlinedButton.styleFrom(
      padding: const EdgeInsets.symmetric(vertical: 14),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
    ),
    child: Text(text),
  );
}

Widget searchBox() {
  return TextField(
    decoration: InputDecoration(
      hintText: 'Search location, address...',
      prefixIcon: const Icon(Icons.search),
      filled: true,
      fillColor: Colors.white,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(22),
        borderSide: BorderSide.none,
      ),
    ),
  );
}

Widget chip(String text, {bool selected = false}) {
  return Chip(
    label: Text(text),
    backgroundColor: selected ? Colors.cyanAccent : Colors.white,
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(18)),
  );
}

Widget label(String text) {
  return Container(
    padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
    decoration: BoxDecoration(
      color: Colors.cyanAccent,
      borderRadius: BorderRadius.circular(20),
    ),
    child: Text(
      text,
      style: const TextStyle(fontWeight: FontWeight.bold),
    ),
  );
}

Widget iconText(IconData icon, String text) {
  return Row(
    children: [
      Icon(icon, size: 18, color: const Color(0xFF1E5BD7)),
      const SizedBox(width: 4),
      Text(text),
    ],
  );
}

Widget detailBox(IconData icon, String number, String title) {
  return Expanded(
    child: Container(
      margin: const EdgeInsets.only(right: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFFF0F3FF),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Column(
        children: [
          Icon(icon, color: const Color(0xFF1E5BD7)),
          const SizedBox(height: 8),
          Text(number, style: const TextStyle(fontWeight: FontWeight.bold)),
          Text(title, style: const TextStyle(fontSize: 12)),
        ],
      ),
    ),
  );
}

Widget feature(IconData icon, String text) {
  return Container(
    width: 160,
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(
      border: Border.all(color: Colors.black12),
      borderRadius: BorderRadius.circular(16),
      color: Colors.white,
    ),
    child: Row(
      children: [
        Icon(icon, color: const Color(0xFF1E5BD7)),
        const SizedBox(width: 8),
        Expanded(child: Text(text)),
      ],
    ),
  );
}

Widget sectionTitle(String title) {
  return Padding(
    padding: const EdgeInsets.only(top: 12, bottom: 8),
    child: Text(
      title,
      style: const TextStyle(
        color: Colors.grey,
        fontWeight: FontWeight.bold,
        letterSpacing: 1.4,
      ),
    ),
  );
}

Widget profileTile(IconData icon, String title, String subtitle) {
  return Card(
    child: ListTile(
      leading: Icon(icon, color: const Color(0xFF1E5BD7)),
      title: Text(title),
      subtitle: Text(subtitle),
      trailing: const Icon(Icons.chevron_right),
    ),
  );
}
