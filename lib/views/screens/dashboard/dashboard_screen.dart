import 'package:flutter/material.dart';
import 'package:loop/controllers/dashboard_controller.dart';
import 'package:loop/core/themes/color_palette.dart';
import 'package:provider/provider.dart';

class DashboardScreen extends StatefulWidget {
  const DashboardScreen({super.key});

  @override
  State<DashboardScreen> createState() => _DashboardScreenState();
}

class _DashboardScreenState extends State<DashboardScreen> {
  @override
  Widget build(BuildContext context) {
    return Consumer<DashboardProvider>(
      builder: (context, dashboardProvider, child) => Scaffold(
        body: IndexedStack(
          index: dashboardProvider.currentIndex,
          children: dashboardProvider.pages,
        ),
        bottomNavigationBar: AnimatedNavigationBar(
          currentIndex: dashboardProvider.currentIndex,
          onItemSelected: dashboardProvider.setTab,
        ),
      ),
    );
  }
}

class AnimatedNavigationBar extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onItemSelected;

  static const List<_NavItem> _items = [
    _NavItem('Home', Icons.home_rounded),
    _NavItem('Redeem', Icons.card_giftcard_rounded),
    _NavItem('Scan', Icons.qr_code_scanner_rounded),
    _NavItem('Search', Icons.search_rounded),
    _NavItem('Profile', Icons.person_rounded),
  ];

  const AnimatedNavigationBar({
    super.key,
    required this.currentIndex,
    required this.onItemSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 400),
        height: 72.0,
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.08),
              blurRadius: 18,
              offset: const Offset(0, -4),
            ),
          ],
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(currentIndex == 0 ? 0.0 : 20.0),
            topRight: Radius.circular(
              currentIndex == _items.length - 1 ? 0.0 : 20.0,
            ),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceEvenly,
          children: [
            for (int i = 0; i < _items.length; i++)
              _NavItemButton(
                data: _items[i],
                selected: i == currentIndex,
                onTap: () => onItemSelected(i),
              ),
          ],
        ),
      ),
    );
  }
}

class _NavItemButton extends StatelessWidget {
  final _NavItem data;
  final bool selected;
  final VoidCallback onTap;

  const _NavItemButton({
    required this.data,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    const Color activeColor = ColorPalette.primary;
    final Color inactiveColor = Colors.black.withValues(alpha: 0.6);

    return SizedBox(
      width: 72,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Stack(
          alignment: Alignment.center,
          children: [
            Align(
              alignment: Alignment.topCenter,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 500),
                curve: Curves.easeOutCubic,
                height: selected ? 60.0 : 0.0,
                width: selected ? 54.0 : 0.0,
                child: selected
                    ? CustomPaint(
                        painter: _ButtonNotch(
                          fillColor: ColorPalette.ternary,
                          holeColor: activeColor,
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
            ),
            Align(
              alignment: Alignment.center,
              child: Icon(
                data.icon,
                color: selected ? activeColor : inactiveColor,
                size: selected ? 28 : 24,
              ),
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 6),
                child: AnimatedDefaultTextStyle(
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOut,
                  style: TextStyle(
                    color: selected ? activeColor : inactiveColor,
                    fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
                    fontSize: selected ? 13 : 12,
                  ),
                  child: Text(data.label),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _ButtonNotch extends CustomPainter {
  final Color fillColor;
  final Color holeColor;

  _ButtonNotch({required this.fillColor, required this.holeColor});

  @override
  void paint(Canvas canvas, Size size) {
    final Offset dotPoint = Offset(size.width / 2, 2);

    final Paint paintBase = Paint()
      ..color = fillColor
      ..style = PaintingStyle.fill;
    final Paint paintHole = Paint()
      ..color = holeColor
      ..style = PaintingStyle.fill;

    final Path path = Path();
    path.moveTo(0, 0);
    path.quadraticBezierTo(7.5, 0, 12, 5);
    path.quadraticBezierTo(size.width / 2, size.height / 2, size.width - 12, 5);
    path.quadraticBezierTo(size.width - 7.5, 0, size.width, 0);
    path.close();

    canvas.drawPath(path, paintBase);
    canvas.drawCircle(dotPoint, 6, paintHole);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class _NavItem {
  final String label;
  final IconData icon;

  const _NavItem(this.label, this.icon);
}
