
import 'package:flutter/material.dart';
import 'package:android_intent_plus/android_intent.dart';

const Color urclaimRed = Color(0xFFFF1744);
const Color urclaimBackground = Color(0xFF101010);
const String geometryDashPackage = 'com.robtopx.geometryjump';

void main() {
  runApp(const UrclaimApp());
}

class UrclaimApp extends StatelessWidget {
  const UrclaimApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'URCLAIM LAUNCHER',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: urclaimBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: urclaimRed,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
      ),
      home: const StartupPage(),
    );
  }
}

// Open the installed Geometry Dash app.
Future<bool> launchGeometryDash() async {
  try {
    final intent = AndroidIntent(
      action: 'android.intent.action.MAIN',
      category: 'android.intent.category.LAUNCHER',
      package: geometryDashPackage,
    );
    await intent.launch();
    return true;
  } catch (_) {
    return false;
  }
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: urclaimRed,
    ),
  );
}

// STARTUP
class StartupPage extends StatelessWidget {
  const StartupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.verified_user, size: 85, color: urclaimRed),
              const SizedBox(height: 24),
              const Text(
                'WELCOME TO URCLAIM',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 27, fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              const Text(
                'Did you download this from the real URCLAIM.COM?',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: urclaimRed,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(
                        builder: (_) => const WelcomePage(),
                      ),
                    );
                  },
                  child: const Text('YES, CONTINUE'),
                ),
              ),
              OutlinedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const WarningPage(),
                    ),
                  );
                },
                child: const Text('NO'),
              ),
              const SizedBox(height: 12),
              const Text(
                'This confirmation does not verify the APK source.',
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54, fontSize: 11),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// WARNING
class WarningPage extends StatelessWidget {
  const WarningPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.warning_amber, color: urclaimRed, size: 85),
              const SizedBox(height: 20),
              const Text(
                'UNOFFICIAL DOWNLOAD',
                style: TextStyle(
                  color: urclaimRed,
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Make sure you download URCLAIM from its official website. Unofficial APK files may be unsafe.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 24),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const StartupPage(),
                    ),
                  );
                },
                child: const Text('GO BACK'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

// WELCOME
class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(24),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF35000D), Color(0xFF101010)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.extension, size: 95, color: urclaimRed),
            const SizedBox(height: 24),
            const Text(
              'WELCOME TO URCLAIM!',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 12),
            const Text(
              'GEODE ALTERNATIVE',
              style: TextStyle(
                color: urclaimRed,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 18),
            const Text('CREATE. CUSTOMIZE. SHARE.'),
            const SizedBox(height: 28),
            const Text('Make sure to subscribe to my channel!'),
            const SizedBox(height: 28),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: urclaimRed,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(16),
                ),
                onPressed: () {
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const DashboardPage(),
                    ),
                  );
                },
                child: const Text('CONTINUE'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// DASHBOARD
class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  final List<Widget> pages = const [
    HomePage(),
    ModStorePage(),
    AICreatorPage(),
    MyModsPage(),
    CommunityPage(),
    AccountPage(),
  ];

  final List<String> titles = const [
    'URCLAIM HOME',
    'MOD STORE',
    'AI CREATOR',
    'MY MODS',
    'COMMUNITY',
    'ACCOUNT',
  ];

  void confirmExit() {
    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('EVERYTHING IS ALL RIGHT!'),
        content: const Text('Do you want to leave URCLAIM LAUNCHER?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              showMessage(context, 'You can now close the app.');
            },
            child: const Text('EXIT'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          titles[selectedIndex],
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: confirmExit,
            icon: const Icon(Icons.exit_to_app),
          ),
        ],
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            label: 'Store',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            label: 'AI',
          ),
          NavigationDestination(
            icon: Icon(Icons.extension_outlined),
            label: 'My Mods',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            label: 'Community',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}

// HOME
class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> openGame(BuildContext context) async {
    final opened = await launchGeometryDash();
    if (!context.mounted) return;

