import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/foundation.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'firebase_options.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';
// 1. New Import for the Splash Screen
import 'splash_screen.dart';

final GlobalKey<_MyAppState> _appKey = GlobalKey<_MyAppState>();

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  if (kIsWeb) {
    await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  } else {
    await Firebase.initializeApp();
  }
  runApp(MyApp(key: _appKey));
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  ThemeMode _mode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      _mode = _mode == ThemeMode.light ? ThemeMode.dark : ThemeMode.light;
    });
  }

  bool get isDark => _mode == ThemeMode.dark;

  @override
  Widget build(BuildContext context) {
    // Modern gradient color scheme
    final colorScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF6366F1), // Indigo-500
      primary: const Color(0xFF6366F1),
      secondary: const Color(0xFF8B5CF6), // Purple-500
    );
    final darkScheme = ColorScheme.fromSeed(
      seedColor: const Color(0xFF6366F1),
      primary: const Color(0xFF818CF8), // Lighter indigo for dark mode
      secondary: const Color(0xFFA78BFA),
      brightness: Brightness.dark,
    );

    return MaterialApp(
      title: 'Jhutput Ride',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: colorScheme,
        scaffoldBackgroundColor: const Color(0xFFF8FAFC),
        appBarTheme: AppBarTheme(
          centerTitle: false,
          backgroundColor: Colors.white,
          foregroundColor: const Color(0xFF1E293B),
          elevation: 0,
          shadowColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          titleTextStyle: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: const Color(0xFF1E293B), letterSpacing: -0.5),
        ),
        textTheme: GoogleFonts.interTextTheme().copyWith(
          headlineSmall: GoogleFonts.inter(fontWeight: FontWeight.w700, letterSpacing: -0.5),
          titleLarge: GoogleFonts.inter(fontWeight: FontWeight.w700, letterSpacing: -0.5),
          titleMedium: GoogleFonts.inter(fontWeight: FontWeight.w600, letterSpacing: -0.3),
          bodyLarge: GoogleFonts.inter(letterSpacing: -0.2),
          bodyMedium: GoogleFonts.inter(letterSpacing: -0.2),
        ),
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          backgroundColor: const Color(0xFF1E293B),
          contentTextStyle: GoogleFonts.inter(color: Colors.white),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        navigationBarTheme: NavigationBarThemeData(
          labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
          backgroundColor: Colors.white,
          indicatorColor: colorScheme.primaryContainer,
          elevation: 0,
          height: 70,
          labelTextStyle: WidgetStateProperty.resolveWith((states) {
            if (states.contains(WidgetState.selected)) {
              return GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: colorScheme.primary);
            }
            return GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w500, color: const Color(0xFF64748B));
          }),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFFE2E8F0), width: 1),
            borderRadius: BorderRadius.circular(12),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFFE2E8F0), width: 1),
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: colorScheme.primary, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          errorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFFEF4444), width: 1),
            borderRadius: BorderRadius.circular(12),
          ),
          focusedErrorBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFFEF4444), width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
          labelStyle: GoogleFonts.inter(color: const Color(0xFF64748B), fontWeight: FontWeight.w500),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: colorScheme.primary,
            foregroundColor: Colors.white,
            elevation: 0,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            textStyle: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 15, letterSpacing: -0.2),
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shadowColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0xFFE2E8F0), width: 1),
          ),
        ),
        chipTheme: ChipThemeData(
          labelStyle: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 13),
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
          backgroundColor: colorScheme.surfaceContainerHighest,
          selectedColor: colorScheme.primaryContainer,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        dividerTheme: const DividerThemeData(color: Color(0xFFE2E8F0), thickness: 1, space: 1),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        colorScheme: darkScheme,
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        appBarTheme: AppBarTheme(
          centerTitle: false,
          backgroundColor: const Color(0xFF1E293B),
          foregroundColor: Colors.white,
          elevation: 0,
          shadowColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          titleTextStyle: GoogleFonts.inter(fontSize: 20, fontWeight: FontWeight.w700, color: Colors.white, letterSpacing: -0.5),
        ),
        textTheme: GoogleFonts.interTextTheme(ThemeData.dark().textTheme).copyWith(
          headlineSmall: GoogleFonts.inter(fontWeight: FontWeight.w700, letterSpacing: -0.5, color: Colors.white),
          titleLarge: GoogleFonts.inter(fontWeight: FontWeight.w700, letterSpacing: -0.5, color: Colors.white),
          titleMedium: GoogleFonts.inter(fontWeight: FontWeight.w600, letterSpacing: -0.3, color: Colors.white),
        ),
        snackBarTheme: SnackBarThemeData(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        navigationBarTheme: NavigationBarThemeData(labelBehavior: NavigationDestinationLabelBehavior.alwaysShow, backgroundColor: const Color(0xFF1E293B), indicatorColor: darkScheme.primaryContainer, elevation: 0, height: 70),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: const Color(0xFF1E293B),
          border: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFF334155), width: 1),
            borderRadius: BorderRadius.circular(12),
          ),
          enabledBorder: OutlineInputBorder(
            borderSide: const BorderSide(color: Color(0xFF334155), width: 1),
            borderRadius: BorderRadius.circular(12),
          ),
          focusedBorder: OutlineInputBorder(
            borderSide: BorderSide(color: darkScheme.primary, width: 2),
            borderRadius: BorderRadius.circular(12),
          ),
          contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: darkScheme.primary,
            foregroundColor: Colors.white,
            elevation: 0,
            shadowColor: Colors.transparent,
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
            textStyle: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 15),
          ),
        ),
        cardTheme: CardThemeData(
          color: const Color(0xFF1E293B),
          elevation: 0,
          shadowColor: Colors.transparent,
          surfaceTintColor: Colors.transparent,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
            side: const BorderSide(color: Color(0xFF334155), width: 1),
          ),
        ),
        chipTheme: ChipThemeData(
          labelStyle: GoogleFonts.inter(fontWeight: FontWeight.w600),
          backgroundColor: darkScheme.surfaceContainerHighest,
          selectedColor: darkScheme.primaryContainer,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        ),
        dividerTheme: const DividerThemeData(color: Color(0xFF334155), thickness: 1),
      ),
      // 2. Set the starting screen to the new InitialScreen
      home: const InitialScreen(),
    );
  }
}

// 3. New Widget to handle the splash screen delay and transition
class InitialScreen extends StatefulWidget {
  const InitialScreen({super.key});

  @override
  State<InitialScreen> createState() => _InitialScreenState();
}

class _InitialScreenState extends State<InitialScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  void _navigateToHome() async {
    // Wait for a brief period (e.g., 3 seconds)
    await Future.delayed(const Duration(seconds: 3));

