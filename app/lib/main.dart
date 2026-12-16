
import 'package:flutter/material.dart';

void main() {
  runApp(const ParkingApp());
}

class ParkingApp extends StatelessWidget {
  const ParkingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Parking',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF176B52),
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F7F5),
      ),
      home: const ParkingDashboard(),
    );
  }
}

// DASHBOARD

class ParkingDashboard extends StatelessWidget {
  const ParkingDashboard({super.key});

  void showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void openScreen(BuildContext context, Widget screen) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => screen),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'PARKING',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            onPressed: () =>
                showMessage(context, 'Notifications coming soon'),
          ),
          IconButton(
            icon: const Icon(Icons.account_circle_outlined),
            onPressed: () =>
                showMessage(context, 'Account settings coming soon'),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: const Color(0xFF176B52),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'YOUR REWARDS',
                    style: TextStyle(
                      color: Colors.white70,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Row(
                    children: [
                      Icon(
                        Icons.stars_rounded,
                        color: Colors.amber,
                        size: 34,
                      ),
                      SizedBox(width: 10),
                      Text(
                        '0 Points',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 28,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  TextButton(
                    onPressed: () => showMessage(
                      context,
                      'Rewards marketplace coming soon',
                    ),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.white,
                    ),
                    child: const Text('Explore Rewards →'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 26),
            const Text(
              'What would you like to do?',
              style: TextStyle(
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 14),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 12,
              crossAxisSpacing: 12,
              childAspectRatio: 1.02,
              children: [
                DashboardTile(
                  icon: Icons.search_rounded,
                  title: 'Find Parking',
                  subtitle: 'Find a spot nearby',
                  color: const Color(0xFF176B52),
                  onTap: () => openScreen(
                    context,
                    const FindParkingScreen(),
                  ),
                ),
                DashboardTile(
                  icon: Icons.directions_car_rounded,
                  title: 'Leaving Parking',
                  subtitle: 'Announce departure',
                  color: const Color(0xFF2875B8),
                  onTap: () => openScreen(
                    context,
                    const LeavingParkingScreen(),
                  ),
                ),
                DashboardTile(
                  icon: Icons.home_work_rounded,
                  title: 'Rent My Space',
                  subtitle: 'List private parking',
                  color: const Color(0xFF8A5BB7),
                  onTap: () => openScreen(
                    context,
                    const RentMySpaceScreen(),
                  ),
                ),
                DashboardTile(
                  icon: Icons.storefront_rounded,
                  title: 'Business Offers',
                  subtitle: 'Manage promotions',
                  color: const Color(0xFFE18A32),
                  onTap: () => showMessage(
                    context,
                    'Business features coming soon',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Card(
              color: Colors.white,
              child: ListTile(
                leading: const Icon(
                  Icons.card_giftcard,
                  color: Color(0xFF176B52),
                  size: 30,
                ),
                title: const Text(
                  'Rewards Marketplace',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text(
                  'Redeem points for local business offers',
                ),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => showMessage(
                  context,
                  'Rewards marketplace coming soon',
                ),
              ),
            ),
            const SizedBox(height: 24),
            const Center(
              child: Text(
                'PARK SMART • EARN REWARDS',
                style: TextStyle(
                  color: Colors.black45,
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// FIND PARKING SCREEN

class FindParkingScreen extends StatefulWidget {
  const FindParkingScreen({super.key});

  @override
  State<FindParkingScreen> createState() => _FindParkingScreenState();
}

class _FindParkingScreenState extends State<FindParkingScreen> {
  final TextEditingController searchController =
      TextEditingController();

  String selectedType = 'All';

  final List<ParkingListing> listings = const [
    ParkingListing(
      type: 'Street Parking',
      neighborhood: 'Mission District',
      address: 'Valencia Street, San Francisco',
      detail: 'Driver announcing departure',
      price: 'Free',
      icon: Icons.directions_car,
      color: Color(0xFF2875B8),
    ),
    ParkingListing(
      type: 'Private Parking',
      neighborhood: 'SoMa',
      address: 'Near 2nd Street, San Francisco',
      detail: 'Private driveway listing',
      price: '\$15 / hour',
      icon: Icons.home_work,
      color: Color(0xFF8A5BB7),
    ),
    ParkingListing(
      type: 'Street Parking',
      neighborhood: 'North Beach',
      address: 'Columbus Avenue, San Francisco',
      detail: 'Driver announcing departure',
      price: 'Free',
      icon: Icons.directions_car,
      color: Color(0xFF2875B8),
    ),
    ParkingListing(
      type: 'Private Parking',
      neighborhood: 'Pacific Heights',
      address: 'Near Fillmore Street, San Francisco',
      detail: 'Private garage listing',
      price: '\$20 / hour',
      icon: Icons.home_work,
      color: Color(0xFF8A5BB7),
    ),
  ];

  List<ParkingListing> get filteredListings {
    final query = searchController.text.toLowerCase().trim();

    // Combine the original demo listings with spaces created by users.
    final allListings = [
      ...listings,
      ...ParkingListing.userCreatedListings,
    ];

    return allListings.where((listing) {
      final matchesType =
          selectedType == 'All' || listing.type == selectedType;

      final matchesSearch =
          listing.neighborhood.toLowerCase().contains(query) ||
          listing.address.toLowerCase().contains(query) ||
          listing.detail.toLowerCase().contains(query);

      return matchesType && matchesSearch;
    }).toList();
  }

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = filteredListings;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Find Parking'),
        backgroundColor: const Color(0xFF176B52),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Find a Parking Spot',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Explore street parking opportunities and private parking spaces in San Francisco.',
            ),
            const SizedBox(height: 20),
            TextField(
              controller: searchController,
              onChanged: (_) => setState(() {}),
              decoration: InputDecoration(
                hintText: 'Search street or neighborhood',
                prefixIcon: const Icon(Icons.search),
                filled: true,
                fillColor: Colors.white,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'Parking Type',
              style: TextStyle(fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 8,
              children: [
                _filterChip('All'),
                _filterChip('Street Parking'),
                _filterChip('Private Parking'),
              ],
            ),
            const SizedBox(height: 20),
            Text(
              '${results.length} parking listings',
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 16,
              ),
            ),
            const SizedBox(height: 12),
            if (results.isEmpty)
              const Padding(
                padding: EdgeInsets.all(25),
                child: Center(
                  child: Text(
                    'No matching parking listings found.',
                    textAlign: TextAlign.center,
                  ),
                ),
              )
            else
              ...results.map(
                (listing) => ParkingListingCard(
                  listing: listing,
                ),
              ),
            const SizedBox(height: 16),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.amber.shade50,
                borderRadius: BorderRadius.circular(10),
              ),
              child: const Text(
                'Demo listings only. These are not live parking offers.',
                style: TextStyle(fontSize: 12),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _filterChip(String type) {
    return ChoiceChip(
      label: Text(type),
      selected: selectedType == type,
      onSelected: (_) {
        setState(() {
          selectedType = type;
        });
      },
    );
  }
}

// PARKING LISTING DATA

class ParkingListing {
  // Shared in-memory storage for listings created in this app session.
  static final List<ParkingListing> userCreatedListings = [];

  final String type;
  final String neighborhood;
  final String address;
  final String detail;
  final String price;
  final IconData icon;
  final Color color;

  const ParkingListing({
    required this.type,
    required this.neighborhood,
    required this.address,
    required this.detail,
    required this.price,
    required this.icon,
    required this.color,
  });
}

class ParkingListingCard extends StatelessWidget {
  final ParkingListing listing;

  const ParkingListingCard({
    super.key,
    required this.listing,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: const EdgeInsets.only(bottom: 12),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: listing.color.withValues(alpha: 0.12),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(
                listing.icon,
                color: listing.color,
                size: 27,
              ),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    listing.type,
                    style: TextStyle(
                      color: listing.color,
                      fontWeight: FontWeight.bold,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    listing.neighborhood,
                    style: const TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  Text(
                    listing.address,
                    style: const TextStyle(fontSize: 12),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    listing.detail,
                    style: const TextStyle(
                      color: Colors.black54,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            Text(
              listing.price,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 13,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// LEAVING PARKING SCREEN

class LeavingParkingScreen extends StatefulWidget {
  const LeavingParkingScreen({super.key});

  @override
  State<LeavingParkingScreen> createState() =>
      _LeavingParkingScreenState();
}

class _LeavingParkingScreenState extends State<LeavingParkingScreen> {
  final TextEditingController streetController =
      TextEditingController();

  final TextEditingController crossStreetController =
      TextEditingController();

  String selectedNeighborhood = 'Mission District';

  bool announced = false;

  final List<String> neighborhoods = [
    'Mission District',
    'SoMa',
    'North Beach',
    'Pacific Heights',
    'Castro',
    'Marina District',
    'Richmond District',
    'Sunset District',
    'Tenderloin',
    'Financial District',
  ];

  @override
  void dispose() {
    streetController.dispose();
    crossStreetController.dispose();
    super.dispose();
  }

  void announceDeparture() {
    if (streetController.text.trim().isEmpty ||
        crossStreetController.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text(
            'Please enter the street and nearest cross street.',
          ),
        ),
      );
      return;
    }

    setState(() {
      announced = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Leaving Parking'),
        backgroundColor: const Color(0xFF2875B8),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Announce Your Departure',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Let nearby drivers know that you are leaving your public street parking spot.',
              style: TextStyle(
                fontSize: 15,
                color: Colors.black54,
              ),
            ),
            const SizedBox(height: 24),
            if (!announced) ...[
              TextField(
                controller: streetController,
                decoration: InputDecoration(
                  labelText: 'Street name',
                  hintText: 'Example: Valencia Street',
                  prefixIcon: const Icon(Icons.location_on_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              TextField(
                controller: crossStreetController,
                decoration: InputDecoration(
                  labelText: 'Nearest cross street',
                  hintText: 'Example: 18th Street',
                  prefixIcon: const Icon(Icons.add_road),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: selectedNeighborhood,
                decoration: InputDecoration(
                  labelText: 'Neighborhood',
                  prefixIcon: const Icon(Icons.map_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: neighborhoods.map((neighborhood) {
                  return DropdownMenuItem<String>(
                    value: neighborhood,
                    child: Text(neighborhood),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedNeighborhood = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: announceDeparture,
                  icon: const Icon(Icons.campaign),
                  label: const Text(
                    'Announce Departure',
                    style: TextStyle(fontSize: 16),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2875B8),
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ] else ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: 55,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Departure Announced!',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      '${streetController.text}, ${crossStreetController.text}',
                      textAlign: TextAlign.center,
                    ),
                    Text(selectedNeighborhood),
                    const SizedBox(height: 20),
                    const Text(
                      '+5 Points',
                      style: TextStyle(
                        fontSize: 28,
                        fontWeight: FontWeight.bold,
                        color: Colors.green,
                      ),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'You earned 5 points for announcing your departure. '
                      'You can earn another 5 points when a driver confirms '
                      'they obtained your spot.',
                      textAlign: TextAlign.center,
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 12),
            const Text(
              'How it works',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const ListTile(
              leading: Icon(Icons.looks_one, color: Colors.blue),
              title: Text('Announce your departure'),
              subtitle: Text('Earn 5 points automatically.'),
            ),
            const ListTile(
              leading: Icon(Icons.looks_two, color: Colors.blue),
              title: Text('Another driver confirms'),
              subtitle: Text('Earn 5 additional points.'),
            ),
            const SizedBox(height: 12),
            const Text(
              'Demo version: announcements are not yet shared with other '
              'drivers. Points are displayed locally and are not saved '
              'to an account.',
              style: TextStyle(
                color: Colors.black54,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// RENT MY SPACE SCREEN

class RentMySpaceScreen extends StatefulWidget {
  const RentMySpaceScreen({super.key});

  @override
  State<RentMySpaceScreen> createState() => _RentMySpaceScreenState();
}

class _RentMySpaceScreenState extends State<RentMySpaceScreen> {
  final TextEditingController addressController =
      TextEditingController();

  final TextEditingController priceController =
      TextEditingController();

  final TextEditingController descriptionController =
      TextEditingController();

  String selectedNeighborhood = 'Mission District';
  String selectedRate = 'Per hour';
  bool listingCreated = false;

  final List<String> neighborhoods = [
    'Mission District',
    'SoMa',
    'North Beach',
    'Pacific Heights',
    'Castro',
    'Marina District',
    'Richmond District',
    'Sunset District',
    'Tenderloin',
    'Financial District',
  ];

  @override
  void dispose() {
    addressController.dispose();
    priceController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  void createListing() {
    final address = addressController.text.trim();
    final price = double.tryParse(priceController.text.trim());

    if (address.isEmpty || price == null || price <= 0) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Enter a parking address and a valid price.'),
        ),
      );
      return;
    }

    final description = descriptionController.text.trim();

    // Add the new private space to the shared listings collection.
    ParkingListing.userCreatedListings.add(
      ParkingListing(
        type: 'Private Parking',
        neighborhood: selectedNeighborhood,
        address: address,
        detail: description.isEmpty
            ? 'Private parking space available'
            : description,
        price:
            '\$${priceController.text.trim()} / ${selectedRate == 'Per hour' ? 'hour' : 'day'}',
        icon: Icons.home_work,
        color: const Color(0xFF8A5BB7),
      ),
    );

    setState(() {
      listingCreated = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rent My Space'),
        backgroundColor: const Color(0xFF8A5BB7),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'List Your Parking Space',
              style: TextStyle(
                fontSize: 23,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'Offer a private driveway, garage, or other parking space to drivers in San Francisco.',
              style: TextStyle(color: Colors.black54),
            ),
            const SizedBox(height: 24),
            if (!listingCreated) ...[
              TextField(
                controller: addressController,
                decoration: InputDecoration(
                  labelText: 'Parking address',
                  hintText: 'Street address and unit, if applicable',
                  prefixIcon: const Icon(Icons.location_on_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: selectedNeighborhood,
                decoration: InputDecoration(
                  labelText: 'Neighborhood',
                  prefixIcon: const Icon(Icons.map_outlined),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: neighborhoods.map((neighborhood) {
                  return DropdownMenuItem<String>(
                    value: neighborhood,
                    child: Text(neighborhood),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedNeighborhood = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 16),
              TextField(
                controller: priceController,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                decoration: InputDecoration(
                  labelText: 'Rental price in dollars',
                  hintText: 'Example: 15',
                  prefixIcon: const Icon(Icons.attach_money),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              DropdownButtonFormField<String>(
                initialValue: selectedRate,
                decoration: InputDecoration(
                  labelText: 'Price is charged',
                  prefixIcon: const Icon(Icons.schedule),
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                items: const [
                  DropdownMenuItem(
                    value: 'Per hour',
                    child: Text('Per hour'),
                  ),
                  DropdownMenuItem(
                    value: 'Per day',
                    child: Text('Per day'),
                  ),
                ],
                onChanged: (value) {
                  if (value != null) {
                    setState(() {
                      selectedRate = value;
                    });
                  }
                },
              ),
              const SizedBox(height: 16),
              TextField(
                controller: descriptionController,
                maxLines: 3,
                decoration: InputDecoration(
                  labelText: 'Description (optional)',
                  hintText:
                      'Describe the space, access, and any restrictions.',
                  alignLabelWithHint: true,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton.icon(
                  onPressed: createListing,
                  icon: const Icon(Icons.add_business),
                  label: const Text(
                    'Create Parking Listing',
                    style: TextStyle(fontSize: 16),
                  ),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF8A5BB7),
                    foregroundColor: Colors.white,
                  ),
                ),
              ),
            ] else ...[
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  color: Colors.green.shade50,
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    const Icon(
                      Icons.check_circle,
                      color: Colors.green,
                      size: 55,
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'Parking Listing Created!',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 16),
                    Text(
                      addressController.text.trim(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(selectedNeighborhood),
                    const SizedBox(height: 8),
                    Text(
                      '\$${priceController.text.trim()} ${selectedRate.toLowerCase()}',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF8A5BB7),
                      ),
                    ),
                    if (descriptionController.text.trim().isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        descriptionController.text.trim(),
                        textAlign: TextAlign.center,
                      ),
                    ],
                    const SizedBox(height: 16),
                    const Text(
                      'Your listing has been added to Find Parking for this app session. It is not yet published to other drivers and no payments are collected.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Colors.black54,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton(
                      onPressed: () {
                        setState(() {
                          listingCreated = false;
                          addressController.clear();
                          priceController.clear();
                          descriptionController.clear();
                          selectedNeighborhood = 'Mission District';
                          selectedRate = 'Per hour';
                        });
                      },
                      child: const Text('Create Another Listing'),
                    ),
                  ],
                ),
              ),
            ],
            const SizedBox(height: 24),
            const Divider(),
            const SizedBox(height: 12),
            const Text(
              'How private parking rentals work',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const ListTile(
              leading: Icon(
                Icons.looks_one,
                color: Color(0xFF8A5BB7),
              ),
              title: Text('List your private space'),
              subtitle: Text(
                'Set the location, price, and rental details.',
              ),
            ),
            const ListTile(
              leading: Icon(
                Icons.looks_two,
                color: Color(0xFF8A5BB7),
              ),
              title: Text('A driver books your space'),
              subtitle: Text(
                'The driver pays according to your rental terms.',
              ),
            ),
            const ListTile(
              leading: Icon(
                Icons.stars,
                color: Color(0xFF8A5BB7),
              ),
              title: Text('Earn from your space'),
              subtitle: Text(
                'The app is designed to collect a 5% commission from the rental payment.',
              ),
            ),
            const Text(
              'Demo version: listings are stored only during this app session. Account storage, booking, electronic payments, and the 5% commission are not connected yet.',
              style: TextStyle(
                color: Colors.black54,
                fontSize: 12,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// DASHBOARD TILE

class DashboardTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;
  final Color color;
  final VoidCallback onTap;

  const DashboardTile({
    super.key,
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(16),
      child: Container(
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.05),
              blurRadius: 8,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              color: color,
              size: 34,
            ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
                fontSize: 15,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              subtitle,
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: Colors.black54,
                fontSize: 11,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
