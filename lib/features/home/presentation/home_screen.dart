import 'package:flutter/material.dart';

const purple = Color(0xFF7655F6);
const cyan = Color(0xFF25D9E8);
const surface = Color(0xFF171E32);

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  final pages = const [
    DashboardPage(),
    AssistantPage(),
    StudioPage(),
    WorkspacePage(),
    ProfilePage(),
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
        height: 68,
        selectedIndex: selectedIndex,
        backgroundColor: const Color(0xFF11182A),
        indicatorColor: purple.withOpacity(0.25),
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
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

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const BrandHeader(),
        const SizedBox(height: 28),
        const Text(
          'Everything You Need.',
          style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 5),
        const Text(
          'One Intelligent Platform.',
          style: TextStyle(color: cyan, fontSize: 15),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [purple, Color(0xFF343A85)],
            ),
            borderRadius: BorderRadius.circular(22),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.auto_awesome, color: Colors.white, size: 32),
              SizedBox(height: 15),
              Text(
                'Your AI, Your World.',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Discover tools to create, learn and work smarter.',
                style: TextStyle(color: Colors.white70),
              ),
              SizedBox(height: 15),
              Text(
                'EXPLORE NEXORA →',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 27),
        const SectionTitle(title: 'Explore Features'),
        const SizedBox(height: 13),
        const FeatureTile(
          icon: Icons.auto_awesome,
          title: 'AI Assistant',
          subtitle: 'Intelligent conversations',
        ),
        const FeatureTile(
          icon: Icons.palette_outlined,
          title: 'AI Studio',
          subtitle: 'Creative workspace',
        ),
        const FeatureTile(
          icon: Icons.business_center_outlined,
          title: 'Business',
          subtitle: 'Manage business activities',
        ),
        const FeatureTile(
          icon: Icons.school_outlined,
          title: 'Learning',
          subtitle: 'Your personal learning space',
        ),
        const FeatureTile(
          icon: Icons.task_alt,
          title: 'Productivity',
          subtitle: 'Organize your daily workflow',
        ),
        const SizedBox(height: 15),
        const Text(
          'NEXORA ONE • PHASE 1 PREVIEW',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white38, fontSize: 10),
        ),
      ],
    );
  }
}

class AssistantPage extends StatefulWidget {
  const AssistantPage({super.key});

  @override
  State<AssistantPage> createState() => _AssistantPageState();
}

