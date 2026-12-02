import 'package:flutter/material.dart';
import '../models/menu_model.dart';
import '../services/api_service.dart';
import 'dashboard_screen.dart';
import 'login_screen.dart';
import 'placeholder_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  List<MenuSection> _menu = [];
  bool _loading = true;
  String? _error;
  String _currentTitle = 'Dashboard';
  String _currentKey = 'dashboard';
  Map<String, dynamic>? _admin;

  @override
  void initState() {
    super.initState();
    _loadData();
  }

  Future<void> _loadData() async {
    setState(() {
      _loading = true;
      _error = null;
    });

    _admin = await ApiService.getAdmin();
    final result = await ApiService.getMenu();

    if (result['logout'] == true) {
      if (!mounted) return;
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (_) => const LoginScreen()),
      );
      return;
    }

    if (result['success'] == true) {
      final list = (result['data']['menu'] as List? ?? [])
          .map((e) => MenuSection.fromJson(e))
          .toList();
      setState(() {
        _menu = list;
        _loading = false;
      });
    } else {
      setState(() {
        _error = result['message'] ?? 'Failed to load menu';
        _loading = false;
      });
    }
  }

  void _onMenuTap(MenuItem item) {
    setState(() {
      _currentKey = item.key;
      _currentTitle = item.label;
    });
    Navigator.pop(context); // close drawer
  }

  Future<void> _logout() async {
    await ApiService.logout();
    if (!mounted) return;
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (_) => const LoginScreen()),
    );
  }

  Widget _buildBody() {
    if (_currentKey == 'dashboard') {
      return const DashboardScreen();
    }
    // Baaki screens abhi placeholder
    return PlaceholderScreen(title: _currentTitle, menuKey: _currentKey);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0f172a),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1e293b),
        title: Text(_currentTitle),
        actions: [
          if (_admin != null)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Center(
                child: Text(
                  _admin!['name'] ?? _admin!['username'] ?? 'Admin',
                  style: const TextStyle(color: Color(0xFF94a3b8), fontSize: 13),
                ),
              ),
            ),
          IconButton(
            icon: const Icon(Icons.logout),
            onPressed: _logout,
            tooltip: 'Logout',
          ),
        ],
      ),
      drawer: Drawer(
        backgroundColor: const Color(0xFF1e293b),
        child: _loading
            ? const Center(child: CircularProgressIndicator())
            : _error != null
                ? Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(_error!, style: const TextStyle(color: Colors.red)),
                        const SizedBox(height: 12),
                        ElevatedButton(
                          onPressed: _loadData,
                          child: const Text('Retry'),
                        ),
                      ],
                    ),
                  )
                : ListView(
                    padding: EdgeInsets.zero,
                    children: [
                      DrawerHeader(
                        decoration: const BoxDecoration(
                          color: Color(0xFF0f172a),
                          border: Border(
                            bottom: BorderSide(color: Color(0xFF334155)),
                          ),
                        ),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            const Icon(Icons.shield, color: Color(0xFF3b82f6), size: 36),
                            const SizedBox(height: 10),
                            const Text(
                              'Game Admin Panel',
                              style: TextStyle(
                                color: Color(0xFF3b82f6),
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            if (_admin != null)
                              Text(
                                _admin!['username'] ?? '',
                                style: const TextStyle(color: Color(0xFF94a3b8), fontSize: 13),
                              ),
                          ],
                        ),
                      ),
                      ..._menu.map((section) {
                        return Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Padding(
                              padding: const EdgeInsets.fromLTRB(16, 16, 16, 6),
                              child: Text(
                                section.section.toUpperCase(),
                                style: const TextStyle(
                                  color: Color(0xFF64748b),
                                  fontSize: 11,
                                  letterSpacing: 1.1,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                            ...section.items.map((item) {
                              final selected = item.key == _currentKey;
                              return ListTile(
                                leading: Icon(
                                  _iconFromFa(item.icon),
                                  color: selected
                                      ? const Color(0xFF3b82f6)
                                      : const Color(0xFF94a3b8),
                                  size: 20,
                                ),
                                title: Text(
                                  item.label,
                                  style: TextStyle(
                                    color: selected
                                        ? const Color(0xFF3b82f6)
                                        : const Color(0xFFe2e8f0),
                                    fontSize: 14,
                                    fontWeight: selected ? FontWeight.w600 : FontWeight.normal,
                                  ),
                                ),
                                selected: selected,
                                selectedTileColor: const Color(0xFF3b82f6).withOpacity(0.1),
                                onTap: () => _onMenuTap(item),
                              );
                            }),
                          ],
                        );
                      }),
                      const SizedBox(height: 24),
                    ],
                  ),
      ),
      body: _buildBody(),
    );
  }

  // Simple FontAwesome-ish mapping
  IconData _iconFromFa(String fa) {
    final map = {
      'fa-home': Icons.home,
      'fa-users': Icons.people,
      'fa-user-shield': Icons.admin_panel_settings,
      'fa-wallet': Icons.account_balance_wallet,
      'fa-gamepad': Icons.sports_esports,
      'fa-chart-bar': Icons.bar_chart,
      'fa-bell': Icons.notifications,
      'fa-cog': Icons.settings,
      'fa-lock': Icons.lock,
      'fa-sign-in-alt': Icons.login,
      'fa-shield-alt': Icons.security,
      'fa-key': Icons.vpn_key,
      'fa-gift': Icons.card_giftcard,
      'fa-crown': Icons.workspace_premium,
      'fa-image': Icons.image,
      'fa-arrow-down': Icons.arrow_downward,
      'fa-arrow-up': Icons.arrow_upward,
      'fa-dice': Icons.casino,
      'fa-tools': Icons.build,
      'fa-history': Icons.history,
      'fa-laptop': Icons.laptop,
      'fa-user-tag': Icons.badge,
      'fa-id-card': Icons.badge_outlined,
      'fa-gavel': Icons.gavel,
      'fa-balance-scale': Icons.balance,
      'fa-ban': Icons.block,
      'fa-sticky-note': Icons.note,
      'fa-plus-circle': Icons.add_circle,
      'fa-toggle-on': Icons.toggle_on,
      'fa-broadcast-tower': Icons.cell_tower,
      'fa-play-circle': Icons.play_circle,
      'fa-clock': Icons.access_time,
      'fa-tasks': Icons.task,
      'fa-check-double': Icons.done_all,
      'fa-chart-pie': Icons.pie_chart,
      'fa-exchange-alt': Icons.swap_horiz,
      'fa-edit': Icons.edit,
      'fa-list': Icons.list,
      'fa-exclamation-triangle': Icons.warning,
      'fa-credit-card': Icons.credit_card,
      'fa-download': Icons.download,
      'fa-upload': Icons.upload,
      'fa-clipboard-check': Icons.fact_check,
      'fa-sliders-h': Icons.tune,
      'fa-hand-holding-usd': Icons.attach_money,
      'fa-undo': Icons.undo,
      'fa-medal': Icons.military_tech,
      'fa-calendar-day': Icons.today,
      'fa-calendar-week': Icons.date_range,
      'fa-calendar-alt': Icons.calendar_month,
      'fa-dollar-sign': Icons.attach_money,
      'fa-file-export': Icons.file_download,
      'fa-envelope': Icons.email,
      'fa-bullhorn': Icons.campaign,
      'fa-volume-up': Icons.volume_up,
      'fa-film': Icons.movie,
      'fa-icons': Icons.apps,
      'fa-code': Icons.code,
      'fa-network-wired': Icons.lan,
      'fa-tachometer-alt': Icons.speed,
      'fa-user-clock': Icons.manage_accounts,
      'fa-database': Icons.storage,
      'fa-exclamation-circle': Icons.error,
    };
    return map[fa] ?? Icons.circle;
  }
}
