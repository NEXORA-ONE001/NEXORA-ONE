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

  void openPage(int index) {
    setState(() => selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      DashboardPage(onOpen: openPage),
      const AssistantPage(),
      const StudioPage(),
      const ProjectsPage(),
      const ProfilePage(),
    ];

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
        onDestinationSelected: openPage,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            selectedIcon: Icon(Icons.auto_awesome),
            label: 'Multi-AI',
          ),
          NavigationDestination(
            icon: Icon(Icons.palette_outlined),
            selectedIcon: Icon(Icons.palette),
            label: 'Studio',
          ),
          NavigationDestination(
            icon: Icon(Icons.folder_outlined),
            selectedIcon: Icon(Icons.folder),
            label: 'Projects',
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
  final ValueChanged<int> onOpen;

  const DashboardPage({required this.onOpen, super.key});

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
                'One intelligent workspace for creating, learning and working.',
                style: TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
        const SizedBox(height: 27),
        const SectionTitle(title: 'AI & Creative Tools'),
        const SizedBox(height: 13),
        FeatureTile(
          icon: Icons.psychology_outlined,
          title: 'Multi-AI',
          subtitle: 'Chat with different AI models',
          onTap: () => onOpen(1),
        ),
        FeatureTile(
          icon: Icons.high_quality_outlined,
          title: 'HD Image',
          subtitle: 'Image enhancement workspace',
          onTap: () => onOpen(2),
        ),
        FeatureTile(
          icon: Icons.image_search_outlined,
          title: 'Image Generator',
          subtitle: 'Create images from text prompts',
          onTap: () => onOpen(2),
        ),
        FeatureTile(
          icon: Icons.folder_special_outlined,
          title: 'Projects',
          subtitle: 'Organize your AI projects',
          onTap: () => onOpen(3),
        ),
        const SizedBox(height: 15),
        const Text(
          'NEXORA ONE • PHASE 2',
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

  String selectedModel = 'Auto Select';
  String selectedMode = 'General AI';

  final models = [
    'Auto Select',
    'OpenRouter',
    'Groq',
    'Cloudflare Workers AI',
  ];

  final modes = [
    'General AI',
    'Coding',
    'Reasoning',
    'Writing',
    'Research',
  ];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void showGatewayMessage() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('NEXORA AI Gateway belum terhubung.'),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const BrandHeader(title: 'Multi-AI'),
        Expanded(
          child: ListView(
            padding: const EdgeInsets.all(18),
            children: [
              const Icon(
                Icons.hub_rounded,
                color: cyan,
                size: 55,
              ),
              const SizedBox(height: 12),
              const Text(
                'NEXORA AI ENGINE',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 7),
              const Text(
                'One gateway. Multiple AI models.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white60),
              ),
              const SizedBox(height: 25),
              const SectionTitle(title: 'Select AI Provider'),
              const SizedBox(height: 10),
              DropdownButtonFormField<String>(
                value: selectedModel,
                dropdownColor: surface,
                decoration: const InputDecoration(
                  filled: true,
                  fillColor: surface,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.all(Radius.circular(14)),
                    borderSide: BorderSide.none,
                  ),
                ),
                items: models.map((model) {
                  return DropdownMenuItem(
                    value: model,
                    child: Text(model),
                  );
                }).toList(),
                onChanged: (value) {
                  if (value != null) {
                    setState(() => selectedModel = value);
                  }
                },
              ),
              const SizedBox(height: 22),
              const SectionTitle(title: 'AI Mode'),
              const SizedBox(height: 12),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: modes.map((mode) {
                  final selected = selectedMode == mode;
                  return ChoiceChip(
                    label: Text(mode),
                    selected: selected,
                    selectedColor: purple,
                    onSelected: (_) {
                      setState(() => selectedMode = mode);
                    },
                  );
                }).toList(),
              ),
              const SizedBox(height: 25),
              Container(
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(
                  color: surface,
                  borderRadius: BorderRadius.circular(18),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.auto_awesome,
                      color: cyan,
                      size: 30,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      selectedMode,
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Text(
                      'Provider: $selectedModel',
                      style: const TextStyle(color: Colors.white60),
                    ),
                    const SizedBox(height: 10),
                    const Text(
                      'AI Gateway integration is being prepared.',
                      style: TextStyle(color: Colors.white54),
                    ),
                  ],
                ),
              ),
            ],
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
                onPressed: showGatewayMessage,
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

  void showComingSoon(BuildContext context, String feature) {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: Text(feature),
        content: const Text(
          'Fitur ini sedang disiapkan. Integrasi layanan gambar akan dibuat pada tahap berikutnya.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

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
        FeatureTile(
          icon: Icons.high_quality,
          title: 'HD Image',
          subtitle: 'Enhance and improve image quality',
          onTap: () => showComingSoon(context, 'HD Image'),
        ),
        FeatureTile(
          icon: Icons.auto_awesome,
          title: 'Image Generator',
          subtitle: 'Generate images from text prompts',
          onTap: () => showComingSoon(context, 'Image Generator'),
        ),
        FeatureTile(
          icon: Icons.edit_note,
          title: 'AI Writing',
          subtitle: 'Create and edit written content',
          onTap: () => showComingSoon(context, 'AI Writing'),
        ),
        FeatureTile(
          icon: Icons.video_library_outlined,
          title: 'AI Video Studio',
          subtitle: 'Video creation workspace',
          onTap: () => showComingSoon(context, 'AI Video Studio'),
        ),
        FeatureTile(
          icon: Icons.graphic_eq,
          title: 'AI Music Studio',
          subtitle: 'Explore music creation',
          onTap: () => showComingSoon(context, 'AI Music Studio'),
        ),
        FeatureTile(
          icon: Icons.collections_outlined,
          title: 'My Gallery',
          subtitle: 'Your creative library',
          onTap: () => showComingSoon(context, 'My Gallery'),
        ),
      ],
    );
  }
}

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const BrandHeader(title: 'Projects'),
        const SizedBox(height: 25),
        const Text(
          'Your Project Workspace',
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        const Text(
          'Organize your ideas and work in one place.',
          style: TextStyle(color: Colors.white60),
        ),
        const SizedBox(height: 22),
        FeatureTile(
          icon: Icons.add_circle_outline,
          title: 'Create New Project',
          subtitle: 'Start a new workspace',
          onTap: () => _showMessage(context, 'Project creation'),
        ),
        FeatureTile(
          icon: Icons.folder_open,
          title: 'My Projects',
          subtitle: 'View your saved projects',
          onTap: () => _showMessage(context, 'My Projects'),
        ),
        FeatureTile(
          icon: Icons.history,
          title: 'Recent Activity',
          subtitle: 'Continue your recent work',
          onTap: () => _showMessage(context, 'Recent Activity'),
        ),
        FeatureTile(
          icon: Icons.cloud_outlined,
          title: 'Cloud Workspace',
          subtitle: 'Cloud storage integration',
          onTap: () => _showMessage(context, 'Cloud Workspace'),
        ),
      ],
    );
  }

  static void _showMessage(BuildContext context, String title) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('$title belum terhubung ke backend.')),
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
          title: 'Free AI Usage',
          subtitle: 'View free usage and quotas',
        ),
        const SizedBox(height: 20),
        const Text(
          'NEXORA ONE v1.0.0 • PHASE 2',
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
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Notifications will be available later.'),
                ),
              );
            },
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
  final VoidCallback? onTap;

  const FeatureTile({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.onTap,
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
        onTap: onTap,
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
