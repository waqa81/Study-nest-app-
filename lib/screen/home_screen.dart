import 'package:flutter/material.dart';

void main() {
  runApp(const HomeApp());
}

class HomeApp extends StatelessWidget {
  const HomeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      appBar: AppBar(
        toolbarHeight: 76,
        backgroundColor: const Color(0xFF263B96),
        elevation: 0,
        titleSpacing: 14,
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'StudyNest',
              style: TextStyle(
                color: Colors.white,
                fontSize: 10,
                fontWeight: FontWeight.w700,
              ),
            ),
            SizedBox(height: 2),
            Text(
              'Hello, Tuba!',
              style: TextStyle(
                color: Colors.white,
                fontSize: 17,
                fontWeight: FontWeight.w800,
              ),
            ),
            Text(
              'You are in FSc Pre-Engineering',
              style: TextStyle(color: Color(0xFFDDE2FF), fontSize: 9),
            ),
          ],
        ),
      ),
      body: Stack(
        children: [
          SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 82),
            child: Column(
              children: const [
                _StatsRow(),
                SizedBox(height: 10),
                _SectionTitle(title: 'Upcoming sessions'),
                SizedBox(height: 7),
                _SessionCard(
                  title: 'Guest Healthcare session',
                  subtitle: 'By Hania Shah \u2022 26 Jan 2026 \u2022 10:20 am',
                  tag: 'Pending',
                  tagColor: Color(0xFFFFE7A8),
                  tagTextColor: Color(0xFF9A6A00),
                ),
                SizedBox(height: 8),
                _SectionTitle(title: 'Online study prep'),
                SizedBox(height: 7),
                _SessionCard(
                  title: 'Fil-rate study prep',
                  subtitle: '28 Feb 2026 \u2022 10:20 am',
                  tag: 'Pending',
                  tagColor: Color(0xFFFFE7A8),
                  tagTextColor: Color(0xFF9A6A00),
                ),
                SizedBox(height: 8),
                _SessionCard(
                  title: 'Circulate condition set',
                  subtitle: 'Schedule 2 \u2022 20 Jun 2026 \u2022 10:20 am',
                  tag: 'Live',
                  tagColor: Color(0xFFD6F4E2),
                  tagTextColor: Color(0xFF168252),
                ),
                SizedBox(height: 8),
                _SectionTitle(title: 'Dental optional meeting'),
                SizedBox(height: 7),
                _SessionCard(
                  title: 'Cardiac precautions',
                  subtitle: 'Conference 1 \u2022 20 Jun 2026 \u2022 10:20 am',
                  tag: 'Live',
                  tagColor: Color(0xFFD6F4E2),
                  tagTextColor: Color(0xFF168252),
                ),
                SizedBox(height: 8),
                _SectionTitle(title: 'Oral book meeting'),
                SizedBox(height: 7),
                _SessionCard(
                  title: 'Gestropudscape meeting',
                  subtitle: 'Online 1 \u2022 28 Mar 2026 \u2022 10:20 am',
                  tag: 'Pending',
                  tagColor: Color(0xFFFFE7A8),
                  tagTextColor: Color(0xFF9A6A00),
                ),
              ],
            ),
          ),
          Positioned(
            right: 14,
            bottom: 58,
            child: Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: Color(0xFFFF9A21),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.add, color: Colors.white),
            ),
          ),
          Align(
            alignment: Alignment.bottomCenter,
            child: Container(
              height: 58,
              color: Colors.white,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: const [
                  _NavItem(
                    icon: Icons.home_outlined,
                    label: 'Home',
                    active: true,
                  ),
                  _NavItem(icon: Icons.person_outline, label: 'Profile'),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _StatsRow extends StatelessWidget {
  const _StatsRow();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: const [
        Expanded(
          child: _StatCard(
            icon: Icons.emoji_events_outlined,
            value: '2',
            label: 'Completed',
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          child: _StatCard(
            icon: Icons.file_copy_outlined,
            value: '3',
            label: 'Tasks',
          ),
        ),
        SizedBox(width: 8),
        Expanded(
          child: _StatCard(
            icon: Icons.calendar_today_outlined,
            value: '34',
            label: 'Today',
          ),
        ),
      ],
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 58,
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [BoxShadow(color: Color(0x12000000), blurRadius: 5)],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 28,
            height: 28,
            decoration: const BoxDecoration(
              color: Color(0xFFF0F2FF),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 15, color: const Color(0xFF5266B9)),
          ),
          const SizedBox(width: 6),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  fontWeight: FontWeight.w800,
                  color: Color(0xFF2E3657),
                ),
              ),
              Text(
                label,
                style: const TextStyle(fontSize: 8, color: Color(0xFF7E8497)),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;

  const _SectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: Alignment.centerLeft,
      child: Text(
        title,
        style: const TextStyle(
          color: Color(0xFF3A4055),
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _SessionCard extends StatelessWidget {
  final String title;
  final String subtitle;
  final String tag;
  final Color tagColor;
  final Color tagTextColor;

  const _SessionCard({
    required this.title,
    required this.subtitle,
    required this.tag,
    required this.tagColor,
    required this.tagTextColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 66,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        boxShadow: const [BoxShadow(color: Color(0x12000000), blurRadius: 5)],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF30364A),
                    fontSize: 11,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  subtitle,
                  style: const TextStyle(color: Color(0xFF858B99), fontSize: 8),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
            decoration: BoxDecoration(
              color: tagColor,
              borderRadius: BorderRadius.circular(5),
            ),
            child: Text(
              tag,
              style: TextStyle(
                color: tagTextColor,
                fontSize: 8,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  final IconData icon;
  final String label;
  final bool active;

  const _NavItem({
    required this.icon,
    required this.label,
    this.active = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          icon,
          size: 20,
          color: active ? const Color(0xFF4E61B8) : const Color(0xFF9BA1AE),
        ),
        const SizedBox(height: 2),
        Text(
          label,
          style: TextStyle(
            fontSize: 8,
            color: active ? const Color(0xFF4E61B8) : const Color(0xFF9BA1AE),
          ),
        ),
      ],
    );
  }
}