    showMessage(
      context,
      opened
          ? 'Opening Geometry Dash...'
          : 'Could not open Geometry Dash. Check that it is installed.',
    );
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: const Color(0xFF30000C),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(color: urclaimRed),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'URCLAIM LAUNCHER',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 8),
              Text('Your Geometry Dash modding workspace.'),
              SizedBox(height: 12),
              Text(
                'CREATE. CUSTOMIZE. SHARE.',
                style: TextStyle(
                  color: urclaimRed,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const Text(
          'PLAY GEOMETRY DASH',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                IconButton(
                  iconSize: 85,
                  onPressed: () => openGame(context),
                  icon: const Icon(
                    Icons.sports_esports,
                    color: urclaimRed,
                  ),
                ),
                const Text(
                  'GEOMETRY DASH',
                  style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  onPressed: () => openGame(context),
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('PLAY GAME'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const FeatureCard(
          icon: Icons.store,
          title: 'Mod Store',
          description: 'Browse demo mod listings.',
        ),
        const FeatureCard(
          icon: Icons.auto_awesome,
          title: 'AI Creator',
          description: 'Write down your mod idea.',
        ),
        const FeatureCard(
          icon: Icons.extension,
          title: 'My Mods',
          description: 'View your mod area.',
        ),
        const SizedBox(height: 16),
        const Text(
          'Mod installation and loading are not connected yet.',
          style: TextStyle(color: Colors.white54, fontSize: 12),
        ),
      ],
    );
  }
}

class FeatureCard extends StatelessWidget {
  final IconData icon;
  final String title;
  final String description;

  const FeatureCard({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icon, color: urclaimRed, size: 32),
        title: Text(title),
        subtitle: Text(description),
      ),
    );
  }
}

// MOD STORE
class ModStorePage extends StatefulWidget {
  const ModStorePage({super.key});

  @override
  State<ModStorePage> createState() => _ModStorePageState();
}

class _ModStorePageState extends State<ModStorePage> {
  final controller = TextEditingController();

  final List<String> mods = [
    'DEMO DEMO DEMO',
    'Auto Deco',
    'Impossible Layout List',
    'Frame Perfect Counter',
    'Practice Helper',
  ];

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final results = mods
        .where(
          (mod) => mod.toLowerCase().contains(
                controller.text.toLowerCase(),
              ),
        )
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: controller,
            onChanged: (_) => setState(() {}),
            decoration: const InputDecoration(
              hintText: 'Search mods...',
              prefixIcon: Icon(Icons.search),
              border: OutlineInputBorder(),
            ),
          ),
        ),
        Expanded(
          child: results.isEmpty
              ? const Center(child: Text('No mods found.'))
              : ListView.builder(
                  itemCount: results.length,
                  itemBuilder: (context, index) => Card(
                    child: ListTile(
                      leading: const Icon(
                        Icons.extension,
                        color: urclaimRed,
                      ),
                      title: Text(results[index]),
                      subtitle: const Text('Demo listing'),
                      trailing: const Icon(Icons.info_outline),
                      onTap: () {
                        showMessage(
                          context,
                          'This is a demo. Mod downloads are not connected.',
                        );
                      },
                    ),
                  ),
                ),
        ),
      ],
    );
  }
}

// AI CREATOR
class AICreatorPage extends StatefulWidget {
  const AICreatorPage({super.key});

  @override
  State<AICreatorPage> createState() => _AICreatorPageState();
}

