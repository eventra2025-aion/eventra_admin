// =======================================================
// vendor_list_screen.dart
// WITH ADMIN SHELL
// =======================================================

import 'package:flutter/material.dart';

import '../layout/admin_shell.dart';

import '../models/vendor_model.dart';

import '../repositories/vendor_repository.dart';

class VendorListScreen extends StatelessWidget {
  const VendorListScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const AdminShell(
      currentRoute: '/vendors',
      child: _VendorListContent(),
    );
  }
}

// =======================================================
// CONTENT
// =======================================================

class _VendorListContent
    extends StatefulWidget {
  const _VendorListContent();

  @override
  State<_VendorListContent>
  createState() =>
      _VendorListContentState();
}

class _VendorListContentState
    extends State<_VendorListContent> {
  final VendorRepository _repository =
  VendorRepository();

  bool _isLoading = true;

  List<Vendor> _vendors = [];

  @override
  void initState() {
    super.initState();

    _loadVendors();
  }

  // =====================================================
  // LOAD
  // =====================================================

  Future<void> _loadVendors() async {
    try {
      setState(() {
        _isLoading = true;
      });

      final data =
      await _repository
          .getAllVendors();

      if (!mounted) return;

      setState(() {
        _vendors = data;
        _isLoading = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text('$e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // =====================================================
  // STATUS CHIP
  // =====================================================

  Color _statusColor(String? status) {
    switch (status) {
      case 'active':
        return Colors.green;

      case 'inactive':
        return Colors.orange;

      case 'suspended':
        return Colors.red;

      default:
        return Colors.grey;
    }
  }

  // =====================================================
  // UI
  // =====================================================

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding:
      const EdgeInsets.all(32),

      child: Column(
        crossAxisAlignment:
        CrossAxisAlignment.start,

        children: [
          // ===============================================
          // HEADER
          // ===============================================

          Row(
            mainAxisAlignment:
            MainAxisAlignment
                .spaceBetween,

            children: [
              const Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,

                children: [
                  Text(
                    'Vendor Management',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 4),

                  Text(
                    'Manage all marketplace vendors',
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),

              ElevatedButton.icon(
                onPressed: _loadVendors,

                icon: const Icon(
                  Icons.refresh,
                ),

                label: const Text(
                  'Refresh',
                ),
              ),
            ],
          ),

          const SizedBox(height: 24),

          // ===============================================
          // TABLE
          // ===============================================

          Expanded(
            child: Container(
              decoration:
              BoxDecoration(
                color: Colors.white,

                borderRadius:
                BorderRadius.circular(
                  16,
                ),

                border: Border.all(
                  color: const Color(
                    0xFFE5E7EB,
                  ),
                ),
              ),

              child: _isLoading
                  ? const Center(
                child:
                CircularProgressIndicator(),
              )
                  : _vendors.isEmpty
                  ? const Center(
                child: Text(
                  'No vendors found',
                ),
              )
                  : SingleChildScrollView(
                scrollDirection:
                Axis.horizontal,

                child:
                DataTable(
                  headingRowColor:
                  WidgetStateProperty.all(
                    const Color(
                      0xFFF9FAFB,
                    ),
                  ),

                  columns: const [
                    DataColumn(
                      label:
                      Text(
                        'BUSINESS',
                      ),
                    ),

                    DataColumn(
                      label:
                      Text(
                        'TYPE',
                      ),
                    ),

                    DataColumn(
                      label:
                      Text(
                        'PHONE',
                      ),
                    ),

                    DataColumn(
                      label:
                      Text(
                        'REVENUE',
                      ),
                    ),

                    DataColumn(
                      label:
                      Text(
                        'STATUS',
                      ),
                    ),

                    DataColumn(
                      label:
                      Text(
                        'RATING',
                      ),
                    ),

                    DataColumn(
                      label:
                      Text(
                        'VERIFIED',
                      ),
                    ),
                  ],

                  rows:
                  _vendors.map(
                        (
                        vendor,
                        ) {
                      return DataRow(
                        cells: [
                          // =====================
                          // BUSINESS
                          // =====================

                          DataCell(
                            Column(
                              mainAxisAlignment:
                              MainAxisAlignment.center,

                              crossAxisAlignment:
                              CrossAxisAlignment.start,

                              children: [
                                Text(
                                  vendor.businessName,

                                  style:
                                  const TextStyle(
                                    fontWeight:
                                    FontWeight.bold,
                                  ),
                                ),

                                Text(
                                  vendor.businessEmail ??
                                      '-',

                                  style:
                                  const TextStyle(
                                    fontSize:
                                    12,

                                    color:
                                    Colors.grey,
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // =====================
                          // TYPE
                          // =====================

                          DataCell(
                            Text(
                              vendor.businessType ??
                                  'General',
                            ),
                          ),

                          // =====================
                          // PHONE
                          // =====================

                          DataCell(
                            Text(
                              vendor.businessPhone ??
                                  '-',
                            ),
                          ),

                          // =====================
                          // REVENUE
                          // =====================

                          DataCell(
                            Text(
                              '₹${vendor.totalRevenue.toStringAsFixed(2)}',
                            ),
                          ),

                          // =====================
                          // STATUS
                          // =====================

                          DataCell(
                            Container(
                              padding:
                              const EdgeInsets.symmetric(
                                horizontal:
                                12,
                                vertical:
                                6,
                              ),

                              decoration:
                              BoxDecoration(
                                color: _statusColor(
                                  vendor.status,
                                ).withOpacity(
                                  0.12,
                                ),

                                borderRadius:
                                BorderRadius.circular(
                                  30,
                                ),
                              ),

                              child: Text(
                                vendor.status ??
                                    'active',

                                style:
                                TextStyle(
                                  color:
                                  _statusColor(
                                    vendor.status,
                                  ),

                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ),
                          ),

                          // =====================
                          // RATING
                          // =====================

                          DataCell(
                            Text(
                              '⭐ ${vendor.rating.toStringAsFixed(1)}',
                            ),
                          ),

                          // =====================
                          // VERIFIED
                          // =====================

                          DataCell(
                            Icon(
                              vendor.isVerified
                                  ? Icons.verified
                                  : Icons
                                  .pending,

                              color:
                              vendor.isVerified
                                  ? Colors.green
                                  : Colors.orange,
                            ),
                          ),
                        ],
                      );
                    },
                  ).toList(),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}