import 'package:flutter/material.dart';
import 'package:android_intent_plus/android_intent.dart';

const Color red = Color(0xFFFF1744);
const Color darkBackground = Color(0xFF101010);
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
        scaffoldBackgroundColor: darkBackground,
        colorScheme: ColorScheme.fromSeed(
          seedColor: red,
          brightness: Brightness.dark,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF181818),
          foregroundColor: Colors.white,
        ),
        useMaterial3: true,
      ),
      home: const StartupPage(),
    );
  }
}

// --------------------------------------------------
// GEOMETRY DASH LAUNCHER
// --------------------------------------------------

Future<bool> launchGeometryDash() async {
  try {
    final intent = AndroidIntent(
      action: 'android.intent.action.MAIN',
      category: 'android.intent.category.LAUNCHER',
      package: geometryDashPackage,
    );

    await intent.launch();
    return true;
  } catch (e) {
    return false;
  }
}

void showMessage(BuildContext context, String message) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: red,
    ),
  );
}

// --------------------------------------------------
// STARTUP PAGE
// --------------------------------------------------

class StartupPage extends StatelessWidget {
  const StartupPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.verified_user, size: 85, color: red),
              const SizedBox(height: 25),
              const Text(
                'WELCOME TO URCLAIM',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'Did you download this from the real URCLAIM.COM?',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 17),
              ),
              const SizedBox(height: 30),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: red,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.all(16),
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
              const SizedBox(height: 12),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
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
              ),
              const SizedBox(height: 20),
              const Text(
                'This screen is a confirmation prompt. It does not verify where the APK came from.',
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

// --------------------------------------------------
// WARNING PAGE
// --------------------------------------------------

class WarningPage extends StatelessWidget {
  const WarningPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(25),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Icon(Icons.warning_amber, color: red, size: 90),
              const SizedBox(height: 20),
              const Text(
                'UNOFFICIAL DOWNLOAD',
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                  color: red,
                ),
              ),
              const SizedBox(height: 15),
              const Text(
                'Make sure you download URCLAIM from the official website. Unofficial APK files may be unsafe.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 16),
              ),
              const SizedBox(height: 25),
              const Text(
                'PLAY IF YOU DARE!',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 25),
              ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: red,
                  foregroundColor: Colors.white,
                ),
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

// --------------------------------------------------
// WELCOME PAGE
// --------------------------------------------------

class WelcomePage extends StatelessWidget {
  const WelcomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(25),
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Color(0xFF35000D),
              Color(0xFF101010),
              Color(0xFF101010),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.extension, size: 100, color: red),
            const SizedBox(height: 25),
            const Text(
              'WELCOME TO URCLAIM!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 12),
            const Text(
              'GEODE ALTERNATIVE',
              style: TextStyle(
                color: red,
                fontSize: 21,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              'CREATE. CUSTOMIZE. SHARE.',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 35),
            const Text(
              'Make sure to subscribe to my channel!',
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 30),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: red,
                  foregroundColor: Colors.white,
                  padding: const EdgeInsets.all(17),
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

// --------------------------------------------------
// DASHBOARD
// --------------------------------------------------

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

  void showExitDialog() {
    showDialog(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: const Color(0xFF202020),
          title: const Text('EVERYTHING IS ALL RIGHT!'),
          content: const Text('Do you want to exit URCLAIM LAUNCHER?'),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext),
              child: const Text('CANCEL'),
            ),
            ElevatedButton(
              style: ElevatedButton.styleFrom(
                backgroundColor: red,
                foregroundColor: Colors.white,
              ),
              onPressed: () {
                Navigator.pop(dialogContext);
                showMessage(context, 'You can now close the app.');
              },
              child: const Text('EXIT'),
            ),
          ],
        );
      },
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
            tooltip: 'Exit',
            onPressed: showExitDialog,
            icon: const Icon(Icons.exit_to_app),
          ),
        ],
      ),
      body: IndexedStack(
        index: selectedIndex,
        children: pages,
      ),
      bottomNavigationBar: NavigationBar(
        backgroundColor: const Color(0xFF191919),
        selectedIndex: selectedIndex,
        indicatorColor: red.withValues(alpha: 0.25),
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home, color: red),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.storefront_outlined),
            selectedIcon: Icon(Icons.storefront, color: red),
            label: 'Store',
          ),
          NavigationDestination(
            icon: Icon(Icons.auto_awesome_outlined),
            selectedIcon: Icon(Icons.auto_awesome, color: red),
            label: 'AI',
          ),
          NavigationDestination(
            icon: Icon(Icons.extension_outlined),
            selectedIcon: Icon(Icons.extension, color: red),
            label: 'My Mods',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            selectedIcon: Icon(Icons.people, color: red),
            label: 'Community',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            selectedIcon: Icon(Icons.person, color: red),
            label: 'Account',
          ),
        ],
      ),
    );
  }
}