    if (mounted) {
      // Navigate to AuthGate after the delay, replacing the splash screen route
      Navigator.of(context).pushReplacement(MaterialPageRoute(builder: (_) => const AuthGate()));
    }
  }

  @override
  Widget build(BuildContext context) {
    // Display the SplashScreen from the new file
    return const SplashScreen();
  }
}
// ---

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    if (kIsWeb && Firebase.apps.isEmpty) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(body: Center(child: CircularProgressIndicator()));
        }
        if (snapshot.hasData) {
          return const HomeScreen();
        }
        return const LoginScreen();
      },
    );
  }
}

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _index = 0; // 0: Home, 1: Profile or Offers for lander, 2: Profile for lander
  String? _userRole;
  String? _userId;
  bool _showLanderNav = false;

  @override
  Widget build(BuildContext context) {
    final user = FirebaseAuth.instance.currentUser;
    return Scaffold(
      appBar: AppBar(
        title: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: Image.asset('assets/logo.png', height: 40, width: 40, fit: BoxFit.cover),
            ),
            const SizedBox(width: 12),
            const Text('Jhutput Ride'),
          ],
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 8),
            decoration: BoxDecoration(color: Theme.of(context).colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(10)),
            child: IconButton(
              onPressed: () async {
                await FirebaseAuth.instance.signOut();
              },
              icon: const Icon(Icons.logout_rounded),
              tooltip: 'Sign out',
            ),
          ),
        ],
      ),
      body: (_showLanderNav && _userRole == 'lander' && _index == 2 && user != null) || (_userRole == 'rider' && _index == 2 && user != null)
          ? ProfileScreen(
              uid: user.uid,
              onProfileViewed: _userRole == 'lander'
                  ? () {
                      setState(() {
                        _showLanderNav = true;
                      });
                    }
                  : null,
            )
          : (_showLanderNav && _userRole == 'lander' && _index == 1 && _userId != null)
          ? OffersListScreen(landerUid: _userId!)
          : (_userRole == 'rider' && _index == 1 && _userId != null)
          ? RiderOffersScreen(riderUid: _userId!)
          : StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
              stream: FirebaseFirestore.instance.collection('users').doc(user?.uid).snapshots(),
              builder: (context, snapshot) {
                if (snapshot.hasError) {
                  final msg = snapshot.error.toString();
                  final isPerm = msg.contains('permission-denied');
                  return Center(child: Text(isPerm ? 'Firestore: insufficient permissions to read your profile.' : 'Error loading profile: $msg'));
                }
                final role = snapshot.data?.data()?['role'] as String?;
                final email = user?.email ?? user?.uid;
                if (_userRole != role) {
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    setState(() {
                      _userRole = role;
                      _userId = user?.uid;
                      if (role == 'lander') {
                        _showLanderNav = true;
                      }
                    });
                  });
                }
                _userRole = role;
                _userId = user?.uid;
                if (role == 'lander' && user != null) {
                  return LanderDashboard(userId: user.uid, email: email ?? user.uid);
                }
                if (role == 'rider') {
                  return const RiderDashboard();
                }
                return Center(child: Text('Signed in as: ${email ?? user?.uid}\nRole: ${role ?? 'unknown'}'));
              },
            ),
      floatingActionButton: _showLanderNav && _index == 0 && _userRole == 'lander' && _userId != null
          ? FloatingActionButton.extended(
              onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => AddBikeForm(ownerUid: _userId!))),
              icon: const Icon(Icons.add_rounded),
              label: const Text('Add Bike'),
              backgroundColor: Theme.of(context).colorScheme.primary,
              foregroundColor: Colors.white,
              elevation: 4,
            )
          : null,
      bottomNavigationBar: NavigationBar(
        selectedIndex: _index,
        onDestinationSelected: (i) => setState(() => _index = i),
        elevation: 3,
        destinations: _showLanderNav && _userRole == 'lander'
            ? const [
                NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
                NavigationDestination(icon: Icon(Icons.mail_outline), selectedIcon: Icon(Icons.mail), label: 'Offers'),
                NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
              ]
            : const [
                NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
                NavigationDestination(icon: Icon(Icons.mail_outline), selectedIcon: Icon(Icons.mail), label: 'Offers'),
                NavigationDestination(icon: Icon(Icons.person_outline), selectedIcon: Icon(Icons.person), label: 'Profile'),
              ],
      ),
    );
  }
}

class LanderDashboard extends StatefulWidget {
  final String userId;
  final String email;
  const LanderDashboard({super.key, required this.userId, required this.email});

  @override
  State<LanderDashboard> createState() => _LanderDashboardState();
}

class _LanderDashboardState extends State<LanderDashboard> {
  String _filter = 'mine'; // 'mine' or 'all'

