// agra metro.dart
import 'dart:async';

import 'package:flutter/material.dart';

const TextStyle kStationSelectedTextStyle = TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.w500,
  letterSpacing: 0.4,
  color: Color(0xFF111111),
);

const TextStyle kStationSearchItemTextStyle = TextStyle(
  fontSize: 18,
  fontWeight: FontWeight.w500,
  letterSpacing: 0.4,
  color: Color(0xFF111111),
);

void main() {
  runApp(const AgraMetroApp());
}

class AgraMetroApp extends StatefulWidget {
  const AgraMetroApp({super.key});

  @override
  State<AgraMetroApp> createState() => _AgraMetroAppState();
}

class _AgraMetroAppState extends State<AgraMetroApp> {
  bool isDarkMode = false;

  void _toggleTheme() {
    setState(() => isDarkMode = !isDarkMode);
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Agra Metro',
      themeMode: isDarkMode ? ThemeMode.dark : ThemeMode.light,
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0057A6),
          brightness: Brightness.light,
        ),
        scaffoldBackgroundColor: const Color(0xFFF2F6FC),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Color(0xFFF2F6FC),
          scrolledUnderElevation: 0,
        ),
        navigationBarTheme: NavigationBarThemeData(
          indicatorColor: const Color(0xFF0057A6).withValues(alpha: 0.14),
          elevation: 12,
          labelTextStyle: WidgetStateProperty.all(
            const TextStyle(fontWeight: FontWeight.w600),
          ),
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          margin: EdgeInsets.zero,
          elevation: 2,
          shadowColor: const Color(0x220057A6),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
          ),
        ),
      ),
      darkTheme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF3B82F6),
          brightness: Brightness.dark,
        ),
        scaffoldBackgroundColor: const Color(0xFF0F172A),
        appBarTheme: const AppBarTheme(
          centerTitle: true,
          backgroundColor: Color(0xFF0F172A),
          scrolledUnderElevation: 0,
        ),
      ),
      home: AppLaunchScreen(onToggleTheme: _toggleTheme),
    );
  }
}

class AppLaunchScreen extends StatefulWidget {
  final VoidCallback onToggleTheme;

  const AppLaunchScreen({super.key, required this.onToggleTheme});

  @override
  State<AppLaunchScreen> createState() => _AppLaunchScreenState();
}

class _AppLaunchScreenState extends State<AppLaunchScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(seconds: 1), () {
      if (!mounted) return;
      Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => MetroShellPage(onToggleTheme: widget.onToggleTheme),
        ),
      );
    });
  }

  @override
  Widget build(BuildContext context) {
    final splashSize = (MediaQuery.sizeOf(context).shortestSide * 0.56).clamp(
      180.0,
      240.0,
    );
    final bandHeight = splashSize * 0.33;
    final logoTop = splashSize * 0.10;
    final bandTop = splashSize * 0.37;

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF070B16), Color(0xFF121F3F), Color(0xFF0A1430)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Center(
          child: Container(
            width: splashSize,
            height: splashSize,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFFF1B2D), width: 14),
              color: const Color(0xFFF3F3F3),
            ),
            child: ClipOval(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Positioned(top: logoTop, child: const _SplashMiniMetroLogo()),
                  Positioned(
                    left: 0,
                    right: 0,
                    top: bandTop,
                    child: ClipPath(
                      clipper: _SplashBandClipper(),
                      child: Container(
                        height: bandHeight,
                        color: const Color(0xFFFBC02D),
                        alignment: Alignment.center,
                        child: Text(
                          'AGRA METRO SARTHI',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: const Color(0xFF1A1A1A),
                            fontSize: (splashSize * 0.053).clamp(11.0, 15.0),
                            height: 1.15,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 0.4,
                          ),
                        ),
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

class _SplashBandClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.moveTo(0, size.height * 0.24);
    path.quadraticBezierTo(
      size.width * 0.5,
      size.height * 0.02,
      size.width,
      size.height * 0.24,
    );
    path.lineTo(size.width, size.height * 0.76);
    path.quadraticBezierTo(
      size.width * 0.5,
      size.height * 0.98,
      0,
      size.height * 0.76,
    );
    path.close();
    return path;
  }

  @override
  bool shouldReclip(covariant CustomClipper<Path> oldClipper) => false;
}

class _SplashMiniMetroLogo extends StatelessWidget {
  const _SplashMiniMetroLogo();

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 54,
      height: 54,
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: const Color(0xFFC02732), width: 3.2),
            ),
          ),
          Positioned(
            left: 8,
            right: 8,
            top: 17,
            child: Container(height: 3.2, color: const Color(0xFFC02732)),
          ),
          Positioned(
            left: 8,
            right: 8,
            bottom: 17,
            child: Container(height: 3.2, color: const Color(0xFFC02732)),
          ),
          Center(
            child: Transform.rotate(
              angle: -0.7,
              child: Container(
                width: 28,
                height: 3.2,
                color: const Color(0xFFC02732),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MetroShellPage extends StatefulWidget {
  final VoidCallback onToggleTheme;

  const MetroShellPage({super.key, required this.onToggleTheme});

  @override
  State<MetroShellPage> createState() => _MetroShellPageState();
}

class _MetroShellPageState extends State<MetroShellPage> {
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    final pages = <Widget>[
      const MetroHomePage(),
      const FarePage(),
      const MetroMapPage(),
      const AboutUsPage(),
    ];
    final safeIndex = selectedIndex >= pages.length
        ? pages.length - 1
        : selectedIndex;

    if (safeIndex != selectedIndex) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() => selectedIndex = safeIndex);
      });
    }

    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFFF6FAFF), Color(0xFFEFF4FB)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: Column(
          children: [
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 300),
                switchInCurve: Curves.easeOut,
                switchOutCurve: Curves.easeIn,
                child: KeyedSubtree(
                  key: ValueKey<int>(safeIndex),
                  child: pages[safeIndex],
                ),
              ),
            ),
          ],
        ),
      ),
      bottomNavigationBar: NavigationBar(
        height: 72,
        selectedIndex: safeIndex,
        onDestinationSelected: (index) {
          final boundedIndex = index >= pages.length ? pages.length - 1 : index;
          setState(() => selectedIndex = boundedIndex);
        },
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_rounded), label: 'Home'),
          NavigationDestination(
            icon: Icon(Icons.payments_rounded),
            label: 'Fare',
          ),
          NavigationDestination(icon: Icon(Icons.map_rounded), label: 'Map'),
          NavigationDestination(icon: Icon(Icons.info_rounded), label: 'About'),
        ],
      ),
    );
  }
}

class _SectionHeading extends StatelessWidget {
  final String title;
  final String subtitle;

