import 'package:flutter/material.dart';

import '../models/nav_item.dart';
import 'app_footer.dart';

class AppShell extends StatefulWidget {
  const AppShell({
    required this.navItems,
    required this.pages,
    super.key,
  });

  final List<NavItem> navItems;
  final List<Widget> pages;

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _current = 0;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final bool mobile = constraints.maxWidth < 1024;
        return Scaffold(
          appBar: AppBar(
            title: const Row(
              children: <Widget>[
                _BrandMark(),
                SizedBox(width: 10),
                Text('ONPE Flutter'),
              ],
            ),
            actions: <Widget>[
              FilledButton.tonal(
                onPressed: () {},
                child: const Text('Portal ciudadano'),
              ),
              const SizedBox(width: 12),
            ],
          ),
          drawer: mobile ? _buildDrawer() : null,
          body: Row(
            children: <Widget>[
              if (!mobile) _buildRail(),
              Expanded(
                child: Column(
                  children: <Widget>[
                    Expanded(
                      child: IndexedStack(
                        index: _current,
                        children: widget.pages,
                      ),
                    ),
                    const AppFooter(),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _buildDrawer() {
    return Drawer(
      child: SafeArea(
        child: ListView.builder(
          itemCount: widget.navItems.length,
          itemBuilder: (BuildContext context, int index) {
            final NavItem item = widget.navItems[index];
            return ListTile(
              selected: index == _current,
              leading: Icon(item.icon),
              title: Text(item.label),
              onTap: () {
                setState(() => _current = index);
                Navigator.pop(context);
              },
            );
          },
        ),
      ),
    );
  }

  Widget _buildRail() {
    return Container(
      width: 230,
      color: Colors.white,
      child: NavigationRail(
        selectedIndex: _current,
        labelType: NavigationRailLabelType.all,
        onDestinationSelected: (int value) {
          setState(() => _current = value);
        },
        leading: const Padding(
          padding: EdgeInsets.only(top: 10),
          child: CircleAvatar(
            radius: 24,
            backgroundColor: Color(0xFFDDE8FF),
            child: Icon(Icons.how_to_vote, color: Color(0xFF0A2A62)),
          ),
        ),
        destinations: widget.navItems
            .map(
              (NavItem item) => NavigationRailDestination(
                icon: Icon(item.icon),
                label: Text(item.label),
              ),
            )
            .toList(),
      ),
    );
  }
}

class _BrandMark extends StatelessWidget {
  const _BrandMark();

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 26,
      height: 26,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(6),
        gradient: const LinearGradient(
          colors: <Color>[
            Color(0xFFE62230),
            Color(0xFF0A2A62),
          ],
        ),
      ),
    );
  }
}