  @override
  Widget build(BuildContext context) {
    final query = FirebaseFirestore.instance.collection('bikes');
    final stream = _filter == 'mine' ? query.where('ownerUid', isEqualTo: widget.userId).snapshots() : query.orderBy('createdAt', descending: true).snapshots();

    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Theme.of(context).colorScheme.primaryContainer.withOpacity(0.1), Theme.of(context).scaffoldBackgroundColor], stops: const [0.0, 0.3]),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('My Fleet', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontSize: 28)),
                      const SizedBox(height: 4),
                      Text('Manage your bikes', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: const Color(0xFF64748B))),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              children: [
                Expanded(
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 4),
                    decoration: BoxDecoration(color: Theme.of(context).colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(12)),
                    child: Row(
                      children: [
                        Expanded(
                          child: InkWell(
                            onTap: () => setState(() => _filter = 'mine'),
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(color: _filter == 'mine' ? Theme.of(context).colorScheme.primary : Colors.transparent, borderRadius: BorderRadius.circular(10)),
                              alignment: Alignment.center,
                              child: Text(
                                'My Bikes',
                                style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 14, color: _filter == 'mine' ? Colors.white : const Color(0xFF64748B)),
                              ),
                            ),
                          ),
                        ),
                        Expanded(
                          child: InkWell(
                            onTap: () => setState(() => _filter = 'all'),
                            borderRadius: BorderRadius.circular(10),
                            child: Container(
                              padding: const EdgeInsets.symmetric(vertical: 12),
                              decoration: BoxDecoration(color: _filter == 'all' ? Theme.of(context).colorScheme.primary : Colors.transparent, borderRadius: BorderRadius.circular(10)),
                              alignment: Alignment.center,
                              child: Text(
                                'All Bikes',
                                style: GoogleFonts.inter(fontWeight: FontWeight.w600, fontSize: 14, color: _filter == 'all' ? Colors.white : const Color(0xFF64748B)),
                              ),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: stream,
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    final msg = snapshot.error.toString();
                    final isPerm = msg.contains('permission-denied');
                    return Center(child: Text(isPerm ? 'Firestore: insufficient permissions to list bikes.' : 'Error loading bikes: $msg'));
                  }
                  if (!snapshot.hasData) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  var docs = snapshot.data!.docs;
                  if (docs.isEmpty) {
                    return Center(child: Text(_filter == 'mine' ? 'No bikes yet. Tap Add to create your first bike.' : 'No bikes found'));
                  }
                  if (_filter == 'mine') {
                    docs = [...docs]
                      ..sort((a, b) {
                        final ta = a.data()['createdAt'];
                        final tb = b.data()['createdAt'];
                        DateTime da;
                        DateTime db;
                        if (ta is Timestamp) {
                          da = ta.toDate();
                        } else if (ta is DateTime) {
                          da = ta;
                        } else {
                          da = DateTime.fromMillisecondsSinceEpoch(0);
                        }
                        if (tb is Timestamp) {
                          db = tb.toDate();
                        } else if (tb is DateTime) {
                          db = tb;
                        } else {
                          db = DateTime.fromMillisecondsSinceEpoch(0);
                        }
                        return db.compareTo(da);
                      });
                  }
                  return ListView.separated(
                    padding: const EdgeInsets.only(top: 4, bottom: 80),
                    itemCount: docs.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, i) {
                      final d = docs[i].data();
                      final ownerUid = d['ownerUid'] as String?;
                      final bikeId = docs[i].id;
                      final isOwner = ownerUid == widget.userId;
                      final isAvailable = d['status'] == 'available';
                      return Card(
                        child: InkWell(
                          onTap: () {
                            if (ownerUid != null && ownerUid.isNotEmpty) {
                              Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProfileScreen(uid: ownerUid)));
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Owner not found for this bike')));
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Column(
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        gradient: LinearGradient(colors: [Theme.of(context).colorScheme.primary.withOpacity(0.2), Theme.of(context).colorScheme.secondary.withOpacity(0.2)]),
                                        borderRadius: BorderRadius.circular(12),
                                      ),
                                      child: Icon(Icons.pedal_bike, color: Theme.of(context).colorScheme.primary, size: 28),
                                    ),
                                    const SizedBox(width: 14),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            children: [
                                              Expanded(
                                                child: Text(d['plateNumber'] ?? 'N/A', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, fontSize: 17)),
                                              ),
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                                decoration: BoxDecoration(
                                                  color: const Color(0xFF10B981).withOpacity(0.1),
                                                  borderRadius: BorderRadius.circular(8),
                                                  border: Border.all(color: const Color(0xFF10B981).withOpacity(0.3), width: 1),
                                                ),
                                                child: Text(
                                                  'Rs ${d['ratePerHour']}/hr',
                                                  style: GoogleFonts.inter(fontWeight: FontWeight.w700, color: const Color(0xFF10B981), fontSize: 13),
                                                ),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 8),
                                          Row(
                                            children: [
                                              Container(
                                                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                                decoration: BoxDecoration(color: Theme.of(context).colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(6)),
                                                child: Text(
                                                  '${d['cc']}cc',
                                                  style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF64748B)),
                                                ),
                                              ),
                                              const SizedBox(width: 8),
                                              const Icon(Icons.location_on_outlined, size: 14, color: Color(0xFF64748B)),
                                              const SizedBox(width: 4),
                                              Expanded(
                                                child: Text(d['location'] ?? 'Unknown', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF64748B))),
                                              ),
                                            ],
                                          ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                                if (isOwner) ...[
                                  const SizedBox(height: 12),
                                  const Divider(height: 1),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.all(6),
                                        decoration: BoxDecoration(color: (isAvailable ? const Color(0xFF10B981) : const Color(0xFFEF4444)).withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                                        child: Icon(isAvailable ? Icons.check_circle_rounded : Icons.cancel_rounded, size: 16, color: isAvailable ? const Color(0xFF10B981) : const Color(0xFFEF4444)),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        isAvailable ? 'Available' : 'Unavailable',
                                        style: GoogleFonts.inter(color: isAvailable ? const Color(0xFF10B981) : const Color(0xFFEF4444), fontWeight: FontWeight.w600, fontSize: 14),
                                      ),
                                      const Spacer(),
                                      Switch(
                                        value: isAvailable,
                                        activeColor: const Color(0xFF10B981),
                                        onChanged: (val) async {
                                          try {
                                            await FirebaseFirestore.instance.collection('bikes').doc(bikeId).update({'status': val ? 'available' : 'unavailable'});
                                          } on FirebaseException catch (e) {
                                            if (context.mounted) {
                                              ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: ${e.message}')));
                                            }
                                          }
                                        },
                                      ),
                                    ],
                                  ),
                                ],
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OffersListScreen extends StatelessWidget {
  final String landerUid;
  const OffersListScreen({super.key, required this.landerUid});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Offers'), centerTitle: true),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance.collection('offers').where('landerUid', isEqualTo: landerUid).where('deletedByLander', isEqualTo: false).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            final msg = snapshot.error.toString();
            return Center(child: Text('Error: $msg'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No offers received yet'));
          }
          final offers = snapshot.data!.docs;
          return ListView.separated(
            padding: const EdgeInsets.only(top: 16),
            itemCount: offers.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, i) {
              final offer = offers[i].data();
              final offerId = offers[i].id;
              final bikeId = offer['bikeId'] as String?;
              final riderUid = offer['riderUid'] as String?;
              final offeredPrice = offer['offeredPrice'];
              final startTime = (offer['startTime'] as Timestamp?)?.toDate();
              final endTime = (offer['endTime'] as Timestamp?)?.toDate();
              final status = offer['status'] ?? 'pending';

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text('Offer #${i + 1}', style: Theme.of(context).textTheme.titleMedium)),
                          Chip(label: Text(status), backgroundColor: status == 'pending' ? Colors.orange : Colors.grey),
                          IconButton(
                            icon: const Icon(Icons.delete_outline, color: Color(0xFFEF4444)),
                            onPressed: () => _deleteOffer(context, offerId),
                            tooltip: 'Delete Offer',
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      if (bikeId != null)
                        FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                          future: FirebaseFirestore.instance.collection('bikes').doc(bikeId).get(),
                          builder: (context, bikeSnap) {
                            if (bikeSnap.hasData && bikeSnap.data?.data() != null) {
                              final bike = bikeSnap.data!.data()!;
                              return Text('Bike: ${bike['plateNumber']} • ${bike['cc']}cc', style: const TextStyle(fontWeight: FontWeight.bold));
                            }
                            return const Text('Bike: Loading...');
                          },
                        ),
                      const SizedBox(height: 8),
                      if (riderUid != null)
                        FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                          future: FirebaseFirestore.instance.collection('users').doc(riderUid).get(),
                          builder: (context, userSnap) {
                            if (userSnap.hasData && userSnap.data?.data() != null) {
                              final rider = userSnap.data!.data()!;
                              final contact = rider['contactNumber'] ?? 'N/A';
                              return Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text('Rider: ${rider['username'] ?? rider['email'] ?? 'Unknown'}'),
                                  const SizedBox(height: 4),
                                  Row(
                                    children: [
                                      const Icon(Icons.phone, size: 16),
                                      const SizedBox(width: 4),
                                      Text('$contact'),
                                      if (contact != 'N/A') ...[
                                        const SizedBox(width: 8),
                                        ElevatedButton.icon(
                                          icon: const Icon(Icons.call, size: 16),
                                          label: const Text('Call'),
                                          style: ElevatedButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8), minimumSize: Size.zero),
                                          onPressed: () async {
                                            final uri = Uri.parse('tel:$contact');
                                            if (await canLaunchUrl(uri)) {
                                              await launchUrl(uri);
                                            } else {
                                              if (context.mounted) {
                                                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Cannot open phone dialer')));
                                              }
                                            }
                                          },
                                        ),
                                      ],
                                    ],
                                  ),
                                ],
                              );
                            }
                            return const Text('Rider: Loading...');
                          },
                        ),
                      const SizedBox(height: 8),
                      Text('Offered Price: Rs $offeredPrice/hr', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 8),
                      if (startTime != null) Text('Start: ${startTime.day}/${startTime.month}/${startTime.year} ${startTime.hour}:${startTime.minute.toString().padLeft(2, '0')}'),
                      if (endTime != null) Text('End: ${endTime.day}/${endTime.month}/${endTime.year} ${endTime.hour}:${endTime.minute.toString().padLeft(2, '0')}'),
                      if (status == 'accepted' && offer['totalAmount'] != null) ...[
                        const SizedBox(height: 12),
                        const Divider(),
                        const SizedBox(height: 12),
                        Text('Payment Details', style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 16)),
                        const SizedBox(height: 8),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Duration:', style: GoogleFonts.inter(color: const Color(0xFF64748B))),
                            Text('${offer['hours']} hours', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('Total Amount:', style: GoogleFonts.inter(color: const Color(0xFF64748B))),
                            Text('Rs ${offer['totalAmount'].toStringAsFixed(2)}', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('App Commission (5%):', style: GoogleFonts.inter(color: const Color(0xFF64748B))),
                            Text(
                              '- Rs ${offer['appCommission'].toStringAsFixed(2)}',
                              style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: const Color(0xFFEF4444)),
                            ),
                          ],
                        ),
                        const SizedBox(height: 4),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text('You Received:', style: GoogleFonts.inter(fontWeight: FontWeight.w700)),
                            Text(
                              'Rs ${offer['landerAmount'].toStringAsFixed(2)}',
                              style: GoogleFonts.inter(fontWeight: FontWeight.w700, fontSize: 18, color: const Color(0xFF10B981)),
                            ),
                          ],
                        ),
                      ],
                      const SizedBox(height: 12),
                      if (status == 'pending')
                        Row(
                          children: [
                            Expanded(
                              child: ElevatedButton.icon(
                                icon: const Icon(Icons.check_circle),
                                label: const Text('Accept'),
                                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF10B981), foregroundColor: Colors.white),
                                onPressed: () => _acceptOffer(context, offerId, riderUid, offeredPrice, startTime, endTime),
                              ),
                            ),
                            const SizedBox(width: 8),
                            Expanded(
                              child: ElevatedButton.icon(
                                icon: const Icon(Icons.cancel),
                                label: const Text('Reject'),
                                style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFEF4444), foregroundColor: Colors.white),
                                onPressed: () => _rejectOffer(context, offerId),
                              ),
                            ),
                          ],
                        )
                      else
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(color: (status == 'accepted' ? const Color(0xFF10B981) : const Color(0xFFEF4444)).withOpacity(0.1), borderRadius: BorderRadius.circular(8)),
                          child: Row(
                            children: [
                              Icon(status == 'accepted' ? Icons.check_circle : Icons.cancel, color: status == 'accepted' ? const Color(0xFF10B981) : const Color(0xFFEF4444)),
                              const SizedBox(width: 8),
                              Text(
                                status == 'accepted' ? 'Accepted' : 'Rejected',
                                style: GoogleFonts.inter(fontWeight: FontWeight.w600, color: status == 'accepted' ? const Color(0xFF10B981) : const Color(0xFFEF4444)),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _acceptOffer(BuildContext context, String offerId, String? riderUid, dynamic offeredPrice, DateTime? startTime, DateTime? endTime) async {
    if (riderUid == null || startTime == null || endTime == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Invalid offer data')));
      return;
    }

    try {
      final riderDoc = await FirebaseFirestore.instance.collection('users').doc(riderUid).get();
      final riderBalance = (riderDoc.data()?['balance'] ?? 0).toDouble();

      final hours = endTime.difference(startTime).inHours;
      final totalAmount = (offeredPrice * hours).toDouble();
      final appCommission = totalAmount * 0.05;
      final landerAmount = totalAmount - appCommission;

      if (riderBalance < totalAmount) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Rider has insufficient balance. Required: Rs ${totalAmount.toStringAsFixed(2)}')));
        }
        return;
      }

      await FirebaseFirestore.instance.runTransaction((transaction) async {
        transaction.update(FirebaseFirestore.instance.collection('offers').doc(offerId), {'status': 'accepted', 'acceptedAt': FieldValue.serverTimestamp(), 'totalAmount': totalAmount, 'appCommission': appCommission, 'landerAmount': landerAmount, 'hours': hours});

        transaction.update(FirebaseFirestore.instance.collection('users').doc(riderUid), {'balance': FieldValue.increment(-totalAmount)});

        transaction.update(FirebaseFirestore.instance.collection('users').doc(landerUid), {'balance': FieldValue.increment(landerAmount)});
      });

      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Offer accepted! Rs ${landerAmount.toStringAsFixed(2)} added to your wallet (Rs ${appCommission.toStringAsFixed(2)} app commission)')));
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  Future<void> _rejectOffer(BuildContext context, String offerId) async {
    try {
      await FirebaseFirestore.instance.collection('offers').doc(offerId).update({'status': 'rejected', 'rejectedAt': FieldValue.serverTimestamp()});
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Offer rejected')));
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  Future<void> _deleteOffer(BuildContext context, String offerId) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Offer'),
        content: const Text('Are you sure you want to delete this offer?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: const Color(0xFFEF4444)),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        await FirebaseFirestore.instance.collection('offers').doc(offerId).update({'deletedByLander': true});
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Offer deleted')));
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
        }
      }
    }
  }
}

class RiderOffersScreen extends StatelessWidget {
  final String riderUid;
  const RiderOffersScreen({super.key, required this.riderUid});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('My Offers'), centerTitle: true),
      body: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance.collection('offers').where('riderUid', isEqualTo: riderUid).where('deletedByRider', isEqualTo: false).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.hasError) {
            final msg = snapshot.error.toString();
            return Center(child: Text('Error: $msg'));
          }
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
            return const Center(child: Text('No offers sent yet'));
          }
          final offers = snapshot.data!.docs;
          return ListView.separated(
            padding: const EdgeInsets.only(top: 16),
            itemCount: offers.length,
            separatorBuilder: (_, __) => const SizedBox(height: 12),
            itemBuilder: (context, i) {
              final offer = offers[i].data();
              final offerId = offers[i].id;
              final bikeId = offer['bikeId'] as String?;
              final landerUid = offer['landerUid'] as String?;
              final offeredPrice = offer['offeredPrice'];
              final startTime = (offer['startTime'] as Timestamp?)?.toDate();
              final endTime = (offer['endTime'] as Timestamp?)?.toDate();
              final status = offer['status'] ?? 'pending';
              final totalAmount = offer['totalAmount'];

              return Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          Expanded(child: Text('Offer #${i + 1}', style: Theme.of(context).textTheme.titleMedium)),
                          Chip(
                            label: Text(status),
                            backgroundColor: status == 'pending'
                                ? Colors.orange
                                : status == 'accepted'
                                ? const Color(0xFF10B981)
                                : const Color(0xFFEF4444),
                          ),
                          IconButton(
                            icon: const Icon(Icons.delete_outline, color: Color(0xFFEF4444)),
                            onPressed: () => _deleteOffer(context, offerId, status),
                            tooltip: 'Delete Offer',
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      if (bikeId != null)
                        FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                          future: FirebaseFirestore.instance.collection('bikes').doc(bikeId).get(),
                          builder: (context, bikeSnap) {
                            if (bikeSnap.hasData && bikeSnap.data?.data() != null) {
                              final bike = bikeSnap.data!.data()!;
                              return Text('Bike: ${bike['plateNumber']} • ${bike['cc']}cc', style: const TextStyle(fontWeight: FontWeight.bold));
                            }
                            return const Text('Bike: Loading...');
                          },
                        ),
                      const SizedBox(height: 8),
                      if (landerUid != null)
                        FutureBuilder<DocumentSnapshot<Map<String, dynamic>>>(
                          future: FirebaseFirestore.instance.collection('users').doc(landerUid).get(),
                          builder: (context, userSnap) {
                            if (userSnap.hasData && userSnap.data?.data() != null) {
                              final lander = userSnap.data!.data()!;
                              return Text('Lander: ${lander['username'] ?? lander['email'] ?? 'Unknown'}');
                            }
                            return const Text('Lander: Loading...');
                          },
                        ),
                      const SizedBox(height: 8),
                      Text('Offered Price: Rs $offeredPrice/hr'),
                      if (startTime != null) Text('Start: ${startTime.toString().substring(0, 16)}'),
                      if (endTime != null) Text('End: ${endTime.toString().substring(0, 16)}'),
                      if (totalAmount != null) ...[
                        const SizedBox(height: 8),
                        Container(
                          padding: const EdgeInsets.all(12),
                          decoration: BoxDecoration(color: Theme.of(context).colorScheme.primaryContainer, borderRadius: BorderRadius.circular(8)),
                          child: Row(
                            children: [
                              const Icon(Icons.payment),
                              const SizedBox(width: 8),
                              Text('Total Paid: Rs ${totalAmount.toStringAsFixed(2)}', style: GoogleFonts.inter(fontWeight: FontWeight.w600)),
                            ],
                          ),
                        ),
                      ],
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Future<void> _deleteOffer(BuildContext context, String offerId, String status) async {
    final confirm = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Delete Offer'),
        content: const Text('Are you sure you want to delete this offer?'),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancel')),
          TextButton(
            onPressed: () => Navigator.of(ctx).pop(true),
            style: TextButton.styleFrom(foregroundColor: const Color(0xFFEF4444)),
            child: const Text('Delete'),
          ),
        ],
      ),
    );

    if (confirm == true) {
      try {
        // If pending, delete from both views; otherwise only from rider's view
        if (status == 'pending') {
          await FirebaseFirestore.instance.collection('offers').doc(offerId).update({'deletedByRider': true, 'deletedByLander': true});
        } else {
          await FirebaseFirestore.instance.collection('offers').doc(offerId).update({'deletedByRider': true});
        }
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Offer deleted')));
        }
      } catch (e) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
        }
      }
    }
  }
}

