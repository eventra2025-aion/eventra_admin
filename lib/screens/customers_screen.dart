import 'package:flutter/material.dart';import '../../core/routes/route_names.dart'; // Ensure this is imported
import '../../layout/admin_shell.dart';
import '../../models/customer_model.dart';
import '../../repositories/customer_repository.dart';

class CustomersScreen extends StatelessWidget {
  const CustomersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AdminShell(
      // Use the RouteName constant for consistency
      currentRoute: RouteNames.customers,
      child: _CustomersScreenContent(),
    );
  }
}

class _CustomersScreenContent extends StatefulWidget {
  const _CustomersScreenContent();

  @override
  State<_CustomersScreenContent> createState() => _CustomersScreenContentState();
}

class _CustomersScreenContentState extends State<_CustomersScreenContent> {
  final CustomerRepository repository = CustomerRepository();
  List<CustomerModel> customers = [];
  bool loading = true;
  String error = '';

  @override
  void initState() {
    super.initState();
    loadCustomers();
  }

  Future<void> loadCustomers() async {
    if (!mounted) return;
    setState(() {
      loading = true;
      error = '';
    });

    try {
      final data = await repository.getCustomers();
      if (mounted) {
        setState(() {
          customers = data;
          loading = false;
        });
      }
    } catch (e) {
      if (mounted) {
        setState(() {
          error = e.toString();
          loading = false;
        });
      }
    }
  }

  Color _statusColor(String? status) {
    switch (status?.toLowerCase()) {
      case 'active': return Colors.green;
      case 'inactive': return Colors.orange;
      case 'blocked': return Colors.red;
      default: return Colors.grey;
    }
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // HEADER
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Customers', style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text('Manage platform customers (Excluding Staff)', style: TextStyle(color: Colors.grey)),
                ],
              ),
              ElevatedButton.icon(
                onPressed: loadCustomers,
                icon: const Icon(Icons.refresh),
                label: const Text('Refresh List'),
              ),
            ],
          ),
          const SizedBox(height: 24),

          // TABLE BODY
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: const Color(0xFFE5E7EB)),
              ),
              child: loading
                  ? const Center(child: CircularProgressIndicator())
                  : error.isNotEmpty
                  ? Center(child: Text(error, style: const TextStyle(color: Colors.red)))
                  : customers.isEmpty
                  ? const Center(child: Text('No customers found'))
                  : _buildCustomerTable(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCustomerTable() {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: SingleChildScrollView(
        child: DataTable(
          headingRowColor: WidgetStateProperty.all(const Color(0xFFF9FAFB)),
          columns: const [
            DataColumn(label: Text('CUSTOMER')),
            DataColumn(label: Text('TYPE')),
            DataColumn(label: Text('LOYALTY')),
            DataColumn(label: Text('BOOKINGS')),
            DataColumn(label: Text('SPENT')),
            DataColumn(label: Text('PREMIUM')),
            DataColumn(label: Text('STATUS')),
          ],
          rows: customers.map((customer) {
            return DataRow(
              cells: [
                DataCell(Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(customer.fullName, style: const TextStyle(fontWeight: FontWeight.bold)),
                    Text(customer.email, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                  ],
                )),
                DataCell(Text(customer.customerType?.toUpperCase() ?? 'REGULAR')),
                DataCell(Text(customer.loyaltyLevel?.toUpperCase() ?? 'BRONZE')),
                DataCell(Text(customer.totalBookings.toString())),
                DataCell(Text('₹${customer.totalSpent.toStringAsFixed(0)}')),
                DataCell(Icon(
                  customer.isPremium ? Icons.workspace_premium : Icons.close,
                  color: customer.isPremium ? Colors.amber : Colors.grey.shade300,
                  size: 18,
                )),
                DataCell(_buildStatusChip(customer.status)),
              ],
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildStatusChip(String? status) {
    final color = _statusColor(status);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: color.withOpacity(0.2)),
      ),
      child: Text(
        status?.toUpperCase() ?? 'ACTIVE',
        style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold),
      ),
    );
  }
}