  const _SectionHeading({required this.title, required this.subtitle});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 6,
          height: 28,
          decoration: BoxDecoration(
            color: const Color(0xFF0057A6),
            borderRadius: BorderRadius.circular(999),
          ),
        ),
        const SizedBox(width: 8),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 16,
                color: Color(0xFF143B6B),
              ),
            ),
            Text(
              subtitle,
              style: const TextStyle(color: Colors.black54, fontSize: 12),
            ),
          ],
        ),
      ],
    );
  }
}

class MetroHomePage extends StatefulWidget {
  const MetroHomePage({super.key});

  @override
  State<MetroHomePage> createState() => _MetroHomePageState();
}

class _MetroHomePageState extends State<MetroHomePage> {
  String fromStation = agraStations.first.name;
  String toStation = agraStations.last.name;

  void _swapStations() {
    setState(() {
      final temp = fromStation;
      fromStation = toStation;
      toStation = temp;
    });
  }

  Future<void> _pickStation({required bool isFrom}) async {
    final selected = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: const Color(0xFFF4F4F4),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (_) => _StationSearchSheet(
        initialSelected: isFrom ? fromStation : toStation,
      ),
    );

    if (selected == null) return;
    setState(() {
      if (isFrom) {
        fromStation = selected;
      } else {
        toStation = selected;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final totalStations = agraStations.length.toString();
    return CustomScrollView(
      slivers: [
        SliverAppBar(
          pinned: true,
          expandedHeight: 228,
          toolbarHeight: 64,
          title: const SizedBox.shrink(),
          flexibleSpace: FlexibleSpaceBar(
            background: Container(
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    Color(0xFF0A2A5E),
                    Color(0xFF0E4C92),
                    Color(0xFF1B76D1),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
              ),
              child: SafeArea(
                bottom: false,
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 12, 10, 10),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const SizedBox(
                        width: double.infinity,
                        child: FittedBox(
                          fit: BoxFit.scaleDown,
                          child: Text(
                            'AGRA METRO',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 48,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 2,
                              height: 1.0,
                            ),
                          ),
                        ),
                      ),
                      const Text(
                        'MAKE JOURNEY EASY',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Color(0xFFEAF4FF),
                          fontSize: 20,
                          fontStyle: FontStyle.italic,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.6,
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(
                            child: _HomeTopPill(
                              label: '$totalStations Stations',
                              bg: const Color(0xFFEFF6FF),
                              fg: const Color(0xFF0F4C81),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: _HomeTopPill(
                              label: 'Smart Card',
                              bg: Color(0xFFE8FFF4),
                              fg: Color(0xFF0B6E4F),
                            ),
                          ),
                          const SizedBox(width: 8),
                          const Expanded(
                            child: _HomeTopPill(
                              label: 'QR Ticket',
                              bg: Color(0xFFFFF2E8),
                              fg: Color(0xFFB45309),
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
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 6, 16, 10),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Center(
                      child: Text(
                        'Plan Your Journey',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF143B6B),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    _StationSelectorField(
                      label: 'Origin',
                      value: fromStation,
                      icon: Icons.trip_origin,
                      onTap: () => _pickStation(isFrom: true),
                    ),
                    const SizedBox(height: 8),
                    _StationSelectorField(
                      label: 'Destination',
                      value: toStation,
                      icon: Icons.place,
                      onTap: () => _pickStation(isFrom: false),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFF0057A6),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (_) => FarePage(
                                    initialFrom: fromStation,
                                    initialTo: toStation,
                                  ),
                                ),
                              );
                            },
                            icon: const Icon(Icons.currency_rupee_rounded),
                            label: const Text('Fare'),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Expanded(
                          child: FilledButton.icon(
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFFD7263D),
                            ),
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute<void>(
                                  builder: (_) => const MetroMapPage(),
                                ),
                              );
                            },
                            icon: const Icon(Icons.map_rounded),
                            label: const Text('Route Map'),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton.icon(
                        onPressed: _swapStations,
                        icon: const Icon(Icons.swap_vert_rounded, size: 18),
                        label: const Text('Swap'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _HomeTopPill extends StatelessWidget {
  final String label;
  final Color bg;
  final Color fg;

  const _HomeTopPill({required this.label, required this.bg, required this.fg});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(999),
      ),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        child: Text(
          label,
          textAlign: TextAlign.center,
          style: TextStyle(
            color: fg,
            fontWeight: FontWeight.w700,
            fontSize: 12,
          ),
        ),
      ),
    );
  }
}

class _StationSelectorField extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  const _StationSelectorField({
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(12),
      onTap: onTap,
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          filled: true,
          fillColor: const Color(0xFFF5F9FF),
          prefixIcon: Icon(icon, color: const Color(0xFF0057A6), size: 18),
          suffixIcon: const Icon(Icons.keyboard_arrow_down_rounded),
          border: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFD7E4F4)),
          ),
          enabledBorder: OutlineInputBorder(
            borderRadius: BorderRadius.circular(12),
            borderSide: const BorderSide(color: Color(0xFFD7E4F4)),
          ),
        ),
        child: Text(
          value.toUpperCase(),
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: kStationSelectedTextStyle,
        ),
      ),
    );
  }
}

class _StationSearchSheet extends StatefulWidget {
  final String initialSelected;

  const _StationSearchSheet({required this.initialSelected});

  @override
  State<_StationSearchSheet> createState() => _StationSearchSheetState();
}

class _StationSearchSheetState extends State<_StationSearchSheet> {
  String query = '';

  List<MetroStation> get filteredStations {
    final q = query.trim().toLowerCase();
    if (q.isEmpty) return agraStationsByName;
    return agraStationsByName
        .where((s) => s.name.toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: const BorderRadius.vertical(
                top: Radius.circular(24),
              ),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.08),
                  blurRadius: 8,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.arrow_back_ios_new_rounded),
                ),
                const Expanded(
                  child: Text(
                    'Search Station',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                  ),
                ),
                const Icon(Icons.search_rounded, size: 30),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Type station name',
                prefixIcon: const Icon(Icons.search_rounded),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                ),
                filled: true,
                fillColor: Colors.white,
              ),
              onChanged: (value) => setState(() => query = value),
            ),
          ),
          Expanded(
            child: Container(
              margin: const EdgeInsets.fromLTRB(16, 6, 16, 10),
              padding: const EdgeInsets.only(bottom: 28),
              decoration: BoxDecoration(
                color: const Color(0xFFEDEDED),
                borderRadius: BorderRadius.circular(18),
              ),
              child: ListView.separated(
                padding: const EdgeInsets.fromLTRB(14, 12, 14, 26),
                itemCount: filteredStations.length,
                separatorBuilder: (_, index) => const SizedBox(height: 10),
                itemBuilder: (context, index) {
                  final station = filteredStations[index];
                  return ListTile(
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    title: Text(
                      station.name.toUpperCase(),
                      style: kStationSearchItemTextStyle,
                    ),
                    trailing: Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: _stationLineTags(station),
                    ),
                    onTap: () => Navigator.pop(context, station.name),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }

  List<Widget> _stationLineTags(MetroStation station) {
    final lower = station.line.toLowerCase();
    final tags = <String>[];

    if (lower.contains('interchange')) {
      tags.addAll(['Blue Line', 'Orange Line']);
    } else if (lower.contains('blue')) {
      tags.add('Blue Line');
    } else if (lower.contains('yellow') || lower.contains('orange')) {
      tags.add('Orange Line');
    } else {
      tags.add(station.line);
    }

    return tags
        .map(
          (line) => Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
            decoration: BoxDecoration(
              color: _lineTagColor(line).withValues(alpha: 0.28),
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: _lineTagColor(line)),
            ),
            child: Text(
              line,
              style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600),
            ),
          ),
        )
        .toList();
  }
}