class AddBikeForm extends StatefulWidget {
  final String ownerUid;
  const AddBikeForm({super.key, required this.ownerUid});

  @override
  State<AddBikeForm> createState() => _AddBikeFormState();
}

class _AddBikeFormState extends State<AddBikeForm> {
  final _formKey = GlobalKey<FormState>();
  final _plateController = TextEditingController();
  final _ccController = TextEditingController();
  final _locationController = TextEditingController();
  final _rateController = TextEditingController();
  bool _saving = false;
  String? _error;

  Future<void> _save() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _saving = true;
      _error = null;
    });
    try {
      await FirebaseFirestore.instance.collection('bikes').add({
        'ownerUid': widget.ownerUid,
        'plateNumber': _plateController.text.trim(),
        'cc': int.parse(_ccController.text.trim()),
        'location': _locationController.text.trim(),
        'ratePerHour': double.parse(_rateController.text.trim()),
        'createdAt': FieldValue.serverTimestamp(),
        'status': 'available',
      });
      if (mounted) Navigator.of(context).pop();
    } on FirebaseException catch (e) {
      final isPerm = e.code == 'permission-denied';
      setState(() {
        _error = isPerm ? 'Firestore: insufficient permissions to create bike. Check rules.' : e.message ?? e.toString();
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      if (mounted) {
        setState(() {
          _saving = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Add Bike')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              TextFormField(
                controller: _plateController,
                decoration: const InputDecoration(labelText: 'Plate Number'),
                validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _ccController,
                decoration: const InputDecoration(labelText: 'Bike CC'),
                keyboardType: TextInputType.number,
                validator: (v) {
                  final n = int.tryParse(v ?? '');
                  return (n == null || n <= 0) ? 'Enter valid CC' : null;
                },
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _locationController,
                decoration: const InputDecoration(labelText: 'Location'),
                validator: (v) => (v == null || v.isEmpty) ? 'Required' : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: _rateController,
                decoration: const InputDecoration(labelText: 'Charges per hour'),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (v) {
                  final n = double.tryParse(v ?? '');
                  return (n == null || n <= 0) ? 'Enter valid rate' : null;
                },
              ),
              const SizedBox(height: 20),
              if (_error != null) Text(_error!, style: const TextStyle(color: Colors.red)),
              ElevatedButton(
                onPressed: _saving ? null : _save,
                child: _saving ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator()) : const Text('Save Bike'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class RiderDashboard extends StatelessWidget {
  const RiderDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(begin: Alignment.topCenter, end: Alignment.bottomCenter, colors: [Theme.of(context).colorScheme.primaryContainer.withOpacity(0.1), Theme.of(context).scaffoldBackgroundColor], stops: const [0.0, 0.3]),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Find Your Ride', style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontSize: 28)),
                const SizedBox(height: 4),
                Text('Choose from available bikes', style: Theme.of(context).textTheme.bodyMedium?.copyWith(color: const Color(0xFF64748B))),
              ],
            ),
            const SizedBox(height: 20),
            Expanded(
              child: StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: FirebaseFirestore.instance.collection('bikes').orderBy('createdAt', descending: true).snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.hasError) {
                    final msg = snapshot.error.toString();
                    final isPerm = msg.contains('permission-denied');
                    return Center(child: Text(isPerm ? 'Firestore: insufficient permissions to read bikes list.' : 'Error loading bikes: $msg'));
                  }
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(Icons.pedal_bike_outlined, size: 80, color: Theme.of(context).colorScheme.primary.withOpacity(0.3)),
                          const SizedBox(height: 16),
                          Text(
                            'No bikes available',
                            style: GoogleFonts.inter(fontSize: 18, fontWeight: FontWeight.w600, color: const Color(0xFF64748B)),
                          ),
                        ],
                      ),
                    );
                  }
                  final docs = snapshot.data!.docs;
                  return ListView.separated(
                    padding: const EdgeInsets.only(top: 4),
                    itemCount: docs.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, i) {
                      final d = docs[i].data();
                      final isAvailable = d['status'] == 'available';
                      return Card(
                        child: InkWell(
                          onTap: () {
                            final ownerUid = d['ownerUid'] as String?;
                            if (ownerUid != null && ownerUid.isNotEmpty) {
                              Navigator.of(context).push(MaterialPageRoute(builder: (_) => ProfileScreen(uid: ownerUid)));
                            } else {
                              ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Owner not found for this bike')));
                            }
                          },
                          child: Padding(
                            padding: const EdgeInsets.all(16),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    gradient: LinearGradient(colors: [Theme.of(context).colorScheme.primary.withOpacity(0.2), Theme.of(context).colorScheme.secondary.withOpacity(0.2)]),
                                    borderRadius: BorderRadius.circular(12),
                                  ),
                                  child: Icon(Icons.pedal_bike, color: Theme.of(context).colorScheme.primary, size: 28),
                                ),
                                const SizedBox(width: 14),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Expanded(
                                            child: Text(d['plateNumber'] ?? 'N/A', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700, fontSize: 17)),
                                          ),
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                            decoration: BoxDecoration(
                                              color: const Color(0xFF10B981).withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(8),
                                              border: Border.all(color: const Color(0xFF10B981).withOpacity(0.3), width: 1),
                                            ),
                                            child: Text(
                                              'Rs ${d['ratePerHour']}/hr',
                                              style: GoogleFonts.inter(fontWeight: FontWeight.w700, color: const Color(0xFF10B981), fontSize: 13),
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                            decoration: BoxDecoration(color: Theme.of(context).colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(6)),
                                            child: Text(
                                              '${d['cc']}cc',
                                              style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF64748B)),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                            decoration: BoxDecoration(color: (isAvailable ? const Color(0xFF10B981) : const Color(0xFFEF4444)).withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                Icon(isAvailable ? Icons.check_circle_rounded : Icons.cancel_rounded, size: 12, color: isAvailable ? const Color(0xFF10B981) : const Color(0xFFEF4444)),
                                                const SizedBox(width: 4),
                                                Text(
                                                  isAvailable ? 'Available' : 'Unavailable',
                                                  style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: isAvailable ? const Color(0xFF10B981) : const Color(0xFFEF4444)),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      const SizedBox(height: 8),
                                      Row(
                                        children: [
                                          const Icon(Icons.location_on_outlined, size: 14, color: Color(0xFF64748B)),
                                          const SizedBox(width: 4),
                                          Expanded(
                                            child: Text(d['location'] ?? 'Unknown', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF64748B))),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class ProfileScreen extends StatefulWidget {
  final String uid;
  final VoidCallback? onProfileViewed;
  const ProfileScreen({super.key, required this.uid, this.onProfileViewed});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    if (widget.onProfileViewed != null) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        widget.onProfileViewed!();
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final current = FirebaseAuth.instance.currentUser;
    return Scaffold(
      appBar: AppBar(title: const Text('Profile'), centerTitle: true),
      body: StreamBuilder<DocumentSnapshot<Map<String, dynamic>>>(
        stream: FirebaseFirestore.instance.collection('users').doc(widget.uid).snapshots(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          final data = snapshot.data?.data() ?? {};
          final isLander = (data['role'] ?? '') == 'lander';

          return SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data['username']?.toString().isNotEmpty == true ? '@${data['username']}' : (data['email'] ?? current?.email ?? ''), style: Theme.of(context).textTheme.headlineSmall),
                const SizedBox(height: 16),
                if (widget.uid == FirebaseAuth.instance.currentUser?.uid)
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [Theme.of(context).colorScheme.primary, Theme.of(context).colorScheme.secondary]),
                      borderRadius: BorderRadius.circular(16),
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Wallet Balance', style: GoogleFonts.inter(color: Colors.white70, fontSize: 14)),
                            const SizedBox(height: 4),
                            Text(
                              'Rs ${(data['balance'] ?? 0).toStringAsFixed(2)}',
                              style: GoogleFonts.inter(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w800),
                            ),
                          ],
                        ),
                        IconButton(
                          icon: const Icon(Icons.add_circle_outline, color: Colors.white, size: 32),
                          onPressed: () => _showAddBalanceDialog(context, widget.uid),
                        ),
                      ],
                    ),
                  ),
                if (widget.uid == FirebaseAuth.instance.currentUser?.uid) const SizedBox(height: 16),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    if ((data['role'] ?? '').toString().isNotEmpty) Chip(label: Text('${data['role']}')),
                    if ((data['contactNumber'] ?? '').toString().isNotEmpty) Chip(avatar: const Icon(Icons.phone, size: 18), label: Text('${data['contactNumber']}')),
                    if ((data['email'] ?? '').toString().isNotEmpty) Chip(avatar: const Icon(Icons.mail, size: 18), label: Text('${data['email']}')),
                    if (data['verified'] == true)
                      Chip(
                        avatar: const Icon(Icons.verified, size: 18, color: Color(0xFF10B981)),
                        label: const Text('Verified'),
                        backgroundColor: const Color(0xFF10B981).withOpacity(0.1),
                        side: BorderSide(color: const Color(0xFF10B981).withOpacity(0.3)),
                      ),
                  ],
                ),
                const SizedBox(height: 16),
                if (widget.uid == FirebaseAuth.instance.currentUser?.uid && data['verified'] != true)
                  ElevatedButton.icon(
                    icon: const Icon(Icons.verified_user),
                    label: const Text('Verify Profile'),
                    style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF10B981), foregroundColor: Colors.white),
                    onPressed: () => _verifyProfile(context, widget.uid),
                  ),
                const SizedBox(height: 20),
                if (isLander && widget.uid == FirebaseAuth.instance.currentUser?.uid)
                  ElevatedButton(
                    onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => AddBikeForm(ownerUid: widget.uid))),
                    child: const Text('Add Bike'),
                  ),
                if (isLander && widget.uid != FirebaseAuth.instance.currentUser?.uid)
                  ElevatedButton.icon(
                    icon: const Icon(Icons.send),
                    onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => SendOfferForm(landerUid: widget.uid))),
                    label: const Text('Send Offer'),
                  ),
                if (isLander) ...[
                  const SizedBox(height: 24),
                  Text('Bikes', style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 12),
                  StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                    stream: FirebaseFirestore.instance.collection('bikes').where('ownerUid', isEqualTo: widget.uid).snapshots(),
                    builder: (context, bikeSnapshot) {
                      if (bikeSnapshot.connectionState == ConnectionState.waiting) {
                        return const Center(child: CircularProgressIndicator());
                      }
                      if (!bikeSnapshot.hasData || bikeSnapshot.data!.docs.isEmpty) {
                        return const Text('No bikes listed');
                      }
                      final bikes = bikeSnapshot.data!.docs;
                      return ListView.separated(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemCount: bikes.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, i) {
                          final d = bikes[i].data();
                          final isAvailable = d['status'] == 'available';
                          return Card(
                            child: Padding(
                              padding: const EdgeInsets.all(16),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    children: [
                                      Expanded(
                                        child: Text(d['plateNumber'] ?? 'N/A', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                                      ),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                        decoration: BoxDecoration(
                                          color: const Color(0xFF10B981).withOpacity(0.1),
                                          borderRadius: BorderRadius.circular(8),
                                          border: Border.all(color: const Color(0xFF10B981).withOpacity(0.3), width: 1),
                                        ),
                                        child: Text(
                                          'Rs ${d['ratePerHour']}/hr',
                                          style: GoogleFonts.inter(fontWeight: FontWeight.w700, color: const Color(0xFF10B981), fontSize: 13),
                                        ),
                                      ),
                                    ],
                                  ),
                                  const SizedBox(height: 8),
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(color: Theme.of(context).colorScheme.surfaceContainerHighest, borderRadius: BorderRadius.circular(6)),
                                        child: Text(
                                          '${d['cc']}cc',
                                          style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: const Color(0xFF64748B)),
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Container(
                                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                                        decoration: BoxDecoration(color: (isAvailable ? const Color(0xFF10B981) : const Color(0xFFEF4444)).withOpacity(0.1), borderRadius: BorderRadius.circular(6)),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            Icon(isAvailable ? Icons.check_circle_rounded : Icons.cancel_rounded, size: 12, color: isAvailable ? const Color(0xFF10B981) : const Color(0xFFEF4444)),
                                            const SizedBox(width: 4),
                                            Text(
                                              isAvailable ? 'Available' : 'Unavailable',
                                              style: GoogleFonts.inter(fontSize: 12, fontWeight: FontWeight.w600, color: isAvailable ? const Color(0xFF10B981) : const Color(0xFFEF4444)),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      const Icon(Icons.location_on_outlined, size: 14, color: Color(0xFF64748B)),
                                      const SizedBox(width: 4),
                                      Expanded(
                                        child: Text(d['location'] ?? 'Unknown', style: GoogleFonts.inter(fontSize: 13, color: const Color(0xFF64748B))),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          );
                        },
                      );
                    },
                  ),
                ],
              ],
            ),
          );
        },
      ),
    );
  }

  Future<void> _verifyProfile(BuildContext context, String uid) async {
    try {
      await FirebaseFirestore.instance.collection('users').doc(uid).update({'verified': true});
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Verification complete! Your profile is now verified.'), backgroundColor: Color(0xFF10B981)));
      }
    } catch (e) {
      if (context.mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
      }
    }
  }

  void _showAddBalanceDialog(BuildContext context, String uid) {
    final controller = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Add Balance'),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(labelText: 'Amount (Rs)', hintText: 'Enter amount'),
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancel')),
          TextButton(
            onPressed: () async {
              final amount = double.tryParse(controller.text);
              if (amount == null || amount <= 0) {
                ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Enter valid amount')));
                return;
              }
              try {
                await FirebaseFirestore.instance.collection('users').doc(uid).update({'balance': FieldValue.increment(amount)});
                if (context.mounted) {
                  Navigator.of(ctx).pop();
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Added Rs ${amount.toStringAsFixed(2)} to wallet')));
                }
              } catch (e) {
                if (context.mounted) {
                  ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('Error: $e')));
                }
              }
            },
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}