class _AICreatorPageState extends State<AICreatorPage> {
  final controller = TextEditingController();
  String result = 'Your mod idea will appear here.';

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void createIdea() {
    final idea = controller.text.trim();

    if (idea.isEmpty) {
      showMessage(context, 'Enter a mod idea first.');
      return;
    }

    setState(() {
      result = 'MOD IDEA\n\n$idea\n\n'
          'Status: Saved as a demo idea. '
          'An AI service is not connected yet.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Icon(Icons.auto_awesome, color: urclaimRed, size: 75),
        const SizedBox(height: 12),
        const Text(
          'URCLAIM AI CREATOR',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        const Text(
          'Describe the Geometry Dash mod you want to create.',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 20),
        TextField(
          controller: controller,
          maxLines: 5,
          decoration: const InputDecoration(
            hintText: 'Example: Create an attempt counter mod...',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 14),
        ElevatedButton.icon(
          onPressed: createIdea,
          icon: const Icon(Icons.auto_awesome),
          label: const Text('CREATE MOD IDEA'),
        ),
        const SizedBox(height: 24),
        const Text(
          'RESULT',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 10),
        Card(
          child: Padding(
            padding: const EdgeInsets.all(18),
            child: Text(result),
          ),
        ),
      ],
    );
  }
}


 // MY MODS
class MyModsPage extends StatelessWidget {
  const MyModsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Icon(Icons.extension, color: urclaimRed, size: 75),
        const SizedBox(height: 16),
        const Text(
          'MY MODS',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: const Icon(Icons.extension, color: urclaimRed),
            title: const Text('No installed mods yet'),
            subtitle: const Text(
              'Installed mods will appear here when installation is implemented.',
            ),
          ),
        ),
      ],
    );
  }
}

// COMMUNITY
class CommunityPage extends StatelessWidget {
  const CommunityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Icon(Icons.people, color: urclaimRed, size: 75),
        const SizedBox(height: 16),
        const Text(
          'URCLAIM COMMUNITY',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: const Icon(Icons.forum, color: urclaimRed),
            title: const Text('Community'),
            subtitle: const Text(
              'Community posts and chat are not connected yet.',
            ),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.campaign, color: urclaimRed),
            title: const Text('Announcements'),
            subtitle: const Text('Updates will appear here.'),
          ),
        ),
      ],
    );
  }
}

// ACCOUNT
class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Icon(Icons.account_circle, color: urclaimRed, size: 85),
        const SizedBox(height: 16),
        const Text(
          'URCLAIM ACCOUNT',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: const Icon(Icons.person, color: urclaimRed),
            title: const Text('Guest Account'),
            subtitle: const Text('Account login is not connected yet.'),
          ),
        ),
        Card(
          child: ListTile(

 // MY MODS
class MyModsPage extends StatelessWidget {
  const MyModsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Icon(Icons.extension, color: urclaimRed, size: 75),
        const SizedBox(height: 16),
        const Text(
          'MY MODS',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: const Icon(Icons.extension, color: urclaimRed),
            title: const Text('No installed mods yet'),
            subtitle: const Text(
              'Installed mods will appear here when installation is implemented.',
            ),
          ),
        ),
      ],
    );
  }
}

// COMMUNITY
class CommunityPage extends StatelessWidget {
  const CommunityPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Icon(Icons.people, color: urclaimRed, size: 75),
        const SizedBox(height: 16),
        const Text(
          'URCLAIM COMMUNITY',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: const Icon(Icons.forum, color: urclaimRed),
            title: const Text('Community'),
            subtitle: const Text(
              'Community posts and chat are not connected yet.',
            ),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.campaign, color: urclaimRed),
            title: const Text('Announcements'),
            subtitle: const Text('Updates will appear here.'),
          ),
        ),
      ],
    );
  }
}

// ACCOUNT
class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Icon(Icons.account_circle, color: urclaimRed, size: 85),
        const SizedBox(height: 16),
        const Text(
          'URCLAIM ACCOUNT',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 23, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        Card(
          child: ListTile(
            leading: const Icon(Icons.person, color: urclaimRed),
            title: const Text('Guest Account'),
            subtitle: const Text('Account login is not connected yet.'),
          ),
        ),
        Card(
          child: ListTile(
            leading: const Icon(Icons.info_outline, color: urclaimRed),
            title: const Text('About URCLAIM'),
            subtitle: const Text(
              'URCLAIM LAUNCHER is an independent project.',
            ),
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'URCLAIM is not affiliated with or endorsed by Geometry Dash or Geode.',
          textAlign: TextAlign.center,
          style: TextStyle(color: Colors.white54, fontSize: 12),
        ),
      ],
    );
  }
}
            