// --------------------------------------------------
// HOME PAGE
// --------------------------------------------------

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
      padding: const EdgeInsets.all(18),
      children: [
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            color: const Color(0xFF26000A),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: red),
          ),
          child: const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'URCLAIM LAUNCHER',
                style: TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 8),
              Text('Your Geometry Dash modding workspace.'),
              SizedBox(height: 12),
              Text(
                'CREATE. CUSTOMIZE. SHARE.',
                style: TextStyle(
                  color: red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 25),
        const Text(
          'PLAY GEOMETRY DASH',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        Card(
          color: const Color(0xFF202020),
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                IconButton(
                  iconSize: 85,
                  tooltip: 'Open Geometry Dash',
                  onPressed: () => openGame(context),
                  icon: const Icon(
                    Icons.sports_esports,
                    color: red,
                  ),
                ),
                const Text(
                  'GEOMETRY DASH',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 12),
                ElevatedButton.icon(
                  style: ElevatedButton.styleFrom(
                    backgroundColor: red,
                    foregroundColor: Colors.white,
                  ),
                  onPressed: () => openGame(context),
                  icon: const Icon(Icons.play_arrow),
                  label: const Text('PLAY GAME'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 25),
        const Text(
          'EXPLORE URCLAIM',
          style: TextStyle(fontSize: 19, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),
        const FeatureCard(
          icon: Icons.store,
          title: 'Mod Store',
          description: 'Explore the mod list.',
        ),
        const FeatureCard(
          icon: Icons.auto_awesome,
          title: 'AI Creator',
          description: 'Describe a mod idea.',
        ),
        const FeatureCard(
          icon: Icons.extension,
          title: 'My Mods',
          description: 'View your saved mod ideas.',
        ),
        const SizedBox(height: 20),
        const Text(
          'Note: These are launcher interface features. Actual mod installation and loading require a compatible mod-loading system.',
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
      color: const Color(0xFF202020),
      child: ListTile(
        leading: Icon(icon, color: red, size: 32),
        title: Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Text(description),
      ),
    );
  }
}

// --------------------------------------------------
// MOD STORE
// --------------------------------------------------

class ModStorePage extends StatefulWidget {
  const ModStorePage({super.key});

  @override
  State<ModStorePage> createState() => _ModStorePageState();
}

class _ModStorePageState extends State<ModStorePage> {
  final TextEditingController searchController = TextEditingController();

  final List<String> mods = [
    'DEMO DEMO DEMO',
    'Auto Deco',
    'Impossible Layout List',
    'Frame Perfect Counter',
    'Practice Helper',
  ];

  @override
  void dispose() {
    searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final filteredMods = mods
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
              fillColor: const Color(0xFF202020),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
              ),
            ),
          ),
        ),
        Expanded(
          child: filteredMods.isEmpty
              ? const Center(child: Text('No mods found.'))
              : ListView.builder(
                  itemCount: filteredMods.length,
                  itemBuilder: (context, index) {
                    return Card(
                      color: const Color(0xFF202020),
                      margin: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 6,
                      ),
                      child: ListTile(
                        leading: const Icon(
                          Icons.extension,
                          color: red,
                          size: 32,
                        ),
                        title: Text(
                          filteredMods[index],
                          style: const TextStyle(
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        subtitle: const Text('Demo listing'),
                        trailing: const Icon(
                          Icons.info_outline,
                          color: Colors.white70,
                        ),
                        onTap: () {
                          showMessage(
                            context,
                            'This is a demo listing. Downloads are not connected yet.',
                          );
                        },
                      ),
                
