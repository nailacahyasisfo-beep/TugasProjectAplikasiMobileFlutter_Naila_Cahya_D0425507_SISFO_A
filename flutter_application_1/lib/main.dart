import 'package:material_ui/material_ui.dart';

import 'pages/about_page.dart';
import 'pages/contact_page.dart';
import 'pages/home_page.dart';
import 'theme.dart';

void main() {
  runApp(const KPopTicketApp());
}

class KPopTicketApp extends StatelessWidget {
  const KPopTicketApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'K-Pop Ticket',
      debugShowCheckedModeBanner: false,
      theme: buildAppTheme(),
      home: const AppShell(),
    );
  }
}

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _selectedPage = 0;

  void _selectPage(int index) {
    setState(() => _selectedPage = index);
  }

  @override
  Widget build(BuildContext context) {
    final pages = [
      HomePage(onNavigate: _selectPage),
      const AboutPage(),
      const ContactPage(),
    ];

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            _AppHeader(selectedPage: _selectedPage, onSelect: _selectPage),
            Expanded(
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 260),
                child: KeyedSubtree(
                  key: ValueKey(_selectedPage),
                  child: pages[_selectedPage],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _AppHeader extends StatelessWidget {
  const _AppHeader({required this.selectedPage, required this.onSelect});

  final int selectedPage;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final compact = constraints.maxWidth <= 560;
          return Row(
            children: [
              Container(
                width: 42,
                height: 42,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.purple, AppColors.pink],
                  ),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: const Icon(
                  Icons.confirmation_number_rounded,
                  color: Colors.white,
                ),
              ),
              const SizedBox(width: 11),
              const Text(
                'K-Pop Ticket',
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.w800),
              ),
              const Spacer(),
              if (!compact)
                Row(
                  children: [
                    _NavButton(
                      label: 'Beranda',
                      selected: selectedPage == 0,
                      onTap: () => onSelect(0),
                    ),
                    _NavButton(
                      label: 'About',
                      selected: selectedPage == 1,
                      onTap: () => onSelect(1),
                    ),
                    _NavButton(
                      label: 'Contact',
                      selected: selectedPage == 2,
                      onTap: () => onSelect(2),
                    ),
                  ],
                )
              else
                PopupMenuButton<int>(
                  tooltip: 'Navigasi',
                  icon: const Icon(Icons.menu_rounded),
                  onSelected: onSelect,
                  itemBuilder: (context) => const [
                    PopupMenuItem(value: 0, child: Text('Beranda')),
                    PopupMenuItem(value: 1, child: Text('About')),
                    PopupMenuItem(value: 2, child: Text('Contact')),
                  ],
                ),
            ],
          );
        },
      ),
    );
  }
}

class _NavButton extends StatelessWidget {
  const _NavButton({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onTap,
      child: Text(
        label,
        style: TextStyle(
          color: selected ? AppColors.purple : AppColors.muted,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
        ),
      ),
    );
  }
}