class SendOfferForm extends StatefulWidget {
  final String landerUid;
  const SendOfferForm({super.key, required this.landerUid});

  @override
  State<SendOfferForm> createState() => _SendOfferFormState();
}

class _SendOfferFormState extends State<SendOfferForm> {
  final _formKey = GlobalKey<FormState>();
  String? _selectedBikeId;
  final _priceController = TextEditingController();
  DateTime? _startTime;
  DateTime? _endTime;
  bool _submitting = false;
  String? _error;

  Future<void> _pickDateTime(BuildContext context, bool isStart) async {
    final date = await showDatePicker(context: context, initialDate: DateTime.now(), firstDate: DateTime.now(), lastDate: DateTime.now().add(const Duration(days: 365)));
    if (date == null || !mounted) return;
    final time = await showTimePicker(context: context, initialTime: TimeOfDay.now());
    if (time == null || !mounted) return;
    setState(() {
      final dateTime = DateTime(date.year, date.month, date.day, time.hour, time.minute);
      if (isStart) {
        _startTime = dateTime;
      } else {
        _endTime = dateTime;
      }
    });
  }

  Future<void> _submitOffer() async {
    if (!_formKey.currentState!.validate()) return;
    if (_selectedBikeId == null) {
      setState(() => _error = 'Please select a bike');
      return;
    }
    if (_startTime == null || _endTime == null) {
      setState(() => _error = 'Please select start and end times');
      return;
    }
    if (_endTime!.isBefore(_startTime!)) {
      setState(() => _error = 'End time must be after start time');
      return;
    }
    setState(() {
      _submitting = true;
      _error = null;
    });
    try {
      final riderUid = FirebaseAuth.instance.currentUser?.uid;
      if (riderUid == null) throw Exception('Not signed in');
      await FirebaseFirestore.instance.collection('offers').add({
        'bikeId': _selectedBikeId,
        'landerUid': widget.landerUid,
        'riderUid': riderUid,
        'offeredPrice': double.parse(_priceController.text.trim()),
        'startTime': Timestamp.fromDate(_startTime!),
        'endTime': Timestamp.fromDate(_endTime!),
        'status': 'pending',
        'createdAt': FieldValue.serverTimestamp(),
        'deletedByRider': false,
        'deletedByLander': false,
      });
      if (mounted) {
        Navigator.of(context).pop();
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Offer sent successfully')));
      }
    } on FirebaseException catch (e) {
      final msg = e.message ?? e.code;
      setState(() => _error = msg.contains('permission') ? 'Firestore permission denied. Please configure security rules for "offers" collection.' : msg);
    } catch (e) {
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _submitting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Send Offer')),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Form(
          key: _formKey,
          child: ListView(
            children: [
              Text('Select Bike', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 12),
              StreamBuilder<QuerySnapshot<Map<String, dynamic>>>(
                stream: FirebaseFirestore.instance.collection('bikes').where('ownerUid', isEqualTo: widget.landerUid).where('status', isEqualTo: 'available').snapshots(),
                builder: (context, snapshot) {
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  }
                  if (!snapshot.hasData || snapshot.data!.docs.isEmpty) {
                    return const Text('No available bikes from this lander');
                  }
                  final bikes = snapshot.data!.docs;
                  return Column(
                    children: bikes.map((doc) {
                      final d = doc.data();
                      final bikeId = doc.id;
                      return RadioListTile<String>(title: Text('${d['plateNumber']} • ${d['cc']}cc'), subtitle: Text('${d['location']} • Rs ${d['ratePerHour']}/hr'), value: bikeId, groupValue: _selectedBikeId, onChanged: (val) => setState(() => _selectedBikeId = val));
                    }).toList(),
                  );
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _priceController,
                decoration: const InputDecoration(labelText: 'Your Offer Price (Rs per hour)'),
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                validator: (v) {
                  final n = double.tryParse(v ?? '');
                  return (n == null || n <= 0) ? 'Enter valid price' : null;
                },
              ),
              const SizedBox(height: 20),
              ListTile(
                title: const Text('Start Time'),
                subtitle: Text(_startTime == null ? 'Not selected' : '${_startTime!.day}/${_startTime!.month}/${_startTime!.year} ${_startTime!.hour}:${_startTime!.minute.toString().padLeft(2, '0')}'),
                trailing: const Icon(Icons.calendar_today),
                onTap: () => _pickDateTime(context, true),
              ),
              ListTile(
                title: const Text('End Time'),
                subtitle: Text(_endTime == null ? 'Not selected' : '${_endTime!.day}/${_endTime!.month}/${_endTime!.year} ${_endTime!.hour}:${_endTime!.minute.toString().padLeft(2, '0')}'),
                trailing: const Icon(Icons.calendar_today),
                onTap: () => _pickDateTime(context, false),
              ),
              const SizedBox(height: 20),
              if (_error != null) Text(_error!, style: const TextStyle(color: Colors.red)),
              ElevatedButton(
                onPressed: _submitting ? null : _submitOffer,
                child: _submitting ? const SizedBox(height: 20, width: 20, child: CircularProgressIndicator()) : const Text('Submit Offer'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _loading = false;
  String? _error;

  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(email: _emailController.text.trim(), password: _passwordController.text);
    } on FirebaseAuthException catch (e) {
      setState(() {
        _error = e.message;
      });
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset('assets/logo.png', height: 100, width: 100, fit: BoxFit.contain),
                  ),
                  const SizedBox(height: 32),
                  Text(
                    'Welcome Back',
                    style: GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: -1),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Sign in to continue',
                    style: GoogleFonts.inter(fontSize: 16, color: const Color(0xFF64748B)),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      prefixIcon: const Icon(Icons.email_outlined),
                      hintText: 'Enter your email',
                      hintStyle: GoogleFonts.inter(color: const Color(0xFF94A3B8)),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) => (v == null || v.isEmpty) ? 'Enter email' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _passwordController,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      hintText: 'Enter your password',
                      hintStyle: GoogleFonts.inter(color: const Color(0xFF94A3B8)),
                    ),
                    obscureText: true,
                    validator: (v) => (v == null || v.length < 6) ? 'Min 6 chars' : null,
                  ),
                  const SizedBox(height: 24),
                  if (_error != null)
                    Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEF4444).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFEF4444).withOpacity(0.3)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.error_outline, color: Color(0xFFEF4444), size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(_error!, style: GoogleFonts.inter(color: const Color(0xFFEF4444), fontSize: 14)),
                          ),
                        ],
                      ),
                    ),
                  Container(
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [Theme.of(context).colorScheme.primary, Theme.of(context).colorScheme.secondary]),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: Theme.of(context).colorScheme.primary.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 6))],
                    ),
                    child: ElevatedButton(
                      onPressed: _loading ? null : _login,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: _loading
                          ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3))
                          : Text(
                              'Sign In',
                              style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
                            ),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('Don\'t have an account? ', style: GoogleFonts.inter(color: const Color(0xFF64748B), fontSize: 14)),
                      TextButton(
                        onPressed: () => Navigator.of(context).push(MaterialPageRoute(builder: (_) => const SignupScreen())),
                        style: TextButton.styleFrom(padding: const EdgeInsets.symmetric(horizontal: 8), minimumSize: Size.zero),
                        child: Text(
                          'Sign Up',
                          style: GoogleFonts.inter(color: Theme.of(context).colorScheme.primary, fontWeight: FontWeight.w700, fontSize: 14),
                        ),
                      ),
                    ],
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

