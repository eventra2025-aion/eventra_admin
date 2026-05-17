// =======================================================
// audit_logs_screen.dart
// FULL FIXED VERSION WITH ADMIN SHELL
// IAM SYSTEM - SECURITY & AUDIT
// =======================================================

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

import '../layout/admin_shell.dart';

import '../models/access_log_model.dart';

import '../repositories/access_log_repository.dart';

// =======================================================
// SCREEN
// =======================================================

class AuditLogsScreen extends StatelessWidget {
  const AuditLogsScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const AdminShell(
      currentRoute: '/audit-logs',
      child: _AuditLogsScreenContent(),
    );
  }
}

// =======================================================
// CONTENT
// =======================================================

class _AuditLogsScreenContent
    extends StatefulWidget {
  const _AuditLogsScreenContent();

  @override
  State<_AuditLogsScreenContent>
  createState() =>
      _AuditLogsScreenContentState();
}

class _AuditLogsScreenContentState
    extends State<
        _AuditLogsScreenContent> {
  final AccessLogRepository
  _repository =
  AccessLogRepository();

  List<AccessLogModel> _logs = [];

  List<AccessLogModel>
  _filteredLogs = [];

  bool _isLoading = true;

  final TextEditingController
  _searchController =
  TextEditingController();

  @override
  void initState() {
    super.initState();

    _fetchLogs();
  }

  // =====================================================
  // FETCH LOGS
  // =====================================================

  Future<void> _fetchLogs() async {
    try {
      setState(() {
        _isLoading = true;
      });

      final data =
      await _repository.getLogs();

      if (!mounted) return;

      setState(() {
        _logs = data;

        _filteredLogs = data;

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
          content:
          Text('Error: $e'),

          backgroundColor:
          Colors.red,
        ),
      );
    }
  }

  // =====================================================
  // FILTER
  // =====================================================

  void _filterLogs(String query) {
    setState(() {
      _filteredLogs =
          _logs.where((log) {
            return (log.staffName ??
                '')
                .toLowerCase()
                .contains(
              query
                  .toLowerCase(),
            ) ||
                log.action
                    .toLowerCase()
                    .contains(
                  query
                      .toLowerCase(),
                ) ||
                log.resource
                    .toLowerCase()
                    .contains(
                  query
                      .toLowerCase(),
                );
          }).toList();
    });
  }

  // =====================================================
  // DETAILS DIALOG
  // =====================================================

  void _showLogDetails(
      AccessLogModel log,
      ) {
    showDialog(
      context: context,

      builder: (context) {
        return AlertDialog(
          shape:
          RoundedRectangleBorder(
            borderRadius:
            BorderRadius.circular(
              20,
            ),
          ),

          title: const Text(
            'Audit Log Details',

            style: TextStyle(
              fontWeight:
              FontWeight.bold,
            ),
          ),

          content: SizedBox(
            width: 600,

            child:
            SingleChildScrollView(
              child: Column(
                crossAxisAlignment:
                CrossAxisAlignment
                    .start,

                children: [
                  _detailRow(
                    'Staff',
                    log.staffName ??
                        'System',
                  ),

                  _detailRow(
                    'Action',
                    log.action,
                  ),

                  _detailRow(
                    'Resource',
                    log.resource,
                  ),

                  _detailRow(
                    'Resource ID',
                    log.resourceId ??
                        'N/A',
                  ),

                  _detailRow(
                    'Timestamp',
                    log.createdAt
                        .toString(),
                  ),

                  _detailRow(
                    'IP Address',
                    log.ipAddress ??
                        'N/A',
                  ),

                  const SizedBox(
                    height: 20,
                  ),

                  const Text(
                    'NEW DATA',

                    style: TextStyle(
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  const SizedBox(
                    height: 8,
                  ),

                  Container(
                    width:
                    double.infinity,

                    padding:
                    const EdgeInsets.all(
                      14,
                    ),

                    decoration:
                    BoxDecoration(
                      color: Colors
                          .grey
                          .shade100,

                      borderRadius:
                      BorderRadius.circular(
                        10,
                      ),
                    ),

                    child: Text(
                      log.newData
                          ?.toString() ??
                          'No Data',

                      style:
                      const TextStyle(
                        fontSize: 12,

                        fontFamily:
                        'monospace',
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),

          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(
                  context,
                );
              },

              child: const Text(
                'Close',
              ),
            ),
          ],
        );
      },
    );
  }

  // =====================================================
  // DETAIL ROW
  // =====================================================

  Widget _detailRow(
      String label,
      String value,
      ) {
    return Padding(
      padding:
      const EdgeInsets.only(
        bottom: 10,
      ),

      child: RichText(
        text: TextSpan(
          style:
          const TextStyle(
            color: Colors.black,

            fontSize: 14,
          ),

          children: [
            TextSpan(
              text: '$label: ',

              style:
              const TextStyle(
                fontWeight:
                FontWeight.bold,
              ),
            ),

            TextSpan(
              text: value,
            ),
          ],
        ),
      ),
    );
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
          // ===========================================
          // HEADER
          // ===========================================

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
                    'System Audit Logs',

                    style: TextStyle(
                      fontSize: 28,

                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  SizedBox(
                    height: 4,
                  ),

                  Text(
                    'Track administrative actions and security events',

                    style: TextStyle(
                      color:
                      Colors.grey,
                    ),
                  ),
                ],
              ),

              IconButton(
                onPressed:
                _fetchLogs,

                icon: const Icon(
                  Icons.refresh,
                ),

                tooltip:
                'Refresh Logs',
              ),
            ],
          ),

          const SizedBox(
            height: 24,
          ),

          // ===========================================
          // SEARCH
          // ===========================================

          TextField(
            controller:
            _searchController,

            onChanged:
            _filterLogs,

            decoration:
            InputDecoration(
              hintText:
              'Search by staff, action or resource...',

              prefixIcon:
              const Icon(
                Icons.search,
              ),

              filled: true,

              fillColor:
              Colors.white,

              border:
              OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(
                  14,
                ),

                borderSide:
                BorderSide(
                  color: Colors
                      .grey
                      .shade300,
                ),
              ),

              enabledBorder:
              OutlineInputBorder(
                borderRadius:
                BorderRadius.circular(
                  14,
                ),

                borderSide:
                BorderSide(
                  color: Colors
                      .grey
                      .shade300,
                ),
              ),
            ),
          ),

          const SizedBox(
            height: 24,
          ),

          // ===========================================
          // TABLE
          // ===========================================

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

              clipBehavior:
              Clip.antiAlias,

              child: _isLoading
                  ? const Center(
                child:
                CircularProgressIndicator(),
              )

                  : _filteredLogs
                  .isEmpty
                  ? const Center(
                child: Text(
                  'No audit logs found',
                ),
              )

                  : SingleChildScrollView(
                scrollDirection:
                Axis.horizontal,

                child:
                SingleChildScrollView(
                  child:
                  DataTable(
                    headingRowColor:
                    MaterialStateProperty.all(
                      const Color(
                        0xFFF9FAFB,
                      ),
                    ),

                    headingRowHeight:
                    60,

                    dataRowHeight:
                    72,

                    horizontalMargin:
                    24,

                    columnSpacing:
                    40,

                    columns:
                    const [
                      DataColumn(
                        label:
                        Text(
                          'TIMESTAMP',
                        ),
                      ),

                      DataColumn(
                        label:
                        Text(
                          'STAFF MEMBER',
                        ),
                      ),

                      DataColumn(
                        label:
                        Text(
                          'ACTION',
                        ),
                      ),

                      DataColumn(
                        label:
                        Text(
                          'RESOURCE',
                        ),
                      ),

                      DataColumn(
                        label:
                        Text(
                          'DETAILS',
                        ),
                      ),
                    ],

                    rows:
                    _filteredLogs
                        .map(
                          (
                          log,
                          ) {
                        return DataRow(
                          cells: [
                            // =================
                            // TIMESTAMP
                            // =================

                            DataCell(
                              Text(
                                DateFormat(
                                  'MMM dd, yyyy  •  HH:mm:ss',
                                ).format(
                                  log.createdAt,
                                ),

                                style:
                                const TextStyle(
                                  fontSize:
                                  12,

                                  color:
                                  Colors.grey,
                                ),
                              ),
                            ),

                            // =================
                            // STAFF
                            // =================

                            DataCell(
                              Text(
                                log.staffName ??
                                    'System',

                                style:
                                const TextStyle(
                                  fontWeight:
                                  FontWeight.w600,
                                ),
                              ),
                            ),

                            // =================
                            // ACTION
                            // =================

                            DataCell(
                              _ActionBadge(
                                action:
                                log.action,
                              ),
                            ),

                            // =================
                            // RESOURCE
                            // =================

                            DataCell(
                              Text(
                                log.resource
                                    .toUpperCase(),

                                style:
                                const TextStyle(
                                  fontSize:
                                  11,

                                  fontWeight:
                                  FontWeight.bold,
                                ),
                              ),
                            ),

                            // =================
                            // DETAILS
                            // =================

                            DataCell(
                              IconButton(
                                icon:
                                const Icon(
                                  Icons
                                      .info_outline,

                                  size:
                                  20,
                                ),

                                onPressed:
                                    () {
                                  _showLogDetails(
                                    log,
                                  );
                                },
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
          ),
        ],
      ),
    );
  }
}

// =======================================================
// ACTION BADGE
// =======================================================

class _ActionBadge
    extends StatelessWidget {
  final String action;

  const _ActionBadge({
    required this.action,
  });

  @override
  Widget build(BuildContext context) {
    Color color = Colors.grey;

    if (action
        .toLowerCase()
        .contains('create')) {
      color = Colors.green;
    }

    if (action
        .toLowerCase()
        .contains('update')) {
      color = Colors.blue;
    }

    if (action
        .toLowerCase()
        .contains('delete')) {
      color = Colors.red;
    }

    if (action
        .toLowerCase()
        .contains('login')) {
      color = Colors.orange;
    }

    return Container(
      padding:
      const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 5,
      ),

      decoration: BoxDecoration(
        color:
        color.withOpacity(0.1),

        borderRadius:
        BorderRadius.circular(
          6,
        ),
      ),

      child: Text(
        action
            .replaceAll('_', ' ')
            .toUpperCase(),

        style: TextStyle(
          color: color,

          fontSize: 10,

          fontWeight:
          FontWeight.bold,
        ),
      ),
    );
  }
}