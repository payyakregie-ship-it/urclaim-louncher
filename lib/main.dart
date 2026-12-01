
import 'package:flutter/material.dart';
import 'package:android_intent_plus/android_intent.dart';

const Color urclaimRed = Color(0xFFFF1744);
const Color urclaimBackground = Color(0xFF101010);

const String geometryDashPackage = 'com.robtopx.geometryjump';
const String geometryDashLitePackage = 'com.robtopx.geometryjumplite';

void main() => runApp(const UrclaimApp());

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

Future<bool> launchGame(String packageName) async {
  try {
    await AndroidIntent(
      action: 'android.intent.action.MAIN',
      category: 'android.intent.category.LAUNCHER',
      package: packageName,
    ).launch();
    return true;
  } catch (e) {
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
              const Icon(
                Icons.verified_user,
                color: urclaimRed,
                size: 82,
              ),
              const SizedBox(height: 22),
              const Text(
                'WELCOME TO URCLAIM',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 16),
              const Text(
                'Did you download this from the real URCLAIM.COM?',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 22),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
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
              const Text(
                'This confirmation does not verify the APK source.',
                style: TextStyle(
                  color: Colors.white54,
                  fontSize: 11,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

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
              const Icon(
                Icons.warning_amber,
                color: urclaimRed,
                size: 82,
              ),
              const SizedBox(height: 20),
              const Text(
                'UNOFFICIAL DOWNLOAD',
                style: TextStyle(
                  color: urclaimRed,
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 14),
              const Text(
                'Download URCLAIM only from its official website. '
                'Unofficial APK files may be unsafe.',
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 22),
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
            colors: [
              Color(0xFF35000D),
              urclaimBackground,
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.extension,
              size: 92,
              color: urclaimRed,
            ),
            const SizedBox(height: 22),
            const Text(
              'WELCOME TO URCLAIM!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 27,
                fontWeight: FontWeight.bold,
              ),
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
            const SizedBox(height: 26),
            const Text('Make sure to subscribe to my channel!'),
            const SizedBox(height: 26),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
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

class DashboardPage extends StatefulWidget {
  const DashboardPage({super.key});

  @override
  State<DashboardPage> createState() => _DashboardPageState();
}

class _DashboardPageState extends State<DashboardPage> {
  int selectedIndex = 0;

  static const List<Widget> pages = [
    HomePage(),
    ModStorePage(),
    AICreatorPage(),
    MyModsPage(),
    CommunityPage(),
    AccountPage(),
  ];

  static const List<String> titles = [
    'URCLAIM HOME',
    'MOD STORE',
    'AI CREATOR',
    'MY MODS',
    'COMMUNITY',
    'ACCOUNT',
  ];

  void confirmExit() {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('EVERYTHING IS ALL RIGHT!'),
        content: const Text(
          'Do you want to leave URCLAIM LAUNCHER?',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('CANCEL'),
          ),
          ElevatedButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              showMessage(
                context,
                'You can now close the app.',
              );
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
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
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

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  Future<void> openGame(
    BuildContext context,
    String packageName,
    String gameName,
  ) async {
    final opened = await launchGame(packageName);

    if (!context.mounted) return;

    showMessage(
      context,
      opened
          ? 'Opening $gameName...'
          : '$gameName could not be opened. Make sure it is installed.',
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
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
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
          'CHOOSE YOUR GAME',
          style: TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.bold,
          ),
        ),

        const SizedBox(height: 12),

        GameLaunchCard(
          title: 'GEOMETRY DASH',
          subtitle: 'Full version',
          icon: Icons.sports_esports,
          onPressed: () => openGame(
            context,
            geometryDashPackage,
            'Geometry Dash',
          ),
        ),

        const SizedBox(height: 12),

        GameLaunchCard(
          title: 'GEOMETRY DASH LITE',
          subtitle: 'Free version',
          icon: Icons.videogame_asset,
          onPressed: () => openGame(
            context,
            geometryDashLitePackage,
            'Geometry Dash Lite',
          ),
        ),

        const SizedBox(height: 24),

        const FeatureCard(
          icon: Icons.store,
          title: 'Mod Store',
          description: 'Browse demo mod listings.',
        ),

        const FeatureCard(
          icon: Icons.auto_awesome,
          title: 'AI Creator',
          description: 'Write down your mod ideas.',
        ),

        const FeatureCard(
          icon: Icons.extension,
          title: 'My Mods',
          description: 'View your mod area.',
        ),

        const SizedBox(height: 12),

        const Text(
          'Mod downloads and Geode mod loading are not connected yet.',
          style: TextStyle(
            color: Colors.white54,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}

class GameLaunchCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final IconData icon;
  final VoidCallback onPressed;

  const GameLaunchCard({
    super.key,
    required this.title,
    required this.subtitle,
    required this.icon,
    required this.onPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          children: [
            Icon(
              icon,
              color: urclaimRed,
              size: 68,
            ),
            const SizedBox(height: 10),
            Text(
              title,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 19,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 5),
            Text(
              subtitle,
              style: const TextStyle(
                color: Colors.white54,
              ),
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                onPressed: onPressed,
                icon: const Icon(Icons.play_arrow),
                label: const Text('PLAY'),
              ),
            ),
          ],
        ),
      ),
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
        leading: Icon(
          icon,
          color: urclaimRed,
          size: 30,
        ),
        title: Text(title),
        subtitle: Text(description),
      ),
    );
  }
}

class ModStorePage extends StatefulWidget {
  const ModStorePage({super.key});

  @override
  State<ModStorePage> createState() => _ModStorePageState();
}

class _ModStorePageState extends State<ModStorePage> {
  final TextEditingController controller = TextEditingController();

  final List<String> mods = [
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
                  itemBuilder: (context, index) {
                    return Card(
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
                            'This is a demo listing. Downloads are not connected.',
                          );
                        },
                      ),
                    );
                  },
                ),
        ),
      ],
    );
  }
}

class AICreatorPage extends StatefulWidget {
  const AICreatorPage({super.key});

  @override
  State<AICreatorPage> createState() => _AICreatorPageState();
}

class _AICreatorPageState extends State<AICreatorPage> {
  final TextEditingController controller = TextEditingController();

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
          'Saved as a demo idea. An AI service is not connected yet.';
    });
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Icon(
          Icons.auto_awesome,
          color: urclaimRed,
          size: 72,
        ),
        const SizedBox(height: 12),
        const Text(
          'URCLAIM AI CREATOR',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 12),
        const Text(
          'Describe the Geometry Dash mod you want to create.',
          textAlign: TextAlign.center,
        ),
        const SizedBox(height: 18),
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
        const SizedBox(height: 22),
        const Text(
          'RESULT',
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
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

class MyModsPage extends StatelessWidget {
  const MyModsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Icon(
          Icons.extension,
          color: urclaimRed,
          size: 72,
        ),
        const SizedBox(height: 16),
        const Text(
          'MY MODS',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 18),
        const Card(
   
