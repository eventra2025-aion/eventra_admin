// =======================================================
// topbar.dart
// =======================================================

import 'package:flutter/material.dart';

class Topbar extends StatefulWidget {
  final VoidCallback onMenuPressed;
  final bool isSidebarExpanded;

  const Topbar({
    super.key,
    required this.onMenuPressed,
    required this.isSidebarExpanded,
  });

  @override
  State<Topbar> createState() => _TopbarState();
}

class _TopbarState extends State<Topbar> {
  bool _searchFocused = false;
  final FocusNode _focusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    _focusNode.addListener(() {
      setState(() => _searchFocused = _focusNode.hasFocus);
    });
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 68,
      padding: const EdgeInsets.symmetric(horizontal: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 16,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          // ── menu toggle ───────────────────────────────
          _MenuButton(
            isExpanded: widget.isSidebarExpanded,
            onPressed: widget.onMenuPressed,
          ),

          const SizedBox(width: 16),

          // ── search bar ────────────────────────────────
          Expanded(
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 42,
              decoration: BoxDecoration(
                color: _searchFocused
                    ? const Color(0xFFEEF2FF)
                    : const Color(0xFFF5F7FB),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _searchFocused
                      ? const Color(0xFF6366F1).withOpacity(0.5)
                      : Colors.transparent,
                  width: 1.5,
                ),
              ),
              child: TextField(
                focusNode: _focusNode,
                style: const TextStyle(
                  fontSize: 13.5,
                  color: Color(0xFF1E293B),
                ),
                decoration: InputDecoration(
                  hintText: 'Search customers, bookings, vendors...',
                  hintStyle: TextStyle(
                    fontSize: 13,
                    color: Colors.grey.shade400,
                  ),
                  prefixIcon: Icon(
                    Icons.search_rounded,
                    size: 19,
                    color: _searchFocused
                        ? const Color(0xFF6366F1)
                        : Colors.grey.shade400,
                  ),
                  suffixIcon: _searchFocused
                      ? Padding(
                          padding: const EdgeInsets.only(right: 10),
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 7,
                              vertical: 3,
                            ),
                            decoration: BoxDecoration(
                              color: Colors.grey.shade200,
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: Text(
                              '⌘K',
                              style: TextStyle(
                                fontSize: 11,
                                color: Colors.grey.shade500,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        )
                      : null,
                  border: InputBorder.none,
                  contentPadding: const EdgeInsets.symmetric(vertical: 12),
                ),
              ),
            ),
          ),

          const SizedBox(width: 12),

          // ── action icons ──────────────────────────────
          _TopbarIconButton(
            icon: Icons.notifications_outlined,
            badgeCount: 5,
            onPressed: () {},
          ),
          const SizedBox(width: 4),
          _TopbarIconButton(
            icon: Icons.help_outline_rounded,
            onPressed: () {},
          ),
          const SizedBox(width: 8),

          // ── divider ───────────────────────────────────
          Container(
            width: 1,
            height: 28,
            color: Colors.grey.shade200,
            margin: const EdgeInsets.symmetric(horizontal: 8),
          ),

          // ── avatar ────────────────────────────────────
          _AvatarButton(),
        ],
      ),
    );
  }
}

// ── menu toggle button ───────────────────────────────
class _MenuButton extends StatefulWidget {
  final bool isExpanded;
  final VoidCallback onPressed;

  const _MenuButton({
    required this.isExpanded,
    required this.onPressed,
  });

  @override
  State<_MenuButton> createState() => _MenuButtonState();
}

class _MenuButtonState extends State<_MenuButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: _hovered
                ? const Color(0xFFF1F5F9)
                : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Center(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 200),
              transitionBuilder: (child, anim) => ScaleTransition(
                scale: anim,
                child: child,
              ),
              child: Icon(
                widget.isExpanded
                    ? Icons.menu_open_rounded
                    : Icons.menu_rounded,
                key: ValueKey(widget.isExpanded),
                size: 22,
                color: const Color(0xFF475569),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ── icon button with optional badge ─────────────────
class _TopbarIconButton extends StatefulWidget {
  final IconData icon;
  final int? badgeCount;
  final VoidCallback onPressed;

  const _TopbarIconButton({
    required this.icon,
    this.badgeCount,
    required this.onPressed,
  });

  @override
  State<_TopbarIconButton> createState() => _TopbarIconButtonState();
}

class _TopbarIconButtonState extends State<_TopbarIconButton> {
  bool _hovered = false;

  @override
  Widget build(BuildContext context) {
    return MouseRegion(
      onEnter: (_) => setState(() => _hovered = true),
      onExit: (_) => setState(() => _hovered = false),
      child: GestureDetector(
        onTap: widget.onPressed,
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 160),
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: _hovered ? const Color(0xFFF1F5F9) : Colors.transparent,
            borderRadius: BorderRadius.circular(10),
          ),
          child: Stack(
            clipBehavior: Clip.none,
            children: [
              Center(
                child: Icon(
                  widget.icon,
                  size: 21,
                  color: _hovered
                      ? const Color(0xFF4F46E5)
                      : const Color(0xFF64748B),
                ),
              ),
              if (widget.badgeCount != null && widget.badgeCount! > 0)
                Positioned(
                  top: 6,
                  right: 6,
                  child: Container(
                    width: 16,
                    height: 16,
                    decoration: const BoxDecoration(
                      color: Color(0xFFEF4444),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        widget.badgeCount! > 9
                            ? '9+'
                            : '${widget.badgeCount}',
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ── avatar with dropdown ─────────────────────────────
class _AvatarButton extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<String>(
      offset: const Offset(0, 48),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
      ),
      elevation: 8,
      itemBuilder: (_) => [
        _menuItem(Icons.person_outline, 'Profile'),
        _menuItem(Icons.settings_outlined, 'Settings'),
        _menuItem(Icons.help_outline, 'Help'),
        const PopupMenuDivider(),
        _menuItem(Icons.logout_rounded, 'Logout', danger: true),
      ],
      child: Row(
        children: [
          Container(
            width: 36,
            height: 36,
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [Color(0xFF6366F1), Color(0xFF8B5CF6)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(10),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF6366F1).withOpacity(0.35),
                  blurRadius: 8,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: const Center(
              child: Text(
                'A',
                style: TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.w800,
                  fontSize: 15,
                ),
              ),
            ),
          ),
          const SizedBox(width: 8),
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Admin',
                style: TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                  color: Color(0xFF1E293B),
                ),
              ),
              Text(
                'Super Admin',
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade500,
                ),
              ),
            ],
          ),
          const SizedBox(width: 6),
          Icon(
            Icons.keyboard_arrow_down_rounded,
            size: 17,
            color: Colors.grey.shade400,
          ),
        ],
      ),
    );
  }

  PopupMenuItem<String> _menuItem(
    IconData icon,
    String text, {
    bool danger = false,
  }) {
    return PopupMenuItem(
      value: text,
      child: Row(
        children: [
          Icon(
            icon,
            size: 17,
            color: danger ? Colors.red : const Color(0xFF64748B),
          ),
          const SizedBox(width: 10),
          Text(
            text,
            style: TextStyle(
              fontSize: 13,
              color: danger ? Colors.red : const Color(0xFF1E293B),
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}