Color _lineTagColor(String line) {
  final l = line.toLowerCase();
  if (l.contains('yellow') || l.contains('orange'))
    return const Color(0xFFF2994A);
  if (l.contains('blue')) return const Color(0xFF4A90E2);
  if (l.contains('orange')) return const Color(0xFFF2994A);
  if (l.contains('pink')) return const Color(0xFFE8A3D6);
  if (l.contains('green')) return const Color(0xFF7AC08A);
  if (l.contains('red')) return const Color(0xFFD5606F);
  if (l.contains('violet')) return const Color(0xFF8C63D9);
  return const Color(0xFF9CA3AF);
}

class StationsPage extends StatefulWidget {
  const StationsPage({super.key});

  @override
  State<StationsPage> createState() => _StationsPageState();
}

class _StationsPageState extends State<StationsPage> {
  String query = '';
  String selectedFilter = 'All';

  void _showStationDetails(String stationName) {
    final station = agraStations.cast<MetroStation?>().firstWhere(
      (s) => s?.name == stationName,
      orElse: () => null,
    );

    if (station == null) return;

    showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      builder: (_) => Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              station.name,
              style: const TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.w800,
                color: Color(0xFF143B6B),
              ),
            ),
            const SizedBox(height: 8),
            _StationInfoRow(icon: Icons.route_rounded, text: station.line),
            _StationInfoRow(icon: Icons.place_rounded, text: station.landmark),
            _StationInfoRow(
              icon: Icons.schedule_rounded,
              text: 'First: ${station.firstTrain}',
            ),
            _StationInfoRow(
              icon: Icons.nights_stay_rounded,
              text: 'Last: ${station.lastTrain}',
            ),
          ],
        ),
      ),
    );
  }

  List<String> _applyFilter(List<String> stations) {
    final trimmed = query.trim().toLowerCase();
    if (trimmed.isEmpty) return stations;
    return stations.where((s) => s.toLowerCase().contains(trimmed)).toList();
  }

  @override
  Widget build(BuildContext context) {
    final filteredBlue = _applyFilter(blueLineStations);
    final filteredYellow = _applyFilter(yellowLineStations);

    return Scaffold(
      appBar: AppBar(title: const Text('All Stations')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 10, 16, 16),
        children: [
          TextField(
            decoration: InputDecoration(
              hintText: 'Search station name',
              prefixIcon: const Icon(Icons.search_rounded),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              filled: true,
              fillColor: Colors.white,
            ),
            onChanged: (value) => setState(() => query = value),
          ),
          const SizedBox(height: 10),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              _StationsFilterChip(
                label: 'All',
                selected: selectedFilter == 'All',
                onTap: () => setState(() => selectedFilter = 'All'),
              ),
              _StationsFilterChip(
                label: 'Corridor 1',
                selected: selectedFilter == 'Corridor 1',
                onTap: () => setState(() => selectedFilter = 'Corridor 1'),
              ),
              _StationsFilterChip(
                label: 'Corridor 2',
                selected: selectedFilter == 'Corridor 2',
                onTap: () => setState(() => selectedFilter = 'Corridor 2'),
              ),
            ],
          ),
          const SizedBox(height: 12),
          if (selectedFilter != 'Corridor 2')
            _StationsLineSection(
              title: 'Corridor 1 (Blue Line)',
              color: const Color(0xFF1D4ED8),
              stations: filteredBlue,
              allStations: blueLineStations,
              onStationTap: _showStationDetails,
            ),
          if (selectedFilter == 'All') const SizedBox(height: 12),
          if (selectedFilter == 'All')
            const Card(
              child: ListTile(
                leading: CircleAvatar(
                  backgroundColor: Color(0x1FB45309),
                  child: Icon(
                    Icons.swap_horiz_rounded,
                    color: Color(0xFFB45309),
                  ),
                ),
                title: Text(
                  'Interchange Point',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
                subtitle: Text('Agra College'),
                trailing: Icon(Icons.compare_arrows_rounded),
              ),
            ),
          if (selectedFilter == 'All') const SizedBox(height: 12),
          if (selectedFilter != 'Corridor 1')
            _StationsLineSection(
              title: 'Corridor 2 (Orange Line)',
              color: const Color(0xFFF59E0B),
              stations: filteredYellow,
              allStations: yellowLineStations,
              onStationTap: _showStationDetails,
            ),
        ],
      ),
    );
  }
}

class _StationsFilterChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback onTap;

  const _StationsFilterChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
    );
  }
}

class _StationsLineSection extends StatelessWidget {
  final String title;
  final Color color;
  final List<String> stations;
  final List<String> allStations;
  final ValueChanged<String> onStationTap;

  const _StationsLineSection({
    required this.title,
    required this.color,
    required this.stations,
    required this.allStations,
    required this.onStationTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(
                    color: color,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w700,
                    fontSize: 16,
                    color: Color(0xFF143B6B),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 10),
            if (stations.isEmpty)
              const Text(
                'No station found for this search.',
                style: TextStyle(color: Colors.black54),
              ),
            ...List.generate(stations.length, (index) {
              final station = stations[index];
              final isInterchange = station == 'Agra College';
              final isLast = index == stations.length - 1;
              final displayNumber = allStations.indexOf(station) + 1;
              return Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(
                    width: 26,
                    child: Column(
                      children: [
                        Container(
                          width: 10,
                          height: 10,
                          decoration: BoxDecoration(
                            color: color,
                            shape: BoxShape.circle,
                          ),
                        ),
                        if (!isLast)
                          Container(
                            width: 2,
                            height: 22,
                            color: const Color(0xFFD8E0EE),
                          ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 8, bottom: 6),
                      child: InkWell(
                        borderRadius: BorderRadius.circular(8),
                        onTap: () => onStationTap(station),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 4),
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  '$displayNumber. $station',
                                  style: TextStyle(
                                    fontWeight: isInterchange
                                        ? FontWeight.w700
                                        : FontWeight.w500,
                                  ),
                                ),
                              ),
                              if (isInterchange)
                                const Icon(
                                  Icons.swap_horiz_rounded,
                                  color: Color(0xFFB45309),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            }),
          ],
        ),
      ),
    );
  }
}

