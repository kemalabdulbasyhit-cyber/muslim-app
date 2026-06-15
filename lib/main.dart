import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'core/di/injection_container.dart';
import 'core/theme/app_theme.dart';
import 'features/sholat/presentation/cubit/sholat_cubit.dart';
import 'features/quran/presentation/cubit/quran_cubit.dart';
import 'features/doa/presentation/cubit/doa_cubit.dart';
import 'features/sholat/presentation/pages/sholat_page.dart';
import 'features/quran/presentation/pages/quran_page.dart';
import 'features/doa/presentation/pages/doa_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Initialize Indonesian locale for DateFormat
  await initializeDateFormatting('id_ID', null);

  // Set system UI overlays
  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
    systemNavigationBarColor: AppTheme.darkSurface,
  ));

  // Initialize dependencies
  await initDependencies();

  runApp(const MuslimApp());
}

class MuslimApp extends StatelessWidget {
  const MuslimApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<SholatCubit>(create: (_) => sl<SholatCubit>()),
        BlocProvider<QuranCubit>(create: (_) => sl<QuranCubit>()),
        BlocProvider<DoaCubit>(create: (_) => sl<DoaCubit>()),
      ],
      child: MaterialApp(
        title: 'Muslim App',
        debugShowCheckedModeBanner: false,
        theme: AppTheme.darkTheme,
        home: const MainNavigationPage(),
      ),
    );
  }
}

// ── Main Navigation ────────────────────────────────────────────
class MainNavigationPage extends StatefulWidget {
  const MainNavigationPage({super.key});

  @override
  State<MainNavigationPage> createState() => _MainNavigationPageState();
}

class _MainNavigationPageState extends State<MainNavigationPage> {
  int _currentIndex = 0;

  final List<_NavItem> _navItems = const [
    _NavItem(
      label: 'Sholat',
      icon: Icons.mosque_outlined,
      activeIcon: Icons.mosque_rounded,
    ),
    _NavItem(
      label: 'Al-Quran',
      icon: Icons.menu_book_outlined,
      activeIcon: Icons.menu_book_rounded,
    ),
    _NavItem(
      label: 'Doa',
      icon: Icons.auto_stories_outlined,
      activeIcon: Icons.auto_stories_rounded,
    ),
  ];

  final List<String> _titles = ['Jadwal Sholat', 'Al-Quran', 'Doa Harian'];

  final List<Widget> _pages = const [
    SholatPage(),
    QuranPage(),
    DoaPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('☪ ', style: TextStyle(fontSize: 18)),
            Text(_titles[_currentIndex]),
          ],
        ),
        actions: [
          if (_currentIndex == 0)
            IconButton(
              icon: const Icon(Icons.calendar_today_rounded),
              tooltip: 'Jadwal Bulan Lain',
              onPressed: () => _showMonthPicker(context),
            ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _pages,
      ),
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      decoration: const BoxDecoration(
        border: Border(
          top: BorderSide(color: AppTheme.darkDivider, width: 1),
        ),
      ),
      child: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (i) => setState(() => _currentIndex = i),
        items: _navItems
            .map(
              (item) => BottomNavigationBarItem(
                icon: Icon(item.icon),
                activeIcon: Icon(item.activeIcon),
                label: item.label,
              ),
            )
            .toList(),
      ),
    );
  }

  Future<void> _showMonthPicker(BuildContext context) async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: now,
      firstDate: DateTime(2024),
      lastDate: DateTime(2027),
      helpText: 'Pilih Bulan',
      builder: (context, child) => Theme(
        data: AppTheme.darkTheme.copyWith(
          colorScheme: AppTheme.darkTheme.colorScheme.copyWith(
            primary: AppTheme.primaryGreenLight,
          ),
        ),
        child: child!,
      ),
    );
    if (picked != null && context.mounted) {
      context.read<SholatCubit>().loadJadwal(
            year: picked.year,
            month: picked.month,
          );
    }
  }
}

class _NavItem {
  final String label;
  final IconData icon;
  final IconData activeIcon;
  const _NavItem(
      {required this.label, required this.icon, required this.activeIcon});
}
