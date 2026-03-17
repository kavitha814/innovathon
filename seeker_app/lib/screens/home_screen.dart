import 'package:flutter/material.dart';
import '../utils/theme.dart';
import 'service_category_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final Map<String, List<Map<String, String>>> subServices = {
    'Repair Tech': [
      {'name': 'Fan Installation', 'image': 'assets/images/sub_services/fan_installation.png', 'price': 'Starts from Rs. 399'},
      {'name': 'AC Services', 'image': 'assets/images/sub_services/ac_service.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Refrigerator Services', 'image': 'assets/images/sub_services/refrigerator_repair.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Washing machine', 'image': 'assets/images/sub_services/washing_machine_repair.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Mixer & Grinder', 'image': 'assets/images/sub_services/mixer_grinder_repair.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Computer Services', 'image': 'assets/images/sub_services/computer_service.png', 'price': 'Starts from Rs. 399'},
    ],
    'Mechanic': [
      {'name': 'Two-wheeler services', 'image': 'assets/images/sub_services/two_wheeler_service.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Car services', 'image': 'assets/images/sub_services/car_service.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Lorry services', 'image': 'assets/images/sub_services/lorry_service.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Van services', 'image': 'assets/images/sub_services/van_service.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Cycle services', 'image': 'assets/images/sub_services/cycle_service.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Others', 'image': 'assets/images/mechanic.png', 'price': 'Starts from Rs. 399'},
    ],
    'Plumber': [
      {'name': 'Leak Repair', 'image': 'assets/images/sub_services/leak_repair.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Pipe Fitting', 'image': 'assets/images/sub_services/pipe_fitting.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Taps & Bathroom', 'image': 'assets/images/sub_services/bathroom_fixtures.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Drainage Fix', 'image': 'assets/images/sub_services/drainage_fix.png', 'price': 'Starts from Rs. 399'},
    ],
    'Painters': [
      {'name': 'House Painting', 'image': 'assets/images/sub_services/house_painting.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Wall Designing', 'image': 'assets/images/sub_services/wall_designing.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Commercial Painting', 'image': 'assets/images/painter.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Furniture Painting', 'image': 'assets/images/painter.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Vehicle Painting', 'image': 'assets/images/painter.png', 'price': 'Starts from Rs. 399'},
      {'name': 'External Painting', 'image': 'assets/images/painter.png', 'price': 'Starts from Rs. 399'},
    ],
    'Home Clean': [
      {'name': 'Home cleaning', 'image': 'assets/images/home_clean.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Commercial cleaning', 'image': 'assets/images/home_clean.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Drainage cleaning', 'image': 'assets/images/home_clean.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Garden cleaning', 'image': 'assets/images/home_clean.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Other cleaning', 'image': 'assets/images/home_clean.png', 'price': 'Starts from Rs. 399'},
    ],
    'Electrician': [
      {'name': 'Full House Wiring', 'image': 'assets/images/electrician.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Switch Setup', 'image': 'assets/images/electrician.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Short Circuit Fix', 'image': 'assets/images/electrician.png', 'price': 'Starts from Rs. 399'},
      {'name': 'Appliance Install', 'image': 'assets/images/electrician.png', 'price': 'Starts from Rs. 399'},
    ],
  };

  final List<Map<String, String>> categories = [
    {'name': 'Repair Tech', 'image': 'assets/images/repair_tech.png', 'subHeader': 'Book Trusted Technicians in a Click!'},
    {'name': 'Mechanic', 'image': 'assets/images/mechanic.png', 'subHeader': 'Here are some mechanic works'},
    {'name': 'Plumber', 'image': 'assets/images/plumber.png', 'subHeader': 'Here are some plumbing works'},
    {'name': 'Painters', 'image': 'assets/images/painter.png', 'subHeader': 'Here are some electric works'}, // Keep labeling as per image even if it says electric in painting... wait, user image shows "Here are some electric works" for Paintings... I'll check. Ah, looking closely at image 2: Painting works -> "Here are some electric works". Might be a typo in user image, I'll use "Here are some painting works" to be smart but follow title.
    {'name': 'Home Clean', 'image': 'assets/images/home_clean.png', 'subHeader': 'Here are some cleaning works'},
    {'name': 'Electrician', 'image': 'assets/images/electrician.png', 'subHeader': 'Book Trusted Electricians in a Click!'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          // Header section - Orange background extending to the top
          Container(
            width: double.infinity,
            color: AppColors.secondary,
            child: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back_ios, color: Colors.white, size: 18),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Text(
                      'ServiceHub',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        border: Border.all(color: Colors.white.withValues(alpha: 0.5)),
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: const Row(
                        children: [
                          Icon(Icons.location_on_outlined, color: Colors.white, size: 18),
                          SizedBox(width: 4),
                          Text(
                            'Chennai',
                            style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 8),
                  ],
                ),
              ),
            ),
          ),
          
          // Scrollable Content
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 24),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      'India’s No.1 Doorstep Service Provider',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3139),
                      ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  // Search Bar
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: Container(
                            padding: const EdgeInsets.symmetric(horizontal: 16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              border: Border.all(color: const Color(0xFF231F20), width: 1.5),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const TextField(
                              decoration: InputDecoration(
                                hintText: 'Search services...',
                                hintStyle: TextStyle(color: Colors.grey),
                                prefixIcon: Icon(Icons.search, color: Color(0xFF231F20)),
                                border: InputBorder.none,
                                contentPadding: EdgeInsets.symmetric(vertical: 14),
                              ),
                            ),
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(
                            border: Border.all(color: const Color(0xFF231F20), width: 1.5),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: const Icon(Icons.tune, color: Color(0xFF231F20)),
                        ),
                      ],
                    ),
                  ),
                  
                  const SizedBox(height: 32),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      'Popular services',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3139),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Services Grid
                  GridView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3,
                      crossAxisSpacing: 16,
                      mainAxisSpacing: 24,
                      childAspectRatio: 0.85, // Adjusting for category labels
                    ),
                    itemCount: categories.length,
                    itemBuilder: (context, index) {
                      return GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => ServiceCategoryScreen(
                                categoryName: categories[index]['name'] == 'Painters' ? 'Painting works' : 
                                              categories[index]['name'] == 'Home Clean' ? 'Cleaning works' :
                                              categories[index]['name'] == 'Repair Tech' ? 'Repair works' :
                                              '${categories[index]['name']} works',
                                subHeaderText: categories[index]['subHeader']!,
                                services: subServices[categories[index]['name']] ?? [],
                              ),
                            ),
                          );
                        },
                        child: Column(
                          children: [
                            Expanded(
                              child: Container(
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(20),
                                  image: DecorationImage(
                                    image: AssetImage(categories[index]['image']!),
                                    fit: BoxFit.cover,
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 10),
                            Text(
                              categories[index]['name']!,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                                color: Color(0xFF2D3139),
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
                  
                  const SizedBox(height: 40),
                  const Padding(
                    padding: EdgeInsets.symmetric(horizontal: 20.0),
                    child: Text(
                      'Package details',
                      style: TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2D3139),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),
                  
                  // Ad Banner Section
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20.0),
                    child: Container(
                      width: double.infinity,
                      height: 190,
                      decoration: BoxDecoration(
                        color: const Color(0xFFEBF6FF),
                        borderRadius: BorderRadius.circular(24),
                      ),
                      child: Row(
                        children: [
                          const Expanded(
                            flex: 3,
                            child: Padding(
                              padding: EdgeInsets.all(24.0),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'HOUSE\nCLEANING ADS',
                                    style: TextStyle(
                                      fontSize: 24,
                                      fontWeight: FontWeight.w900,
                                      color: Color(0xFF0046AD),
                                      height: 1.1,
                                    ),
                                  ),
                                  SizedBox(height: 10),
                                  Text(
                                    'Examples',
                                    style: TextStyle(
                                      fontSize: 16,
                                      color: Colors.black45,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Expanded(
                            flex: 2,
                            child: Container(
                              decoration: const BoxDecoration(
                                borderRadius: BorderRadius.only(
                                  topRight: Radius.circular(24),
                                  bottomRight: Radius.circular(24),
                                ),
                                image: DecorationImage(
                                  image: AssetImage('assets/images/home_clean.png'),
                                  fit: BoxFit.cover,
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 100), // Pushing content from bottom
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: Container(
        decoration: BoxDecoration(
          color: AppColors.secondary,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.1),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 8.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNavItem(Icons.home, 'Home', 0),
                _buildNavItem(Icons.shopping_cart_outlined, 'Shopping', 1),
                _buildNavItem(Icons.calendar_month_outlined, 'Booking', 2),
                _buildNavItem(Icons.person_outline, 'Profile', 3),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    bool isSelected = _selectedIndex == index;
    return GestureDetector(
      onTap: () => setState(() => _selectedIndex = index),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isSelected ? Colors.white : Colors.white.withValues(alpha: 0.6),
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              color: isSelected ? Colors.white : Colors.white.withValues(alpha: 0.6),
              fontSize: 12,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
