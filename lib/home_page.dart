import 'package:flutter/material.dart';
import 'report_page.dart';
import 'settings_page.dart';

/// Placeholder detail pages
class CardioWorkoutsPage extends StatelessWidget {
  const CardioWorkoutsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Cardio Workouts")),
    );
  }
}

class StretchingWorkoutsPage extends StatelessWidget {
  const StretchingWorkoutsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Stretching Workouts")),
    );
  }
}

class YogaWorkoutsPage extends StatelessWidget {
  const YogaWorkoutsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Yoga Workouts")),
    );
  }
}

class RunningWorkoutsPage extends StatelessWidget {
  const RunningWorkoutsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: Center(child: Text("Running Workouts")),
    );
  }
}

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const WorkoutGrid(),
    const ReportPage(),
    const SettingsPage(),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F4F4),
      body: _pages[_selectedIndex],

      // ✅ KEEPING YOUR ORIGINAL NAVIGATION BAR
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.fitness_center),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.bar_chart),
            label: 'Report',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
        selectedItemColor: const Color(0xFF172375),
        unselectedItemColor: Colors.grey,
      ),
    );
  }
}

/// ✅ EXACT HOME PAGE DESIGN
class WorkoutGrid extends StatelessWidget {
  const WorkoutGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 22, vertical: 20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            /// TITLE
            const Text(
              "ACTIVITIES",
              style: TextStyle(
                fontSize: 38,
                fontWeight: FontWeight.w900,
                color: Color(0xFF172375),
                height: 1,
              ),
            ),

            const SizedBox(height: 10),

            /// SUBTITLE
            const Text(
              "Your body can do it. It’s your\nmind you have to convince",
              style: TextStyle(
                fontSize: 18,
                color: Color(0xFF172375),
                height: 1.5,
              ),
            ),
            

            const SizedBox(height: 35),

            /// TOP CARDIO CARD
            Expanded(
              child: Column(
                children: [
                  Expanded(
                    flex: 4,
                    child: _buildWorkoutCard(
                      context,
                      title: "CARDIO",
                      image: "assets/cardio.jpg",
                      page: const CardioWorkoutsPage(),
                    ),
                  ),

                  const SizedBox(height: 14),

                  /// BOTTOM GRID
                  Expanded(
                    flex: 8,
                    child: Row(
                      children: [
                        /// LEFT SIDE
                        Expanded(
                          child: Column(
                            children: [
                              Expanded(
                                child: _buildWorkoutCard(
                                  context,
                                  title: "STRETCHING",
                                  image: "assets/stretching.jpg",
                                  page: const StretchingWorkoutsPage(),
                                ),
                              ),

                              const SizedBox(height: 12),

                              Expanded(
                                child: _buildWorkoutCard(
                                  context,
                                  title: "YOGA",
                                  image: "assets/yoga.jpg",
                                  page: const YogaWorkoutsPage(),
                                ),
                              ),
                            ],
                          ),
                        ),

                        const SizedBox(width: 12),

                        /// RIGHT SIDE
                        Expanded(
                          child: _buildWorkoutCard(
                            context,
                            title: "RUNNING",
                            image: "assets/running.jpg",
                            page: const RunningWorkoutsPage(),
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
      ),
    );
  }

  Widget _buildWorkoutCard(
    BuildContext context, {
    required String title,
    required String image,
    required Widget page,
  }) {
    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => page),
        );
      },
      child: ClipRRect(
        borderRadius: BorderRadius.circular(0),
        child: Stack(
          fit: StackFit.expand,
          children: [
            /// IMAGE
            Image.asset(
              image,
              fit: BoxFit.cover,
            ),

            /// DARK BLUE OVERLAY
            Container(
              color: const Color(0xFF172375).withOpacity(0.35),
            ),

            /// TITLE
            Positioned(
              left: 14,
              bottom: 14,
              child: Text(
                title,
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 22,
                  fontWeight: FontWeight.w900,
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