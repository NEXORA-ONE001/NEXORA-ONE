import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    _HomeDashboard(),
    _FeaturePage(
      title: 'AI Assistant',
      description: 'Your intelligent assistant.',
      icon: Icons.auto_awesome,
    ),
    _FeaturePage(
      title: 'AI Studio',
      description: 'Create something extraordinary.',
      icon: Icons.palette_outlined,
    ),
    _FeaturePage(
      title: 'Workspace',
      description: 'Your productivity center.',
      icon: Icons.grid_view_rounded,
    ),
    _FeaturePage(
      title: 'Profile',
      description: 'Manage your NEXORA account.',
      icon: Icons.person_outline,
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: IndexedStack(
          index: selectedIndex,
          children: pages,
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            selectedIcon: Icon(Icons.auto_awesome),
            label: 'AI',
          ),
          NavigationDestination(
            icon: Icon(Icons.palette_outlined),
            selectedIcon: Icon(Icons.palette),
            label: 'Studio',
          ),
          NavigationDestination(
            icon: Icon(Icons.grid_view_outlined),
            selectedIcon: Icon(Icons.grid_view),
            label: 'Workspace',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class _HomeDashboard extends StatelessWidget {
  const _HomeDashboard();

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Row(
          children: [
            const Icon(
              Icons.auto_awesome,
              color: Color(0xFF25D9E8),
              size: 30,
            ),
            const SizedBox(width: 10),
            Text(
              'NEXORA ONE',
              style: textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const Spacer(),
            IconButton(
              onPressed: () {},
              icon: const Icon(Icons.notifications_none),
            ),
          ],
        ),

        const SizedBox(height: 30),

        Text(
          'Everything You Need.',
          style: textTheme.headlineSmall?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),

        Text(
          'One Intelligent Platform.',
          style: textTheme.bodyLarge?.copyWith(
            color: const Color(0xFF25D9E8),
          ),
        ),

        const SizedBox(height: 25),

        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [
                Color(0xFF7655F6),
                Color(0xFF343A85),
              ],
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Icon(
                Icons.auto_awesome,
                color: Colors.white,
                size: 32,
              ),
              const SizedBox(height: 15),
              Text(
                'Meet Your AI Assistant',
                style: textTheme.titleLarge?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                'Explore ideas, learn, create, and work '
                'with intelligent AI tools.',
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 18),
              FilledButton(
                onPressed: () {},
                child: const Text('Explore AI'),
              ),
            ],
          ),
        ),

        const SizedBox(height: 28),

        Text(
          'Explore Features',
          style: textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 15),

        const _FeatureCard(
          icon: Icons.auto_awesome,
          title: 'AI Assistant',
          description: 'Chat and intelligent assistance',
        ),

        const _FeatureCard(
          icon: Icons.palette_outlined,
          title: 'AI Studio',
          description: 'Creative tools and content generation',
        ),

        const _FeatureCard(
          icon: Icons.business_center_outlined,
          title: 'Business',
          description: 'Manage your business activities',
        ),

        const _FeatureCard(
          icon: Icons.school_outlined,
          title: 'Learning',
          description: 'Learn new things with AI',
        ),

        const _FeatureCard(
          icon: Icons.task_alt,
          title: 'Productivity',
          description: 'Organize your daily activities',
        ),
      ],
    );
  }
}

class _FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: Icon(
          icon,
          color: const Color(0xFF25D9E8),
          size: 28,
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
      ),
    );
  }
}

class _FeaturePage extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;

  const _FeaturePage({
    required this.title,
    required this.description,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 65,
              color: const Color(0xFF25D9E8),
            ),
            const SizedBox(height: 20),
            Text(
              title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            const SizedBox(height: 10),
            Text(
              description,
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 15),
            const Text(
              'Module under development',
              style: TextStyle(color: Colors.grey),
            ),
          ],
        ),
      ),
    );
  }
}