class SignupScreen extends StatefulWidget {
  const SignupScreen({super.key});

  @override
  State<SignupScreen> createState() => _SignupScreenState();
}

class _SignupScreenState extends State<SignupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _usernameController = TextEditingController();
  final _contactController = TextEditingController();
  bool _loading = false;
  String? _error;
  String _role = 'rider';

  Future<void> _signup() async {
    if (!_formKey.currentState!.validate()) return;
    setState(() {
      _loading = true;
      _error = null;
    });
    try {
      final username = _usernameController.text.trim().toLowerCase();
      final unameDoc = await FirebaseFirestore.instance.collection('usernames').doc(username).get();
      if (unameDoc.exists) {
        throw FirebaseException(plugin: 'cloud_firestore', code: 'already-exists', message: 'Username already taken');
      }

      await FirebaseAuth.instance.createUserWithEmailAndPassword(email: _emailController.text.trim(), password: _passwordController.text);
      final uid = FirebaseAuth.instance.currentUser!.uid;

      await FirebaseFirestore.instance.runTransaction((tx) async {
        final unameRef = FirebaseFirestore.instance.collection('usernames').doc(username);
        final unameSnap = await tx.get(unameRef);
        if (unameSnap.exists) {
          throw FirebaseException(plugin: 'cloud_firestore', code: 'already-exists', message: 'Username already taken');
        }
        tx.set(unameRef, {'uid': uid, 'createdAt': FieldValue.serverTimestamp()});

        final userRef = FirebaseFirestore.instance.collection('users').doc(uid);
        tx.set(userRef, {'email': _emailController.text.trim(), 'role': _role, 'username': username, 'contactNumber': _contactController.text.trim(), 'createdAt': FieldValue.serverTimestamp()}, SetOptions(merge: true));
      });
      if (mounted) Navigator.of(context).pop();
    } on FirebaseAuthException catch (e) {
      setState(() {
        _error = e.message;
      });
    } on FirebaseException catch (e) {
      final isPerm = e.code == 'permission-denied';
      final isTaken = e.code == 'already-exists';
      setState(() {
        _error = isTaken
            ? 'Username is already taken. Please choose another.'
            : isPerm
            ? 'Firestore: insufficient permissions to create your profile. Update rules.'
            : e.message ?? e.toString();
      });
    } catch (e) {
      setState(() {
        _error = e.toString();
      });
    } finally {
      if (mounted) {
        setState(() {
          _loading = false;
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      appBar: AppBar(
        leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Create Account',
                    style: GoogleFonts.inter(fontSize: 32, fontWeight: FontWeight.w800, letterSpacing: -1),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Join Jhutput Ride today',
                    style: GoogleFonts.inter(fontSize: 16, color: const Color(0xFF64748B)),
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 32),
                  TextFormField(
                    controller: _usernameController,
                    decoration: InputDecoration(
                      labelText: 'Username',
                      prefixIcon: const Icon(Icons.person_outline),
                      hintText: 'Choose a username',
                      hintStyle: GoogleFonts.inter(color: const Color(0xFF94A3B8)),
                    ),
                    validator: (v) => (v == null || v.isEmpty) ? 'Enter username' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _emailController,
                    decoration: InputDecoration(
                      labelText: 'Email',
                      prefixIcon: const Icon(Icons.email_outlined),
                      hintText: 'Enter your email',
                      hintStyle: GoogleFonts.inter(color: const Color(0xFF94A3B8)),
                    ),
                    keyboardType: TextInputType.emailAddress,
                    validator: (v) => (v == null || v.isEmpty) ? 'Enter email' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _passwordController,
                    decoration: InputDecoration(
                      labelText: 'Password',
                      prefixIcon: const Icon(Icons.lock_outline),
                      hintText: 'Create a password',
                      hintStyle: GoogleFonts.inter(color: const Color(0xFF94A3B8)),
                    ),
                    obscureText: true,
                    validator: (v) => (v == null || v.length < 6) ? 'Min 6 chars' : null,
                  ),
                  const SizedBox(height: 16),
                  TextFormField(
                    controller: _contactController,
                    decoration: InputDecoration(
                      labelText: 'Contact Number',
                      prefixIcon: const Icon(Icons.phone_outlined),
                      hintText: 'Enter your phone number',
                      hintStyle: GoogleFonts.inter(color: const Color(0xFF94A3B8)),
                    ),
                    keyboardType: TextInputType.phone,
                    validator: (v) {
                      final val = v?.trim() ?? '';
                      return val.isEmpty ? 'Enter contact number' : null;
                    },
                  ),
                  const SizedBox(height: 16),
                  DropdownButtonFormField<String>(
                    initialValue: _role,
                    decoration: InputDecoration(
                      labelText: 'I am a',
                      prefixIcon: const Icon(Icons.badge_outlined),
                      hintStyle: GoogleFonts.inter(color: const Color(0xFF94A3B8)),
                    ),
                    items: const [
                      DropdownMenuItem(value: 'rider', child: Text('Rider')),
                      DropdownMenuItem(value: 'lander', child: Text('Lander')),
                    ],
                    onChanged: (v) => setState(() => _role = v ?? 'rider'),
                  ),
                  const SizedBox(height: 24),
                  if (_error != null)
                    Container(
                      padding: const EdgeInsets.all(12),
                      margin: const EdgeInsets.only(bottom: 16),
                      decoration: BoxDecoration(
                        color: const Color(0xFFEF4444).withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: const Color(0xFFEF4444).withOpacity(0.3)),
                      ),
                      child: Row(
                        children: [
                          const Icon(Icons.error_outline, color: Color(0xFFEF4444), size: 20),
                          const SizedBox(width: 8),
                          Expanded(
                            child: Text(_error!, style: GoogleFonts.inter(color: const Color(0xFFEF4444), fontSize: 14)),
                          ),
                        ],
                      ),
                    ),
                  Container(
                    height: 56,
                    decoration: BoxDecoration(
                      gradient: LinearGradient(colors: [Theme.of(context).colorScheme.primary, Theme.of(context).colorScheme.secondary]),
                      borderRadius: BorderRadius.circular(12),
                      boxShadow: [BoxShadow(color: Theme.of(context).colorScheme.primary.withOpacity(0.3), blurRadius: 12, offset: const Offset(0, 6))],
                    ),
                    child: ElevatedButton(
                      onPressed: _loading ? null : _signup,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: _loading
                          ? const SizedBox(height: 24, width: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 3))
                          : Text(
                              'Create Account',
                              style: GoogleFonts.inter(fontSize: 16, fontWeight: FontWeight.w700, color: Colors.white),
                            ),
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
