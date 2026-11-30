
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:android_intent_plus/android_intent.dart';

void main() {
  runApp(const UrclaimApp());
}

const red = Color(0xFFFF2020);
const background = Color(0xFF090909);
const panel = Color(0xFF1B1B1B);
const darkRed = Color(0xFF650000);

const geometryDashPackage = 'com.robtopx.geometryjump';

class UrclaimApp extends StatelessWidget {
  const UrclaimApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'URCLAIM LAUNCHER',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: red,
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: background,
        appBarTheme: const AppBarTheme(
          backgroundColor: panel,
          foregroundColor: Colors.white,
        ),
        useMaterial3: true,
      ),
      home: const DownloadCheckScreen(),
    );
  }
}

Future<bool> launchGeometryDash() async {
  try {
    const intent = AndroidIntent(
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
      backgroundColor: darkRed,
    ),
  );
}

class DownloadCheckScreen extends StatelessWidget {
  const DownloadCheckScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [darkRed, background, background],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(25),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Icon(Icons.hexagon, size: 100, color: red),
                  const SizedBox(height: 25),
                  const Text(
                    'URCLAIM LAUNCHER',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 27,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 2,
                    ),
                  ),
                  const SizedBox(height: 30),
                  const Text(
                    'Did you download this from the real URCLAIM.COM?',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 19),
                  ),
                  const SizedBox(height: 35),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const WelcomeScreen(),
                          ),
                        );
                      },
                      child: const Text('YES'),
                    ),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: OutlinedButton(
                      onPressed: () {
                        Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (_) => const WarningScreen(),
                          ),
                        );
                      },
                      child: const Text('NO'),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class WarningScreen extends StatelessWidget {
  const WarningScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(
                  Icons.shield_outlined,
                  color: Colors.orangeAccent,
                  size: 90,
                ),
                const SizedBox(height: 25),
                const Text(
                  'UNOFFICIAL DOWNLOAD',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Colors.orangeAccent,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Get it from the real URCLAIM.COM website!',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 19),
                ),
                const SizedBox(height: 15),
                const Text(
                  'Unofficial downloads could contain harmful files or malware.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 25),
                const Text(
                  'PLAY IF YOU DARE!',
                  style: TextStyle(
                    fontSize: 25,
                    color: red,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 30),
                FilledButton(
                  onPressed: () => Navigator.pop(context),
                  child: const Text('GO BACK'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.all(25),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.hexagon, size: 100, color: red),
                const SizedBox(height: 25),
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
                    color: red,
                    letterSpacing: 3,
                  ),
                ),
                const SizedBox(height: 25),
                const Text(
                  'CREATE. CUSTOMIZE. SHARE.',
                  style: TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 40),
                const Text(
                  'Make sure to subscribe to my channel!',
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: 30),
                SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    onPressed: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (_) => const LauncherScreen(),
                        ),
                      );
                    },
                    child: const Text('CONTINUE'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class LauncherScreen extends StatefulWidget {
  const LauncherScreen({super.key});

  @override
  State<LauncherScreen> createState() => _LauncherScreenState();
}

class _LauncherScreenState extends State<LauncherScreen> {
  int selectedTab = 0;

  final pages = const [
    HomePage(),
    ModStorePage(),
    AICreatorPage(),
    MyModsPage(),
    CommunityPage(),
    AccountPage(),
  ];

  final titles = [
    'URCLAIM HOME',
    'MOD STORE',
    'AI CREATOR',
    'MY MODS',
    'COMMUNITY',
    'ACCOUNT',
  ];

  Future<void> confirmExit() async {
    final shouldExit = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: panel,
        title: const Text('EVERYTHING IS ALL RIGHT!'),
        content: const Text(
          'Thanks for using URCLAIM LAUNCHER. '
          'Unsaved changes may be lost.',
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext, false),
            child: const Text('CANCEL'),
          ),
          FilledButton(
            onPressed: () => Navigator.pop(dialogContext, true),
            child: const Text('EXIT'),
          ),
        ],
      ),
    );

    if (shouldExit == true) {
      SystemNavigator.pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return PopScope(
      canPop: false,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop) confirmExit();
      },
      child: Scaffold(
        appBar: AppBar(
          backgroundColor: panel,
          title: Text(titles[selectedTab]),
          actions: [
            IconButton(
              tooltip: 'Exit',
              onPressed: confirmExit,
              icon: const Icon(Icons.close),
            ),
          ],
        ),
        body: IndexedStack(
          index: selectedTab,
          children: pages,
        ),
        bottomNavigationBar: NavigationBar(
          backgroundColor: panel,
          indicatorColor: darkRed,
          selectedIndex: selectedTab,
          onDestinationSelected: (index) {
            setState(() => selectedTab = index);
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home, color: red),
              label: 'Home',
            ),
            NavigationDestination(
              icon: Icon(Icons.store_outlined),
              label: 'Mods',
            ),
            NavigationDestination(
              icon: Icon(Icons.auto_awesome),
              label: 'AI',
            ),
            NavigationDestination(
              icon: Icon(Icons.folder_outlined),
              label: 'My Mods',
            ),
            NavigationDestination(
              icon: Icon(Icons.people_outline),
              label: 'Community',
            ),
            NavigationDestination(
              icon: Icon(Icons.account_circle_outlined),
              label: 'Account',
            ),
          ],
        ),
      ),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [darkRed, panel],
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(Icons.hexagon, size: 55, color: red),
              SizedBox(height: 15),
              Text(
                'WELCOME BACK!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text('Your Geometry Dash modding workspace.'),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const Text(
          'GEOMETRY DASH',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        const GameLaunchButton(),
        const SizedBox(height: 25),
        const Text(
          'QUICK ACCESS',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        const FeatureCard(
          icon: Icons.store,
          title: 'Mod Store',
          description: 'Explore available mods.',
        ),
        const FeatureCard(
          icon: Icons.auto_awesome,
          title: 'AI Creator',
          description: 'Plan your next mod.',
        ),
        const FeatureCard(
          icon: Icons.folder,
          title: 'My Mods',
          description: 'View your projects.',
        ),
      ],
    );
  }
}