class _StationInfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const _StationInfoRow({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 6),
      child: Row(
        children: [
          Icon(icon, size: 18, color: const Color(0xFF0057A6)),
          const SizedBox(width: 8),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}

class FarePage extends StatefulWidget {
  final String? initialFrom;
  final String? initialTo;

  const FarePage({super.key, this.initialFrom, this.initialTo});

  @override
  State<FarePage> createState() => _FarePageState();
}

class _FarePageState extends State<FarePage> {
  String from = agraStations.first.name;
  String to = agraStations.last.name;

  @override
  void initState() {
    super.initState();
    if (widget.initialFrom != null &&
        agraStations.any((s) => s.name == widget.initialFrom)) {
      from = widget.initialFrom!;
    }
    if (widget.initialTo != null &&
        agraStations.any((s) => s.name == widget.initialTo)) {
      to = widget.initialTo!;
    }
  }

  List<String> get routePath => _shortestPath(from, to);

  int get stops => routePath.isEmpty ? -1 : routePath.length - 1;

  int get interchanges => _countInterchanges(routePath);

  int get etaMinutes {
    if (stops <= 0) return 0;
    return (stops * 2) + (interchanges * 4) + 2;
  }

  int get fare {
    if (stops <= 0) return 0;
    if (stops <= 2) return 10;
    if (stops <= 5) return 20;
    if (stops <= 9) return 30;
    if (stops <= 13) return 40;
    if (stops <= 18) return 50;
    return 60;
  }

  void _swapStations() {
    setState(() {
      final temp = from;
      from = to;
      to = temp;
    });
  }

  String get routeType {
    if (routePath.length < 2) return '-';
    return interchanges > 0 ? 'Interchange Route' : 'Direct Route';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Fare Calculator')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          const _SectionHeading(
            title: 'Fare Calculator',
            subtitle: 'Select source and destination stations',
          ),
          const SizedBox(height: 10),
          Card(
            elevation: 0,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  DropdownButtonFormField<String>(
                    key: ValueKey<String>('fare_from_$from'),
                    initialValue: from,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'From Station',
                      border: OutlineInputBorder(),
                    ),
                    items: agraStationsByName
                        .map(
                          (station) => DropdownMenuItem<String>(
                            value: station.name,
                            child: Text(
                              station.name.toUpperCase(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: kStationSelectedTextStyle,
                            ),
                          ),
                        )
                        .toList(),
                    selectedItemBuilder: (context) => agraStationsByName
                        .map(
                          (station) => Text(
                            station.name.toUpperCase(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: kStationSelectedTextStyle,
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) setState(() => from = value);
                    },
                  ),
                  const SizedBox(height: 12),
                  DropdownButtonFormField<String>(
                    key: ValueKey<String>('fare_to_$to'),
                    initialValue: to,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      labelText: 'To Station',
                      border: OutlineInputBorder(),
                    ),
                    items: agraStationsByName
                        .map(
                          (station) => DropdownMenuItem<String>(
                            value: station.name,
                            child: Text(
                              station.name.toUpperCase(),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: kStationSelectedTextStyle,
                            ),
                          ),
                        )
                        .toList(),
                    selectedItemBuilder: (context) => agraStationsByName
                        .map(
                          (station) => Text(
                            station.name.toUpperCase(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: kStationSelectedTextStyle,
                          ),
                        )
                        .toList(),
                    onChanged: (value) {
                      if (value != null) setState(() => to = value);
                    },
                  ),
                  const SizedBox(height: 6),
                  Align(
                    alignment: Alignment.centerRight,
                    child: TextButton.icon(
                      onPressed: _swapStations,
                      icon: const Icon(Icons.swap_vert_rounded, size: 18),
                      label: const Text('Swap'),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeOut,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              gradient: const LinearGradient(
                colors: [Color(0xFF0B6E4F), Color(0xFF10B981)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
            child: Column(
              children: [
                const Text(
                  'Estimated Fare',
                  style: TextStyle(color: Colors.white70, fontSize: 16),
                ),
                const SizedBox(height: 6),
                Text(
                  fare == 0 ? 'Select different stations' : 'Rs $fare',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 34,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '$from  ->  $to',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white, fontSize: 14),
                ),
                const SizedBox(height: 4),
                Text(
                  fare == 0 ? '' : '$stops stops',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
                const SizedBox(height: 2),
                Text(
                  fare == 0
                      ? ''
                      : 'ETA $etaMinutes min${interchanges > 0 ? '  |  $interchanges interchange' : ''}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.white70, fontSize: 12),
                ),
                if (fare > 0) ...[
                  const SizedBox(height: 12),
                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      _JourneyChip(
                        label: '$stops stops',
                        icon: Icons.route_rounded,
                      ),
                      _JourneyChip(
                        label: '$etaMinutes min',
                        icon: Icons.schedule_rounded,
                      ),
                      _JourneyChip(
                        label: interchanges == 0
                            ? 'No interchange'
                            : '$interchanges interchange',
                        icon: Icons.swap_horiz_rounded,
                      ),
                      _JourneyChip(
                        label: routeType,
                        icon: Icons.info_outline_rounded,
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),
          const SizedBox(height: 14),
          if (routePath.length > 1)
            Card(
              child: Padding(
                padding: const EdgeInsets.all(14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    _SectionHeading(
                      title: 'Route Stations (${routePath.length - 1} stops)',
                      subtitle: 'Station-by-station path',
                    ),
                    const SizedBox(height: 10),
                    ...List.generate(routePath.length, (index) {
                      final station = routePath[index];
                      final isFirst = index == 0;
                      final isLast = index == routePath.length - 1;
                      final interchange = _isInterchangeStop(routePath, index);
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(
                            width: 28,
                            child: Column(
                              children: [
                                Container(
                                  width: 12,
                                  height: 12,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: isFirst
                                        ? const Color(0xFF0C8C62)
                                        : isLast
                                        ? const Color(0xFFD7263D)
                                        : const Color(0xFF0057A6),
                                  ),
                                ),
                                if (!isLast)
                                  Container(
                                    width: 2,
                                    height: 24,
                                    color: const Color(0xFFD3DCE9),
                                  ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.only(
                                left: 8,
                                bottom: 8,
                              ),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${index + 1}. $station',
                                      style: TextStyle(
                                        fontWeight: interchange
                                            ? FontWeight.w700
                                            : FontWeight.w500,
                                      ),
                                    ),
                                  ),
                                  if (interchange)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 8,
                                        vertical: 3,
                                      ),
                                      decoration: BoxDecoration(
                                        color: const Color(
                                          0xFFB45309,
                                        ).withValues(alpha: 0.12),
                                        borderRadius: BorderRadius.circular(
                                          999,
                                        ),
                                      ),
                                      child: const Text(
                                        'Interchange',
                                        style: TextStyle(
                                          color: Color(0xFFB45309),
                                          fontWeight: FontWeight.w700,
                                          fontSize: 10,
                                        ),
                                      ),
                                    ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    }),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}

class _JourneyChip extends StatelessWidget {
  final String label;
  final IconData icon;

  const _JourneyChip({required this.label, required this.icon});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.2),
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 14, color: Colors.white),
          const SizedBox(width: 6),
          Text(
            label,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w600,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }
}

class LiveStatusPage extends StatefulWidget {
  const LiveStatusPage({super.key});

  @override
  State<LiveStatusPage> createState() => _LiveStatusPageState();
}

class _LiveStatusPageState extends State<LiveStatusPage> {
  String selectedCorridor = 'Corridor 1';
  String searchQuery = '';
  LiveTrain? selectedTrain;
  DateTime lastUpdated = DateTime.now();
  Timer? refreshTimer;

  @override
  void initState() {
    super.initState();
    refreshTimer = Timer.periodic(const Duration(seconds: 20), (_) {
      if (!mounted) return;
      setState(() => lastUpdated = DateTime.now());
    });
  }

  @override
  void dispose() {
    refreshTimer?.cancel();
    super.dispose();
  }

  List<LiveTrain> get corridorTrains =>
      liveTrains.where((train) => train.corridor == selectedCorridor).toList();

  List<LiveTrain> get filteredTrains {
    final query = searchQuery.trim().toLowerCase();
    if (query.isEmpty) return corridorTrains;
    return corridorTrains.where((train) {
      return train.code.toLowerCase().contains(query) ||
          train.from.toLowerCase().contains(query) ||
          train.to.toLowerCase().contains(query) ||
          train.currentStation.toLowerCase().contains(query);
    }).toList();
  }

  Future<void> _manualRefresh() async {
    await Future<void>.delayed(const Duration(milliseconds: 450));
    if (!mounted) return;
    setState(() => lastUpdated = DateTime.now());
  }

  @override
  Widget build(BuildContext context) {
    final timeText = _formatTime(lastUpdated);
    final trains = filteredTrains;

    return Scaffold(
      appBar: AppBar(title: const Text('Where Is My Train')),
      body: RefreshIndicator(
        onRefresh: _manualRefresh,
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          padding: const EdgeInsets.all(16),
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(18),
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFF0B1F3A),
                    Color(0xFF0057A6),
                    Color(0xFF0C8C62),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                boxShadow: [
                  BoxShadow(
                    color: const Color(0xFF003A73).withValues(alpha: 0.25),
                    blurRadius: 18,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Live Train Location',
                    style: TextStyle(
                      color: Colors.white70,
                      fontSize: 13,
                      letterSpacing: 0.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Search train and check current station',
                    style: TextStyle(
                      color: Colors.white,
                      fontWeight: FontWeight.w800,
                      fontSize: 20,
                      letterSpacing: 0.3,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        'Updated: $timeText',
                        style: const TextStyle(
                          color: Colors.white70,
                          fontSize: 12,
                        ),
                      ),
                      const Spacer(),
                      IconButton(
                        onPressed: _manualRefresh,
                        icon: const Icon(
                          Icons.refresh_rounded,
                          color: Colors.white,
                        ),
                        tooltip: 'Refresh',
                      ),
                    ],
                  ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Card(
              elevation: 4,
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Select Corridor',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        color: Color(0xFF143B6B),
                      ),
                    ),
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        ChoiceChip(
                          label: const Text('Corridor 1'),
                          selected: selectedCorridor == 'Corridor 1',
                          selectedColor: const Color(0xFFE3EEFF),
                          backgroundColor: const Color(0xFFF2F6FC),
                          labelStyle: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: selectedCorridor == 'Corridor 1'
                                ? const Color(0xFF0B4E96)
                                : Colors.black87,
                          ),
                          onSelected: (_) {
                            setState(() {
                              selectedCorridor = 'Corridor 1';
                              selectedTrain = null;
                              searchQuery = '';
                            });
                          },
                        ),
                        const SizedBox(width: 8),
                        ChoiceChip(
                          label: const Text('Corridor 2'),
                          selected: selectedCorridor == 'Corridor 2',
                          selectedColor: const Color(0xFFFFEFD9),
                          backgroundColor: const Color(0xFFF2F6FC),
                          labelStyle: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: selectedCorridor == 'Corridor 2'
                                ? const Color(0xFFB45309)
                                : Colors.black87,
                          ),
                          onSelected: (_) {
                            setState(() {
                              selectedCorridor = 'Corridor 2';
                              selectedTrain = null;
                              searchQuery = '';
                            });
                          },
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    TextField(
                      decoration: InputDecoration(
                        labelText: 'Search by Train No or Station',
                        labelStyle: const TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                        filled: true,
                        fillColor: const Color(0xFFF7FAFF),
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                        enabledBorder: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(12),
                          borderSide: const BorderSide(
                            color: Color(0xFFD6E2F2),
                          ),
                        ),
                        prefixIcon: const Icon(
                          Icons.search_rounded,
                          color: Color(0xFF0057A6),
                        ),
                      ),
                      onChanged: (value) {
                        setState(() {
                          searchQuery = value;
                          selectedTrain = null;
                        });
                      },
                    ),
                    const SizedBox(height: 10),
                    if (trains.isEmpty)
                      const Text(
                        'No matching train found.',
                        style: TextStyle(color: Colors.black54),
                      )
                    else
                      SizedBox(
                        height: 210,
                        child: ListView.separated(
                          itemCount: trains.length,
                          separatorBuilder: (_, index) =>
                              const Divider(height: 1),
                          itemBuilder: (_, index) {
                            final train = trains[index];
                            final isSelected =
                                selectedTrain?.code == train.code;
                            return ListTile(
                              tileColor: isSelected
                                  ? const Color(0xFFEAF4FF)
                                  : Colors.transparent,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              leading: CircleAvatar(
                                backgroundColor: const Color(
                                  0xFF0057A6,
                                ).withValues(alpha: 0.12),
                                child: const Icon(
                                  Icons.train_rounded,
                                  color: Color(0xFF0057A6),
                                ),
                              ),
                              title: Text(
                                train.code,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w800,
                                  color: Color(0xFF143B6B),
                                ),
                              ),
                              subtitle: Text('${train.from} -> ${train.to}'),
                              trailing: isSelected
                                  ? const Icon(
                                      Icons.check_circle,
                                      color: Color(0xFF0C8C62),
                                    )
                                  : null,
                              onTap: () =>
                                  setState(() => selectedTrain = train),
                            );
                          },
                        ),
                      ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 12),
            if (selectedTrain != null)
              Card(
                elevation: 4,
                child: Padding(
                  padding: const EdgeInsets.all(14),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          CircleAvatar(
                            backgroundColor: const Color(
                              0xFF0C8C62,
                            ).withValues(alpha: 0.14),
                            child: const Icon(
                              Icons.location_on_rounded,
                              color: Color(0xFF0C8C62),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              'Train ${selectedTrain!.code} is currently at ${selectedTrain!.currentStation}',
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: Color(0xFF143B6B),
                                fontSize: 16,
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 10),
                      Text('Next Station: ${selectedTrain!.nextStation}'),
                      Text(
                        'Route: ${selectedTrain!.from} -> ${selectedTrain!.to}',
                      ),
                      Text('ETA: ${selectedTrain!.eta}'),
                      const SizedBox(height: 8),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 6,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(
                            0xFF0C8C62,
                          ).withValues(alpha: 0.12),
                          borderRadius: BorderRadius.circular(999),
                        ),
                        child: Text(
                          'Status: ${selectedTrain!.status}',
                          style: const TextStyle(
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF0C8C62),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}

String _formatTime(DateTime time) {
  final hour = time.hour % 12 == 0 ? 12 : time.hour % 12;
  final minute = time.minute.toString().padLeft(2, '0');
  final suffix = time.hour >= 12 ? 'PM' : 'AM';
  return '$hour:$minute $suffix';
}

class MetroMapPage extends StatelessWidget {
  const MetroMapPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Metro Map')),
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isWide = constraints.maxWidth >= 1000;

          final mapCard = Card(
            clipBehavior: Clip.antiAlias,
            child: InteractiveViewer(
              minScale: 1,
              maxScale: 5,
              child: Image.asset(
                'asserts/maps/agra_map.jpg',
                fit: BoxFit.contain,
              ),
            ),
          );

          final stationsCard = const _MapStationsPanel();

          if (isWide) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(flex: 3, child: mapCard),
                  const SizedBox(width: 12),
                  Expanded(flex: 2, child: stationsCard),
                ],
              ),
            );
          }

          return ListView(
            padding: const EdgeInsets.all(16),
            children: [mapCard, const SizedBox(height: 12), stationsCard],
          );
        },
      ),
    );
  }
}

class AboutUsPage extends StatelessWidget {
  const AboutUsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('About Us')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: const [
                  CircleAvatar(
                    radius: 24,
                    backgroundColor: Color(0xFFEAF3FF),
                    child: Icon(
                      Icons.directions_subway_rounded,
                      color: Color(0xFF0057A6),
                      size: 26,
                    ),
                  ),
                  SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Agra Metro App',
                          style: TextStyle(
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF143B6B),
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Metro route planning, fare details and map in one place.',
                          style: TextStyle(fontSize: 14, color: Colors.black87),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Highlights',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                      color: Color(0xFF143B6B),
                    ),
                  ),
                  SizedBox(height: 12),
                  _AboutPoint(
                    icon: Icons.route_rounded,
                    text: 'Origin to destination journey planning',
                  ),
                  SizedBox(height: 8),
                  _AboutPoint(
                    icon: Icons.currency_rupee_rounded,
                    text: 'Fast fare and travel time estimate',
                  ),
                  SizedBox(height: 8),
                  _AboutPoint(
                    icon: Icons.map_rounded,
                    text: 'Map with corridor-wise station listing',
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Developer',
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 18,
                      color: Color(0xFF143B6B),
                    ),
                  ),
                  SizedBox(height: 10),
                  Text(
                    'Abhishek Sharma',
                    style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Contact Us',
                    style: TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'abhisheksharma0230@gmail.com',
                    style: TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Version 1.0.0',
                    style: TextStyle(fontSize: 14, color: Colors.black87),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Built for Agra Metro commuters.',
                    style: TextStyle(fontSize: 13, color: Colors.black54),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _AboutPoint extends StatelessWidget {
  final IconData icon;
  final String text;

  const _AboutPoint({required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 18, color: Color(0xFF0057A6)),
        const SizedBox(width: 8),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(
              fontSize: 14,
              color: Colors.black87,
              fontWeight: FontWeight.w500,
            ),
          ),
        ),
      ],
    );
  }
}

class _MapStationsPanel extends StatelessWidget {
  const _MapStationsPanel();

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: const [
              Text(
                'Stations (Map Wise)',
                style: TextStyle(
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                  color: Color(0xFF143B6B),
                ),
              ),
              SizedBox(height: 12),
              _LineStationsList(
                title: 'Corridor 1 (Blue)',
                color: Color(0xFF1D4ED8),
                stations: blueLineStations,
              ),
              SizedBox(height: 12),
              _LineStationsList(
                title: 'Corridor 2 (Orange)',
                color: Color(0xFFF59E0B),
                stations: yellowLineStations,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LineStationsList extends StatelessWidget {
  final String title;
  final Color color;
  final List<String> stations;

  const _LineStationsList({
    required this.title,
    required this.color,
    required this.stations,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Container(
              width: 10,
              height: 10,
              decoration: BoxDecoration(color: color, shape: BoxShape.circle),
            ),
            const SizedBox(width: 8),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: Color(0xFF143B6B),
              ),
            ),
          ],
        ),
        const SizedBox(height: 8),
        ...List.generate(stations.length, (index) {
          final station = stations[index];
          final isInterchange = station == 'Agra College';
          return Padding(
            padding: const EdgeInsets.only(bottom: 6),
            child: Row(
              children: [
                Text(
                  '${index + 1}. ',
                  style: const TextStyle(
                    color: Colors.black54,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                Expanded(
                  child: Text(
                    station,
                    style: TextStyle(
                      fontWeight: isInterchange
                          ? FontWeight.w700
                          : FontWeight.w500,
                    ),
                  ),
                ),
                if (isInterchange)
                  Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: const Color(0xFFB45309).withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(999),
                    ),
                    child: const Text(
                      'Interchange',
                      style: TextStyle(
                        color: Color(0xFFB45309),
                        fontSize: 10,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
              ],
            ),
          );
        }),
      ],
    );
  }
}

class MetroStation {
  final String name;
  final String line;
  final String landmark;
  final String firstTrain;
  final String lastTrain;
  final String imageUrl;

  const MetroStation({
    required this.name,
    required this.line,
    required this.landmark,
    required this.firstTrain,
    required this.lastTrain,
    required this.imageUrl,
  });
}

enum AlertLevel { info, warning, critical }

class MetroAlert {
  final int id;
  final String title;
  final String message;
  final String timeText;
  final AlertLevel level;

  const MetroAlert({
    required this.id,
    required this.title,
    required this.message,
    required this.timeText,
    required this.level,
  });
}

class LiveTrain {
  final String corridor;
  final String code;
  final String from;
  final String to;
  final String currentStation;
  final String nextStation;
  final String eta;
  final String status;

  const LiveTrain({
    required this.corridor,
    required this.code,
    required this.from,
    required this.to,
    required this.currentStation,
    required this.nextStation,
    required this.eta,
    required this.status,
  });
}

class RouteShortcut {
  final String label;
  final String from;
  final String to;

  const RouteShortcut({
    required this.label,
    required this.from,
    required this.to,
  });
}

const List<RouteShortcut> popularRoutes = [
  RouteShortcut(
    label: 'Sikandra -> Taj Mahal',
    from: 'Sikandra',
    to: 'Taj Mahal',
  ),
  RouteShortcut(
    label: 'Agra Cantt -> Kalindi Vihar',
    from: 'Agra Cantt',
    to: 'Kalindi Vihar',
  ),
  RouteShortcut(
    label: 'Raja Ki Mandi -> Agra College',
    from: 'Raja Ki Mandi',
    to: 'Agra College',
  ),
  RouteShortcut(
    label: 'Collectorate -> Kamla Nagar',
    from: 'Collectorate',
    to: 'Kamla Nagar',
  ),
];

const List<MetroAlert> metroAlerts = [
  MetroAlert(
    id: 1,
    title: 'Weekend Rush Advisory',
    message:
        'Taj Mahal corridor par 5-7 PM me crowd high rahega. Extra trains scheduled.',
    timeText: '10 min ago',
    level: AlertLevel.info,
  ),
  MetroAlert(
    id: 2,
    title: 'Smart Card Counter Update',
    message:
        'Agra Cantt station par recharge counter 2:30 PM tak maintenance me hai.',
    timeText: '28 min ago',
    level: AlertLevel.warning,
  ),
  MetroAlert(
    id: 3,
    title: 'Platform Change Notice',
    message:
        'Corridor 2, Sultanganj Crossing par temporary platform diversion active hai.',
    timeText: '1 hr ago',
    level: AlertLevel.critical,
  ),
];

const List<LiveTrain> liveTrains = [
  LiveTrain(
    corridor: 'Corridor 1',
    code: 'AGM-102',
    from: 'Sikandra',
    to: 'Taj East Gate',
    currentStation: 'ISBT Shastri Nagar',
    nextStation: 'Agra Cantt',
    eta: '2 min',
    status: 'On Time',
  ),
  LiveTrain(
    corridor: 'Corridor 2',
    code: 'AGM-211',
    from: 'Idgah Bus Stand',
    to: 'Kalindi Vihar',
    currentStation: 'Sanjay Place',
    nextStation: 'Agra College',
    eta: '4 min',
    status: 'Arriving',
  ),
  LiveTrain(
    corridor: 'Corridor 1',
    code: 'AGM-126',
    from: 'Raja Ki Mandi',
    to: 'Taj Mahal',
    currentStation: 'Agra College',
    nextStation: 'SN Medical College',
    eta: '1 min',
    status: 'On Time',
  ),
  LiveTrain(
    corridor: 'Corridor 2',
    code: 'AGM-224',
    from: 'Agra Cantt',
    to: 'Kalindi Vihar',
    currentStation: 'Pratap Pura',
    nextStation: 'Sadar Bazar',
    eta: '3 min',
    status: 'On Time',
  ),
];

const List<MetroStation> agraStations = [
  MetroStation(
    name: 'Sikandra',
    line: 'Blue Line',
    landmark: 'Near Sikandra Fort',
    firstTrain: '06:00 AM',
    lastTrain: '10:00 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=800',
  ),
  MetroStation(
    name: 'Guru Ka Taal',
    line: 'Blue Line',
    landmark: 'Guru Ka Taal Flyover',
    firstTrain: '06:03 AM',
    lastTrain: '10:03 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=800',
  ),
  MetroStation(
    name: 'ISBT Shastri Nagar',
    line: 'Blue Line',
    landmark: 'ISBT Terminal Area',
    firstTrain: '06:06 AM',
    lastTrain: '10:06 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1470004914212-05527e49370b?w=800',
  ),
  MetroStation(
    name: 'RBS College',
    line: 'Blue Line',
    landmark: 'Khandari / RBS Campus',
    firstTrain: '06:09 AM',
    lastTrain: '10:09 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1433086966358-54859d0ed716?w=800',
  ),
  MetroStation(
    name: 'Raja Ki Mandi',
    line: 'Blue Line',
    landmark: 'Raja Ki Mandi Station',
    firstTrain: '06:12 AM',
    lastTrain: '10:12 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1470004914212-05527e49370b?w=800',
  ),
  MetroStation(
    name: 'St. John\'s (Agra University)',
    line: 'Blue Line',
    landmark: 'Agra University Area',
    firstTrain: '06:14 AM',
    lastTrain: '10:14 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1472396961693-142e6e269027?w=800',
  ),
  MetroStation(
    name: 'Agra College',
    line: 'Interchange (Blue/Yellow)',
    landmark: 'Agra College Junction',
    firstTrain: '06:15 AM',
    lastTrain: '10:15 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1447752875215-b2761acb3c5d?w=800',
  ),
  MetroStation(
    name: 'SN Medical College',
    line: 'Blue Line',
    landmark: 'Medical College Zone',
    firstTrain: '06:18 AM',
    lastTrain: '10:18 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1489515217757-5fd1be406fef?w=800',
  ),
  MetroStation(
    name: 'Mankameshwar',
    line: 'Blue Line',
    landmark: 'Mankameshwar Temple',
    firstTrain: '06:21 AM',
    lastTrain: '10:21 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=800',
  ),
  MetroStation(
    name: 'Agra Fort',
    line: 'Blue Line',
    landmark: 'Agra Fort Entry',
    firstTrain: '06:24 AM',
    lastTrain: '10:24 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=800',
  ),
  MetroStation(
    name: 'Taj Mahal',
    line: 'Blue Line',
    landmark: 'Taj East Parking',
    firstTrain: '06:27 AM',
    lastTrain: '10:27 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1564507592333-c60657eea523?w=800',
  ),
  MetroStation(
    name: 'Fatehabad Road',
    line: 'Blue Line',
    landmark: 'Tourist Corridor',
    firstTrain: '06:30 AM',
    lastTrain: '10:30 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1500835556837-99ac94a94552?w=800',
  ),
  MetroStation(
    name: 'Shahid Captain Shubham Gupta (Basai)',
    line: 'Blue Line',
    landmark: 'Residential Sector',
    firstTrain: '06:33 AM',
    lastTrain: '10:33 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1518005020951-eccb494ad742?w=800',
  ),
  MetroStation(
    name: 'Taj East Gate',
    line: 'Blue Line',
    landmark: 'Taj East Gate Area',
    firstTrain: '06:36 AM',
    lastTrain: '10:36 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1472396961693-142e6e269027?w=800',
  ),
  MetroStation(
    name: 'Idgah Bus Stand',
    line: 'Orange Line',
    landmark: 'Inter-state Bus Hub',
    firstTrain: '06:00 AM',
    lastTrain: '10:00 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=800',
  ),
  MetroStation(
    name: 'Agra Cantt',
    line: 'Orange Line',
    landmark: 'Railway Junction Area',
    firstTrain: '06:00 AM',
    lastTrain: '10:00 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1529074963764-98f45c47344b?w=800',
  ),
  MetroStation(
    name: 'Sadar Bazar',
    line: 'Orange Line',
    landmark: 'Sadar Market',
    firstTrain: '06:03 AM',
    lastTrain: '10:03 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1472396961693-142e6e269027?w=800',
  ),
  MetroStation(
    name: 'Pratap Pura',
    line: 'Orange Line',
    landmark: 'Pratap Pura Chauraha',
    firstTrain: '06:06 AM',
    lastTrain: '10:06 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1500530855697-b586d89ba3ee?w=800',
  ),
  MetroStation(
    name: 'Collectorate',
    line: 'Orange Line',
    landmark: 'District Collectorate',
    firstTrain: '06:09 AM',
    lastTrain: '10:09 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1489515217757-5fd1be406fef?w=800',
  ),
  MetroStation(
    name: 'Hariparvat Chauraha',
    line: 'Orange Line',
    landmark: 'Hariparvat Crossing',
    firstTrain: '06:12 AM',
    lastTrain: '10:12 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1501785888041-af3ef285b470?w=800',
  ),
  MetroStation(
    name: 'Sanjay Place',
    line: 'Orange Line',
    landmark: 'Commercial Hub',
    firstTrain: '06:15 AM',
    lastTrain: '10:15 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1512453979798-5ea266f8880c?w=800',
  ),
  MetroStation(
    name: 'MG Road',
    line: 'Orange Line',
    landmark: 'MG Road Corridor',
    firstTrain: '06:18 AM',
    lastTrain: '10:18 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1469474968028-56623f02e42e?w=800',
  ),
  MetroStation(
    name: 'Sultanganj Crossing',
    line: 'Orange Line',
    landmark: 'Sultanganj Area',
    firstTrain: '06:21 AM',
    lastTrain: '10:21 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1451187580459-43490279c0fa?w=800',
  ),
  MetroStation(
    name: 'Kamla Nagar',
    line: 'Orange Line',
    landmark: 'Kamla Nagar Market',
    firstTrain: '06:24 AM',
    lastTrain: '10:24 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1470004914212-05527e49370b?w=800',
  ),
  MetroStation(
    name: 'Ram Bagh',
    line: 'Orange Line',
    landmark: 'Rambagh Crossing',
    firstTrain: '06:27 AM',
    lastTrain: '10:27 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1500835556837-99ac94a94552?w=800',
  ),
  MetroStation(
    name: 'Foundry Nagar',
    line: 'Orange Line',
    landmark: 'Foundry Nagar Industrial Belt',
    firstTrain: '06:30 AM',
    lastTrain: '10:30 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1518005020951-eccb494ad742?w=800',
  ),
  MetroStation(
    name: 'Agra Mandi',
    line: 'Orange Line',
    landmark: 'Mandi Samiti',
    firstTrain: '06:33 AM',
    lastTrain: '10:33 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1529074963764-98f45c47344b?w=800',
  ),
  MetroStation(
    name: 'Kalindi Vihar',
    line: 'Orange Line',
    landmark: 'Kalindi Housing Block',
    firstTrain: '06:36 AM',
    lastTrain: '10:36 PM',
    imageUrl:
        'https://images.unsplash.com/photo-1454496522488-7a8e488e8606?w=800',
  ),
];

final List<MetroStation> agraStationsByName = List<MetroStation>.unmodifiable(
  [...agraStations]..sort((a, b) => a.name.compareTo(b.name)),
);

const List<String> blueLineStations = [
  'Sikandra',
  'Guru Ka Taal',
  'ISBT Shastri Nagar',
  'RBS College',
  'Raja Ki Mandi',
  'St. John\'s (Agra University)',
  'Agra College',
  'SN Medical College',
  'Mankameshwar',
  'Agra Fort',
  'Taj Mahal',
  'Fatehabad Road',
  'Shahid Captain Shubham Gupta (Basai)',
  'Taj East Gate',
];

const List<String> yellowLineStations = [
  'Idgah Bus Stand',
  'Agra Cantt',
  'Sadar Bazar',
  'Pratap Pura',
  'Collectorate',
  'Agra College',
  'Hariparvat Chauraha',
  'Sanjay Place',
  'MG Road',
  'Sultanganj Crossing',
  'Kamla Nagar',
  'Ram Bagh',
  'Foundry Nagar',
  'Agra Mandi',
  'Kalindi Vihar',
];

final Map<String, Set<String>> metroGraph = _buildMetroGraph();

Map<String, Set<String>> _buildMetroGraph() {
  final graph = <String, Set<String>>{};

  void addEdge(String a, String b) {
    graph.putIfAbsent(a, () => <String>{}).add(b);
    graph.putIfAbsent(b, () => <String>{}).add(a);
  }

  void addLine(List<String> line) {
    for (var i = 0; i < line.length - 1; i++) {
      addEdge(line[i], line[i + 1]);
    }
  }

  addLine(blueLineStations);
  addLine(yellowLineStations);
  return graph;
}

List<String> _shortestPath(String source, String destination) {
  if (source == destination) return [source];
  if (!metroGraph.containsKey(source) || !metroGraph.containsKey(destination)) {
    return const <String>[];
  }

  final visited = <String>{source};
  final parent = <String, String?>{source: null};
  final queue = <MapEntry<String, int>>[MapEntry(source, 0)];
  var head = 0;

  while (head < queue.length) {
    final current = queue[head].key;
    head++;

    for (final next in metroGraph[current]!) {
      if (visited.contains(next)) continue;
      visited.add(next);
      parent[next] = current;
      if (next == destination) {
        final path = <String>[];
        String? node = destination;
        while (node != null) {
          path.add(node);
          node = parent[node];
        }
        return path.reversed.toList();
      }
      queue.add(MapEntry(next, 0));
    }
  }

  return const <String>[];
}

int _countInterchanges(List<String> path) {
  if (path.length < 3) return 0;

  int changes = 0;
  String? previousLine;

  for (var i = 0; i < path.length - 1; i++) {
    final currentLine = _segmentLine(path[i], path[i + 1]);
    if (currentLine == null) continue;
    if (previousLine != null && currentLine != previousLine) {
      changes++;
    }
    previousLine = currentLine;
  }

  return changes;
}

String? _segmentLine(String a, String b) {
  final inBlue = blueLineStations.contains(a) && blueLineStations.contains(b);
  final inYellow =
      yellowLineStations.contains(a) && yellowLineStations.contains(b);
  if (inBlue && !inYellow) return 'Blue';
  if (inYellow && !inBlue) return 'Yellow';
  return inBlue ? 'Blue' : (inYellow ? 'Yellow' : null);
}

bool _isInterchangeStop(List<String> path, int index) {
  if (index <= 0 || index >= path.length - 1) return false;
  final prevLine = _segmentLine(path[index - 1], path[index]);
  final nextLine = _segmentLine(path[index], path[index + 1]);
  return prevLine != null && nextLine != null && prevLine != nextLine;
}
