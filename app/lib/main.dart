import 'package:flutter/material.dart';

void main() {
  runApp(const ParkingApp());
}

class ParkingApp extends StatelessWidget {
  const ParkingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Parking App',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF176B52),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF4F7F5),
        fontFamily: 'Roboto',
      ),
      home: const ParkingDashboard(),
    );
  }
}

class ParkingDashboard extends StatelessWidget {
  const ParkingDashboard({super.key});

  void showMessage(BuildContext context, String message) {
    ScaffoldMessenger.of(context)
        .showSnackBar(SnackBar(content: Text(message)));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color(0xFFF4F7F5),
        title: const Text(
          'PARKING',
          style: TextStyle(fontWeight: FontWeight.w900, letterSpacing: 2),
        ),
        actions: [
          IconButton(
            onPressed: () => showMessage(context, 'Notifications coming soon'),
            icon: const Icon(Icons.notifications_outlined),
          ),
          IconButton(
            onPressed: () =>
                showMessage(context, 'Account settings coming soon'),
            icon: const Icon(Icons.account_circle_outlined),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: const Color(0xFF176B52),
                borderRadius: BorderRadius.circular(24),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'YOUR REWARDS BALANCE',
                    style: TextStyle(
                      color: Colors.white70,
                      letterSpacing: 1.3,
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Icon(Icons.stars_rounded, color: Colors.white, size: 34),
                      SizedBox(width: 8),
                      Text(
                        '0 Points',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 34,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Find parking. Earn points. Get rewards.',
                    style: TextStyle(color: Colors.white70),
                  ),
                  const SizedBox(height: 18),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: Colors.white,
                      foregroundColor: const Color(0xFF176B52),
                    ),
                    onPressed: () =>
                        showMessage(context, 'Rewards marketplace coming soon'),
                    child: const Text('Explore Rewards'),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 26),
            const Text(
              'What would you like to do?',
              style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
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
                  onTap: () =>
                      showMessage(context, 'Parking search coming soon'),
                ),
                DashboardTile(
                  icon: Icons.directions_car_rounded,
                  title: 'Leaving Parking',
                  subtitle: 'Announce departure',
                  color: const Color(0xFF2875B8),
                  onTap: () =>
                      showMessage(context, 'Departure feature coming soon'),
                ),
                DashboardTile(
                  icon: Icons.home_work_rounded,
                  title: 'Rent My Space',
                  subtitle: 'List private parking',
                  color: const Color(0xFF8A5BB7),
                  onTap: () => showMessage(
                    context,
                    'Private parking rentals coming soon',
                  ),
                ),
                DashboardTile(
                  icon: Icons.storefront_rounded,
                  title: 'Business Offers',
                  subtitle: 'Manage promotions',
                  color: const Color(0xFFE18A32),
                  onTap: () =>
                      showMessage(context, 'Business features coming soon'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
              ),
              child: ListTile(
                contentPadding: const EdgeInsets.all(16),
                leading: Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFF1D6),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.redeem_rounded,
                    color: Color(0xFFB77916),
                  ),
                ),
                title: const Text(
                  'Rewards Marketplace',
                  style: TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: const Text('Redeem points for coupons & discounts'),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => showMessage(context, 'Marketplace coming soon'),
              ),
            ),
            const SizedBox(height: 24),
            const Center(
              child: Text(
                'PARK SMART • EARN REWARDS',
                style: TextStyle(
                  color: Colors.grey,
                  letterSpacing: 1.2,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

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
    return Card(
      color: Colors.white,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(icon, size: 28, color: color),
              ),
              const SizedBox(height: 14),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                subtitle,
                style: const TextStyle(fontSize: 12, color: Colors.black54),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