class _AssistantPageState extends State<AssistantPage> {
  final controller = TextEditingController();

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const BrandHeader(title: 'AI Assistant'),
        const Expanded(
          child: Center(
            child: Padding(
              padding: EdgeInsets.all(25),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(Icons.auto_awesome, size: 65, color: cyan),
                  SizedBox(height: 20),
                  Text(
                    'How can I help you?',
                    style: TextStyle(
                      fontSize: 23,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Your intelligent assistant is ready for integration.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: Colors.white60),
                  ),
                  SizedBox(height: 20),
                  FeatureChip(label: 'Ask anything'),
                  FeatureChip(label: 'Writing assistance'),
                  FeatureChip(label: 'Learning support'),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(15, 8, 15, 15),
          child: TextField(
            controller: controller,
            decoration: InputDecoration(
              hintText: 'Message NEXORA AI...',
              filled: true,
              fillColor: surface,
              prefixIcon: const Icon(Icons.add),
              suffixIcon: IconButton(
                onPressed: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(
                      content: Text('AI service is not connected yet.'),
                    ),
                  );
                },
                icon: const Icon(Icons.send, color: cyan),
              ),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(18),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class StudioPage extends StatelessWidget {
  const StudioPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const BrandHeader(title: 'AI Studio'),
        const SizedBox(height: 25),
        const Text(
          'Create Without Limits.',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(
          'Your creative world starts here.',
          style: TextStyle(color: Colors.white60),
        ),
        const SizedBox(height: 25),
        const FeatureTile(
          icon: Icons.image_outlined,
          title: 'AI Image Generator',
          subtitle: 'Generate creative images',
        ),
        const FeatureTile(
          icon: Icons.edit_note,
          title: 'AI Writing',
          subtitle: 'Create text and content',
        ),
        const FeatureTile(
          icon: Icons.video_library_outlined,
          title: 'AI Video Studio',
          subtitle: 'Video creation workspace',
        ),
        const FeatureTile(
          icon: Icons.graphic_eq,
          title: 'AI Music Studio',
          subtitle: 'Explore music creation',
        ),
        const FeatureTile(
          icon: Icons.collections_outlined,
          title: 'My Gallery',
          subtitle: 'Your creative library',
        ),
        const SizedBox(height: 15),
        const FeatureChip(label: 'Creative tools coming soon'),
      ],
    );
  }
}

class WorkspacePage extends StatelessWidget {
  const WorkspacePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const BrandHeader(title: 'Workspace'),
        const SizedBox(height: 25),
        const Text(
          'Your Digital Workspace',
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(
          'Everything organized in one place.',
          style: TextStyle(color: Colors.white60),
        ),
        const SizedBox(height: 22),
        const FeatureTile(
          icon: Icons.business_center_outlined,
          title: 'Business',
          subtitle: 'Sales, inventory and reports',
        ),
        const FeatureTile(
          icon: Icons.school_outlined,
          title: 'Learning',
          subtitle: 'Courses, quizzes and AI tutor',
        ),
        const FeatureTile(
          icon: Icons.check_circle_outline,
          title: 'Productivity',
          subtitle: 'Tasks, notes and calendar',
        ),
        const FeatureTile(
          icon: Icons.cloud_outlined,
          title: 'Cloud Storage',
          subtitle: 'Files and digital storage',
        ),
        const FeatureTile(
          icon: Icons.insights_outlined,
          title: 'Insight',
          subtitle: 'Activity and usage overview',
        ),
      ],
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const BrandHeader(title: 'My Profile'),
        const SizedBox(height: 35),
        const CircleAvatar(
          radius: 42,
          backgroundColor: purple,
          child: Icon(Icons.person, size: 45, color: Colors.white),
        ),
        const SizedBox(height: 15),
        const Text(
          'NEXORA User',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
        ),
        const Text(
          'Free Preview Account',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white60),
        ),
        const SizedBox(height: 30),
        const FeatureTile(
          icon: Icons.person_outline,
          title: 'Account Settings',
          subtitle: 'Manage your account',
        ),
        const FeatureTile(
          icon: Icons.palette_outlined,
          title: 'Appearance',
          subtitle: 'Themes and display',
        ),
        const FeatureTile(
          icon: Icons.language,
          title: 'Language',
          subtitle: 'App language preferences',
        ),
        const FeatureTile(
          icon: Icons.security_outlined,
          title: 'Security & Privacy',
          subtitle: 'Privacy preferences',
        ),
        const FeatureTile(
          icon: Icons.workspace_premium_outlined,
          title: 'Subscription',
          subtitle: 'Explore membership plans',
        ),
        const SizedBox(height: 20),
        const Text(
          'NEXORA ONE v1.0.0 • PREVIEW',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white38, fontSize: 11),
        ),
      ],
    );
  }
}

class BrandHeader extends StatelessWidget {
  final String title;

  const BrandHeader({this.title = 'NEXORA ONE', super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 12),
      child: Row(
        children: [
          const Icon(Icons.auto_awesome, color: cyan, size: 27),
          const SizedBox(width: 10),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 18,
              letterSpacing: 1,
            ),
          ),
          const Spacer(),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String title;

  const SectionTitle({required this.title, super.key});

  @override
  Widget build(BuildContext context) {
    return Text(
      title,
      style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
    );
  }
}

class FeatureTile extends StatelessWidget {
  final IconData icon;
  final String title;
  final String subtitle;

  const FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      color: surface,
      margin: const EdgeInsets.only(bottom: 11),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 5,
        ),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: purple.withOpacity(0.17),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: cyan, size: 25),
        ),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(
          subtitle,
          style: const TextStyle(color: Colors.white60, fontSize: 12),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios,
          size: 15,
          color: Colors.white54,
        ),
      ),
    );
  }
}

class FeatureChip extends StatelessWidget {
  final String label;

  const FeatureChip({required this.label, super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: 15,
          vertical: 10,
        ),
        decoration: BoxDecoration(
          color: surface,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Text(
          label,
          style: const TextStyle(color: Colors.white70),
        ),
      ),
    );
  }
}
