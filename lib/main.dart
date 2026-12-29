import 'package:material_ui/material_ui.dart';
import 'core/modules/module_manifest.dart';

void main() {
  runApp(const VoidexApp());
}

class VoidexApp extends StatelessWidget {
  const VoidexApp({super.key});

  @override
  Widget build(BuildContext context) {
    const orange = Color(0xFFFF8A24);
    const background = Color(0xFF090909);

    return MaterialApp(
      title: 'VOIDEX THE UMBRELLA',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: background,
        colorScheme: const ColorScheme.dark(
          primary: orange,
          secondary: Color(0xFFFFB45E),
          surface: Color(0xFF171411),
        ),
        useMaterial3: true,
        appBarTheme: const AppBarTheme(
          backgroundColor: background,
          foregroundColor: Colors.white,
          elevation: 0,
          centerTitle: false,
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF171411),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFF49301C)),
          ),
        ),
      ),
      home: const VoidexHomePage(),
    );
  }
}

class VoidexHomePage extends StatefulWidget {
  const VoidexHomePage({super.key});

  @override
  State<VoidexHomePage> createState() => _VoidexHomePageState();
}

class _VoidexHomePageState extends State<VoidexHomePage> {
  int _selectedIndex = 0;

  static const _pages = <Widget>[
    HomeDashboard(),
    RoomsPage(),
    ProjectsPage(),
    ProfilePage(),
  ];

  static const _titles = <String>[
    'VOIDEX',
    'Rooms',
    'Projects',
    'Profile',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            Container(
              width: 9,
              height: 9,
              decoration: const BoxDecoration(
                color: Color(0xFFFF8A24),
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Color(0x99FF8A24),
                    blurRadius: 12,
                    spreadRadius: 2,
                  ),
                ],
              ),
            ),
            const SizedBox(width: 12),
            Text(
              _titles[_selectedIndex],
              style: const TextStyle(
                letterSpacing: 4,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Notifications (coming later)',
            onPressed: () => _showComingSoon(context, 'Notifications'),
            icon: const Icon(Icons.notifications_none_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: IndexedStack(
          index: _selectedIndex,
          children: _pages,
        ),
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: (index) {
          setState(() => _selectedIndex = index);
        },
        backgroundColor: const Color(0xFF100E0C),
        indicatorColor: const Color(0x44FF8A24),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.grid_view_rounded),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.door_front_door_outlined),
            label: 'Rooms',
          ),
          NavigationDestination(
            icon: Icon(Icons.layers_outlined),
            label: 'Projects',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline_rounded),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

