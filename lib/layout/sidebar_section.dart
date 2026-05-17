// =======================================================
// sidebar_section.dart
// White background / Maroon-Red accent theme
// Selected item = solid red bg + white text
// =======================================================

import 'package:flutter/material.dart';

// -------------------------------------------------------
// COLORS (keep in sync with sidebar.dart)
// -------------------------------------------------------
const _kAccentRed       = Color(0xFF8B1A1A);
const _kSelectedBg      = Color(0xFF8B1A1A);
const _kSelectedText    = Color(0xFFFFFFFF);
const _kUnselectedText  = Color(0xFF3D3D3D);
const _kSectionTitle    = Color(0xFF8B1A1A);
const _kHoverBg         = Color(0x148B1A1A); // 8% maroon

// -------------------------------------------------------
// DATA MODEL
// -------------------------------------------------------
class SidebarMenuItem {
  final String title;
  final String route;
  const SidebarMenuItem({required this.title, required this.route});
}

// -------------------------------------------------------
// SECTION WIDGET
// -------------------------------------------------------
class SidebarSection extends StatefulWidget {
  final String title;
  final IconData icon;
  final List<SidebarMenuItem> items;
  final String selectedItem;
  final ValueChanged<String> onSelected;

  const SidebarSection({
    super.key,
    required this.title,
    required this.icon,
    required this.items,
    required this.selectedItem,
    required this.onSelected,
  });

  @override
  State<SidebarSection> createState() => _SidebarSectionState();
}

class _SidebarSectionState extends State<SidebarSection>
    with SingleTickerProviderStateMixin {
  late bool _isExpanded;
  late AnimationController _controller;
  late Animation<double> _expandAnim;

  @override
  void initState() {
    super.initState();
    // Auto-expand if this section contains the selected item
    _isExpanded = widget.items.any((i) => i.title == widget.selectedItem);

    _controller = AnimationController(
      duration: const Duration(milliseconds: 220),
      vsync: this,
      value: _isExpanded ? 1.0 : 0.0,
    );
    _expandAnim = CurvedAnimation(
      parent: _controller,
      curve: Curves.easeInOut,
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _isExpanded = !_isExpanded;
      _isExpanded ? _controller.forward() : _controller.reverse();
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool sectionActive =
    widget.items.any((i) => i.title == widget.selectedItem);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // ─── Section Header ───────────────────────────
        Material(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          child: InkWell(
            borderRadius: BorderRadius.circular(10),
            hoverColor: _kHoverBg,
            onTap: _toggle,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              child: Row(
                children: [
                  Icon(
                    widget.icon,
                    size: 20,
                    color: sectionActive ? _kAccentRed : _kAccentRed.withOpacity(0.7),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      widget.title,
                      style: TextStyle(
                        color: _kSectionTitle,
                        fontSize: 13,
                        fontWeight: sectionActive
                            ? FontWeight.w800
                            : FontWeight.w600,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                  AnimatedRotation(
                    turns: _isExpanded ? 0.25 : 0.0,
                    duration: const Duration(milliseconds: 220),
                    child: Icon(
                      Icons.chevron_right_rounded,
                      size: 18,
                      color: _kAccentRed.withOpacity(0.7),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),

        // ─── Menu Items (collapsible) ─────────────────
        SizeTransition(
          sizeFactor: _expandAnim,
          axisAlignment: -1,
          child: Padding(
            padding: const EdgeInsets.only(left: 16, top: 2, bottom: 4),
            child: Column(
              children: widget.items.map((item) {
                final bool isSelected = widget.selectedItem == item.title;
                return _SidebarItem(
                  item: item,
                  isSelected: isSelected,
                  onTap: () {
                    widget.onSelected(item.title);
                    Navigator.pushNamed(context, item.route);
                  },
                );
              }).toList(),
            ),
          ),
        ),
      ],
    );
  }
}

// -------------------------------------------------------
// INDIVIDUAL ITEM
// -------------------------------------------------------
class _SidebarItem extends StatelessWidget {
  final SidebarMenuItem item;
  final bool isSelected;
  final VoidCallback onTap;

  const _SidebarItem({
    required this.item,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 3),
      child: Material(
        color: isSelected ? _kSelectedBg : Colors.transparent,
        borderRadius: BorderRadius.circular(8),
        child: InkWell(
          borderRadius: BorderRadius.circular(8),
          hoverColor: isSelected ? Colors.transparent : _kHoverBg,
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            child: Row(
              children: [
                // Left accent bar for selected state
                AnimatedContainer(
                  duration: const Duration(milliseconds: 200),
                  width: 3,
                  height: 14,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? Colors.white.withOpacity(0.8)
                        : Colors.transparent,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    item.title,
                    style: TextStyle(
                      color: isSelected ? _kSelectedText : _kUnselectedText,
                      fontSize: 13.5,
                      fontWeight:
                      isSelected ? FontWeight.w700 : FontWeight.w500,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
                if (isSelected)
                  Container(
                    width: 6,
                    height: 6,
                    decoration: const BoxDecoration(
                      color: Colors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}