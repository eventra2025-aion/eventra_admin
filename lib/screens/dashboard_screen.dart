import 'package:flutter/material.dart';

import '../core/routes/route_names.dart';
import '../layout/admin_shell.dart';
import '../shared/widgets/activity_tile.dart';
import '../shared/widgets/app_action_card.dart';
import '../shared/widgets/app_booking_card.dart';
import '../shared/widgets/app_chart.dart';
import '../shared/widgets/app_customer_card.dart';
import '../shared/widgets/app_grid.dart';
import '../shared/widgets/app_header.dart';
import '../shared/widgets/app_metrics_card.dart';
import '../shared/widgets/app_section_card.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return AdminShell(
      currentRoute: RouteNames.dashboard,
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // =================================================
              // HEADER
              // =================================================
              const AppHeader(
                title: 'Dashboard',
                subtitle:
                'Monitor platform analytics, bookings, customers, revenue and live operations.',
              ),

              const SizedBox(height: 30),

              // =================================================
              // METRICS
              // =================================================
              const AppGrid(
                children: [
                  AppMetricsCard(
                    title: 'Total Revenue',
                    value: '₹12.4L',
                    growth: '+18.4%',
                    icon: Icons.currency_rupee,
                  ),
                  AppMetricsCard(
                    title: 'Bookings',
                    value: '2,840',
                    growth: '+12.2%',
                    icon: Icons.calendar_month,
                  ),
                  AppMetricsCard(
                    title: 'Customers',
                    value: '8,420',
                    growth: '+9.8%',
                    icon: Icons.people_outline,
                  ),
                  AppMetricsCard(
                    title: 'Vendors',
                    value: '482',
                    growth: '+6.1%',
                    icon: Icons.storefront_outlined,
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // =================================================
              // CHARTS
              // =================================================
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 2,
                    child: AppChart(
                      title: 'Revenue Analytics',
                      child: Container(
                        alignment: Alignment.center,
                        child: const Text(
                          'Revenue Chart Area',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 24),
                  Expanded(
                    child: AppChart(
                      title: 'Bookings Overview',
                      child: Container(
                        alignment: Alignment.center,
                        child: const Text(
                          'Bookings Chart',
                          style: TextStyle(color: Colors.grey),
                        ),
                      ),
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // =================================================
              // QUICK ACTIONS
              // =================================================
              const Text(
                'Quick Actions',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              AppGrid(
                crossAxisCount: 4,
                children: [
                  AppActionCard(
                    title: 'Create Booking',
                    icon: Icons.add_box_outlined,
                    onTap: () {},
                  ),
                  AppActionCard(
                    title: 'Manage Customers',
                    icon: Icons.people_outline,
                    onTap: () {
                      Navigator.pushNamed(context, RouteNames.customers);
                    },
                  ),
                  AppActionCard(
                    title: 'Vendor Approvals',
                    icon: Icons.verified_outlined,
                    onTap: () {
                      Navigator.pushNamed(context, RouteNames.vendors);
                    },
                  ),
                  AppActionCard(
                    title: 'Revenue Reports',
                    icon: Icons.bar_chart,
                    onTap: () {},
                  ),
                ],
              ),

              const SizedBox(height: 30),

              // =================================================
              // MAIN SECTION
              // =================================================
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // LEFT SIDE
                  Expanded(
                    flex: 2,
                    child: Column(
                      children: [
                        const AppSectionCard(
                          title: 'Recent Customers',
                          child: Column(
                            children: [
                              AppCustomerCard(
                                name: 'Riyash K',
                                customerType: 'Premium Customer',
                                location: 'Chennai',
                                phone: '+91 XXXXX XXXXX',
                                bookings: '12 Bookings',
                                status: 'Active',
                                verified: true,
                              ),
                              AppCustomerCard(
                                name: 'Arjun S',
                                customerType: 'Business Customer',
                                location: 'Coimbatore',
                                phone: '+91 XXXXX XXXXX',
                                bookings: '8 Bookings',
                                status: 'Active',
                              ),
                              AppCustomerCard(
                                name: 'Dharani',
                                customerType: 'Premium Customer',
                                location: 'Madurai',
                                phone: '+91 XXXXX XXXXX',
                                bookings: '15 Bookings',
                                status: 'Blocked',
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),
                        const AppSectionCard(
                          title: 'Recent Bookings',
                          child: Column(
                            children: [
                              AppBookingCard(
                                bookingId: 'BK-10482',
                                customerName: 'Riyash K',
                                event: 'Wedding Event',
                                status: 'Active',
                                amount: '₹42,000',
                              ),
                              SizedBox(height: 16),
                              AppBookingCard(
                                bookingId: 'BK-20482',
                                customerName: 'Arjun S',
                                event: 'Birthday Event',
                                status: 'Pending',
                                amount: '₹18,000',
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(width: 24),

                  // RIGHT SIDE
                  Expanded(
                    child: Column(
                      children: [
                        const AppSectionCard(
                          title: 'Live Activities',
                          child: Column(
                            children: [
                              ActivityTile(
                                title: 'New customer registered',
                                subtitle: 'Riyash K joined EVENTRA',
                                time: '2m ago',
                              ),
                              ActivityTile(
                                title: 'Premium membership activated',
                                subtitle: 'Arjun upgraded account',
                                time: '12m ago',
                              ),
                              ActivityTile(
                                title: 'Vendor approved',
                                subtitle: 'Wedding Studio verified',
                                time: '24m ago',
                              ),
                              ActivityTile(
                                title: 'Booking confirmed',
                                subtitle: 'Wedding package confirmed',
                                time: '40m ago',
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(height: 24),

                        AppSectionCard(
                          title: 'System Status',
                          child: Column(
                            children: [
                              _buildStatusRow(Icons.check_circle, 'Database Running', Colors.green),
                              const SizedBox(height: 16),
                              _buildStatusRow(Icons.check_circle, 'Realtime Active', Colors.green),
                              const SizedBox(height: 16),
                              _buildStatusRow(Icons.check_circle, 'Storage Healthy', Colors.green),
                              const SizedBox(height: 16),
                              _buildStatusRow(Icons.warning_amber, '2 Pending Approvals', Colors.orange),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  // Helper method for the fixed System Status section to prevent layout crash
  Widget _buildStatusRow(IconData icon, String label, Color color) {
    return Row(
      children: [
        Icon(icon, color: color, size: 20),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF374151),
            ),
            overflow: TextOverflow.ellipsis,
          ),
        ),
      ],
    );
  }
}
