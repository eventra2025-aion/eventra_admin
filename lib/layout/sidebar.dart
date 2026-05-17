// =======================================================
// sidebar.dart
// FIXED VERSION — 90% White / 10% Maroon-Red Theme
// Selected page highlighted in red
// =======================================================

import 'package:flutter/material.dart';
import '../core/routes/route_names.dart';
import '../repositories/auth_repository.dart';
import 'sidebar_section.dart';

// -------------------------------------------------------
// THEME COLORS
// -------------------------------------------------------
const kSidebarBg        = Color(0xFFFAFAFA);   // 90% White background
const kAccentRed        = Color(0xFF8B1A1A);   // Maroon Red
const kAccentRedLight   = Color(0xFFB22222);   // Lighter Maroon Red (hover/icons)
const kSelectedBg       = Color(0xFF8B1A1A);   // Selected item background
const kSelectedText     = Color(0xFFFFFFFF);   // White text on selected
const kUnselectedText   = Color(0xFF3D3D3D);   // Dark grey for unselected text
const kSectionTitle     = Color(0xFF8B1A1A);   // Section titles in maroon
const kDivider          = Color(0xFFE0E0E0);   // Light divider
const kLogoText         = Color(0xFF8B1A1A);   // Logo in maroon
const kLogoutText       = Color(0xFF8B1A1A);   // Logout label in maroon
const kIconUnselected   = Color(0xFF8B1A1A);   // Icons in maroon

class Sidebar extends StatefulWidget {
  const Sidebar({super.key});

  @override
  State<Sidebar> createState() => _SidebarState();
}

class _SidebarState extends State<Sidebar> {
  String selected = 'Dashboard';

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 280,
      decoration: const BoxDecoration(
        color: kSidebarBg,
        border: Border(
          right: BorderSide(color: kDivider, width: 1.5),
        ),
        boxShadow: [
          BoxShadow(
            color: Color(0x14000000),
            blurRadius: 12,
            offset: Offset(4, 0),
          ),
        ],
      ),
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 24),
                children: [
                  // ===========================================
                  // LOGO
                  // ===========================================
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                    child: Row(
                      children: [
                        Container(
                          width: 36,
                          height: 36,
                          decoration: BoxDecoration(
                            color: kAccentRed,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.event_note_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                        ),
                        const SizedBox(width: 10),
                        const Text(
                          'EVENTRA ADMIN',
                          style: TextStyle(
                            color: kLogoText,
                            fontSize: 16,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 28),
                  const Divider(color: kDivider, height: 1),
                  const SizedBox(height: 20),

                  // ===========================================
                  // DASHBOARD
                  // ===========================================
                  SidebarSection(
                    title: 'Dashboard',
                    icon: Icons.dashboard_outlined,
                    selectedItem: selected,
                    onSelected: (value) => setState(() => selected = value),
                    items: [
                      SidebarMenuItem(
                        title: 'Overview',
                        route: RouteNames.dashboard,
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  // ===========================================
                  // CUSTOMERS
                  // ===========================================
                  SidebarSection(
                    title: 'Customers',
                    icon: Icons.people_outline,
                    selectedItem: selected,
                    onSelected: (value) => setState(() => selected = value),
                    items: [
                      SidebarMenuItem(
                        title: 'Customer List',
                        route: RouteNames.customers,
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  // ===========================================
                  // MARKETPLACE (Consolidated)
                  // ===========================================
                  SidebarSection(
                    title: 'Marketplace',
                    icon: Icons.storefront_outlined,
                    selectedItem: selected,
                    onSelected: (value) => setState(() => selected = value),
                    items: [
                      SidebarMenuItem(
                        title: 'Vendors',
                        route: RouteNames.vendors,
                      ),
                      SidebarMenuItem(
                        title: 'Categories',
                        route: RouteNames.categories,
                      ),
                      SidebarMenuItem(
                        title: 'Functions/Events',
                        route: RouteNames.functions,
                      ),
                    ],
                  ),

                  const SizedBox(height: 6),

                  // ===========================================
                  // SYSTEM
                  // ===========================================
                  SidebarSection(
                    title: 'System',
                    icon: Icons.settings_outlined,
                    selectedItem: selected,
                    onSelected: (value) => setState(() => selected = value),
                    items: [
                      SidebarMenuItem(
                        title: 'Staff & Access',
                        route: RouteNames.staffAccess,
                      ),
                    ],
                  ),
                ],
              ),
            ),

            // ===========================================
            // DIVIDER
            // ===========================================
            const Divider(color: kDivider, height: 1),

            // ===========================================
            // LOGOUT BUTTON
            // ===========================================
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 12.0),
              child: Material(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(10),
                child: InkWell(
                  borderRadius: BorderRadius.circular(10),
                  hoverColor: kAccentRed.withOpacity(0.08),
                  onTap: () async {
                    await AuthRepository().signOut();
                    if (mounted) {
                      Navigator.pushReplacementNamed(context, RouteNames.login);
                    }
                  },
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 12.0),
                    child: Row(
                      children: const [
                        Icon(Icons.logout_rounded, color: kAccentRed, size: 20),
                        SizedBox(width: 12),
                        Text(
                          'Logout',
                          style: TextStyle(
                            color: kLogoutText,
                            fontWeight: FontWeight.w700,
                            fontSize: 14,
                            letterSpacing: 0.3,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}