class HomeDashboard extends StatelessWidget {
  const HomeDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 28),
      children: [
        const Text(
          'ONE ECOSYSTEM.',
          style: TextStyle(
            color: Color(0xFFFFA34D),
            letterSpacing: 3,
            fontSize: 12,
            fontWeight: FontWeight.w700,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Many worlds.\nOne home.',
          style: TextStyle(
            fontSize: 34,
            height: 1.08,
            fontWeight: FontWeight.w800,
          ),
        ),
        const SizedBox(height: 12),
        Text(
          'Your projects, creative spaces and AI tools — connected.',
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.65),
            fontSize: 15,
            height: 1.45,
          ),
        ),
        const SizedBox(height: 24),
        const _ReleaseCard(),
        const SizedBox(height: 26),
        const _SectionHeading(title: 'AI UNIVERSE', action: 'Explore'),
        const SizedBox(height: 12),
        const Row(
          children: [
            Expanded(
              child: _FeatureCard(
                icon: Icons.graphic_eq_rounded,
                title: 'PICKEL',
                subtitle: 'Personal assistant',
              ),
            ),
            SizedBox(width: 12),
            Expanded(
              child: _FeatureCard(
                icon: Icons.bolt_rounded,
                title: 'VEXA',
                subtitle: 'Formerly TITAN',
              ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        const _FeatureCard(
          icon: Icons.public_rounded,
          title: 'GAIA',
          subtitle: 'Heart of the World • Seven systems',
          wide: true,
        ),
        const SizedBox(height: 26),
        const _SectionHeading(title: 'YOUR UNIVERSE', action: 'All rooms'),
        const SizedBox(height: 12),
        const _RoomGrid(),
        const SizedBox(height: 20),
        Text(
          'Early foundation • Features are added and verified in stages.',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: Colors.white.withValues(alpha: 0.42),
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

class _ReleaseCard extends StatelessWidget {
  const _ReleaseCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        gradient: const LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [Color(0xFF38200F), Color(0xFF17110C), Color(0xFF101010)],
        ),
        border: Border.all(color: const Color(0xFFFF8A24).withValues(alpha: 0.6)),
      ),
      child: const Row(
        children: [
          Icon(Icons.auto_awesome, color: Color(0xFFFFA34D), size: 30),
          SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'THE UMBRELLA IS TAKING SHAPE',
                  style: TextStyle(
                    color: Color(0xFFFFB56D),
                    fontSize: 10,
                    letterSpacing: 1.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Target release • 12 January 2027',
                  style: TextStyle(fontWeight: FontWeight.w600),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  const _SectionHeading({required this.title, required this.action});

  final String title;
  final String action;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(
            letterSpacing: 1.8,
            fontSize: 12,
            fontWeight: FontWeight.w800,
          ),
        ),
        Text(
          action,
          style: const TextStyle(
            color: Color(0xFFFFA34D),
            fontSize: 11,
          ),
        ),
      ],
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    this.wide = false,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: const Color(0xFFFF9A3D), size: 27),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(fontWeight: FontWeight.w800)),
                  const SizedBox(height: 4),
                  Text(
                    subtitle,
                    style: TextStyle(
                      color: Colors.white.withValues(alpha: 0.58),
                      fontSize: 11,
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
}

class _RoomGrid extends StatelessWidget {
  const _RoomGrid();

  static const _roomKeys = <String>{
    'vault',
    'record_room',
    'mp3_room',
    'photo_lab',
    'voice_lab',
    'video_lab',
  };

  static IconData _iconFor(String key) => switch (key) {
        'vault' => Icons.lock_outline_rounded,
        'record_room' => Icons.inventory_2_outlined,
        'mp3_room' => Icons.music_note_rounded,
        'photo_lab' => Icons.photo_camera_outlined,
        'voice_lab' => Icons.mic_none_rounded,
        'video_lab' => Icons.movie_outlined,
        _ => Icons.apps_rounded,
      };

  @override
  Widget build(BuildContext context) {
    final rooms = VoidexModuleCatalog.modules
        .where((module) => _roomKeys.contains(module.key))
        .toList(growable: false);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: rooms.length,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2.35,
      ),
      itemBuilder: (context, index) {
        final room = rooms[index];
        return Card(
          child: InkWell(
            borderRadius: BorderRadius.circular(18),
            onTap: () => _showComingSoon(context, room.name),
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12),
              child: Row(
                children: [
                  Icon(
                    _iconFor(room.key),
                    color: const Color(0xFFFF9A3D),
                    size: 21,
                  ),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      room.name.toUpperCase(),
                      style: const TextStyle(
                        fontSize: 10,
                        letterSpacing: 0.6,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class RoomsPage extends StatelessWidget {
  const RoomsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _PlaceholderPage(
      icon: Icons.door_front_door_outlined,
      title: 'Your rooms',
      description: 'The Vault, Record Room, creative labs and more will live here.',
    );
  }
}

class ProjectsPage extends StatelessWidget {
  const ProjectsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _PlaceholderPage(
      icon: Icons.layers_outlined,
      title: 'Project universe',
      description: 'Connect your apps, websites, games and development projects here.',
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  @override
  Widget build(BuildContext context) {
    return const _PlaceholderPage(
      icon: Icons.person_outline_rounded,
      title: 'Your VOIDEX account',
      description: 'Profile, devices, preferences and security settings are planned here.',
    );
  }
}

class _PlaceholderPage extends StatelessWidget {
  const _PlaceholderPage({
    required this.icon,
    required this.title,
    required this.description,
  });

  final IconData icon;
  final String title;
  final String description;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(28),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, color: const Color(0xFFFF9A3D), size: 48),
            const SizedBox(height: 18),
            Text(title, style: const TextStyle(fontSize: 23, fontWeight: FontWeight.w800)),
            const SizedBox(height: 10),
            Text(
              description,
              textAlign: TextAlign.center,
              style: TextStyle(color: Colors.white.withValues(alpha: 0.6), height: 1.5),
            ),
          ],
        ),
      ),
    );
  }
}

void _showComingSoon(BuildContext context, String feature) {
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text('$feature is planned for a future development milestone.'),
      behavior: SnackBarBehavior.floating,
    ),
  );
}