class GameLaunchButton extends StatelessWidget {
  const GameLaunchButton({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: FilledButton.icon(
        style: FilledButton.styleFrom(
          backgroundColor: red,
          foregroundColor: Colors.white,
          padding: const EdgeInsets.symmetric(vertical: 18),
        ),
        onPressed: () async {
          final opened = await launchGeometryDash();
          if (!context.mounted) return;

          showMessage(
            context,
            opened
                ? 'Opening Geometry Dash...'
                : 'Could not open Geometry Dash. Make sure it is installed.',
          );
        },
        icon: const Icon(Icons.play_arrow),
        label: const Text('PLAY GEOMETRY DASH'),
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
      color: panel,
      child: ListTile(
        leading: Icon(icon, color: red, size: 30),
        title: Text(title),
        subtitle: Text(description),
        trailing: const Icon(Icons.arrow_forward_ios, size: 15),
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
  final searchController = TextEditingController();

  final mods = [
    'DEMO DEMO DEMO',
    'Auto Deco',
    'Level Tools',
    'Practice Helper',
    'Custom Icons',
    'Editor Enhancements',
    'Color Tools',
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filtered = mods
        .where(
          (mod) => mod.toLowerCase().contains(
                searchController.text.toLowerCase(),
              ),
        )
        .toList();

    return Column(
      children: [
        Padding(
          padding: const EdgeInsets.all(16),
          child: TextField(
            controller: searchController,
            onChanged: (_) => setState(() {}),
            decoration: InputDecoration(
              hintText: 'Search mods...',
              prefixIcon: const Icon(Icons.search, color: red),
              filled: true,
              fillColor: panel,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: BorderSide.none,
              ),
            ),
          ),
        ),
        Expanded(
          child: filtered.isEmpty
              ? const Center(child: Text('No matching mods found.'))
              : ListView.builder(
                  itemCount: filtered.length,
                  itemBuilder: (context, index) {
                    final isDemo =
                        filtered[index] == 'DEMO DEMO DEMO';

                    return Card(
                      color: panel,
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 5,
                      ),
                      child: ListTile(
                        leading: const Icon(
                          Icons.extension,
                          color: red,
                        ),
                        title: Text(filtered[index]),
                        subtitle: Text(
                          isDemo
                              ? 'Pre-installed demo listing'
                              : 'Demo listing - download not connected',
                        ),
                        trailing: const Icon(Icons.info_outline),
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
  final promptController = TextEditingController();

  String message = 'Describe the mod you want to create.';

  @override
  void dispose() {
    promptController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(18),
      children: [
        const Icon(Icons.auto_awesome, size: 65, color: red),
        const SizedBox(height: 15),
        const Text(
          'URCLAIM AI CREATOR',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 20),
        TextField(
          controller: promptController,
          minLines: 4,
          maxLines: 7,
          decoration: const InputDecoration(
            filled: true,
            fillColor: panel,
            hintText: 'Example: Create a new editor tool...',
            border: OutlineInputBorder(),
          ),
        ),
        const SizedBox(height: 15),
        FilledButton.icon(
          style: FilledButton.styleFrom(backgroundColor: red),
          onPressed: () {
            setState(() {
              message = promptController.text.trim().isEmpty
                  ? 'Please enter a prompt.'
                  : 'AI service is not connected yet. Your prompt has not been generated.';
            });
          },
          icon: const Icon(Icons.auto_awesome),
          label: const Text('GENERATE MOD'),
        ),
        const SizedBox(height: 20),
        Card(
          color: panel,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Text(message),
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
        const Icon(Icons.folder_open, size: 75, color: red),
        const SizedBox(height: 20),
        const Text(
          'MY MODS',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 20),
        Card(
          color: panel,
          child: const ListTile(
            leading: Icon(Icons.extension, color: red),
            title: Text('DEMO DEMO DEMO'),
            subtitle: Text('Pre-installed demo mod'),
            trailing: Icon(Icons.check_circle, color: Colors.green),
          ),
        ),
        const S
