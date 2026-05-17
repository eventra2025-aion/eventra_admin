// =======================================================
// permissions_screen.dart
// FULL FIXED VERSION WITH ADMIN SHELL
// =======================================================

import 'package:flutter/material.dart';

import '../layout/admin_shell.dart';

import '../models/permission_model.dart';

import '../repositories/permission_repository.dart';

import '../shared/widgets/app_button.dart';
import '../shared/widgets/app_textfield.dart';

class PermissionsScreen extends StatelessWidget {
  const PermissionsScreen({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return const AdminShell(
      currentRoute: '/permissions',
      child: _PermissionsScreenContent(),
    );
  }
}

// =======================================================
// CONTENT
// =======================================================

class _PermissionsScreenContent
    extends StatefulWidget {
  const _PermissionsScreenContent();

  @override
  State<_PermissionsScreenContent>
  createState() =>
      _PermissionsScreenContentState();
}

class _PermissionsScreenContentState
    extends State<
        _PermissionsScreenContent> {
  final PermissionRepository
  _repository =
  PermissionRepository();

  List<PermissionModel>
  _permissions = [];

  List<PermissionModel>
  _filteredPermissions = [];

  bool _isLoading = true;

  @override
  void initState() {
    super.initState();

    _fetchPermissions();
  }

  // =====================================================
  // FETCH
  // =====================================================

  Future<void>
  _fetchPermissions() async {
    try {
      setState(() {
        _isLoading = true;
      });

      final data =
      await _repository
          .getAllPermissions();

      if (!mounted) return;

      setState(() {
        _permissions = data;

        _filteredPermissions =
            data;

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

  void _filter(String query) {
    setState(() {
      _filteredPermissions =
          _permissions.where((p) {
            return p.code
                .toLowerCase()
                .contains(
              query
                  .toLowerCase(),
            ) ||
                p.resource
                    .toLowerCase()
                    .contains(
                  query
                      .toLowerCase(),
                ) ||
                (p.description
                    ?.toLowerCase()
                    .contains(
                  query
                      .toLowerCase(),
                ) ??
                    false);
          }).toList();
    });
  }

  // =====================================================
  // CREATE / EDIT DIALOG
  // =====================================================

  void _showDialog({
    PermissionModel?
    permission,
  }) {
    final codeController =
    TextEditingController(
      text: permission?.code,
    );

    final resourceController =
    TextEditingController(
      text: permission
          ?.resource,
    );

    final actionController =
    TextEditingController(
      text: permission?.action,
    );

    final descController =
    TextEditingController(
      text: permission
          ?.description,
    );

    bool isSaving = false;

    showDialog(
      context: context,

      barrierDismissible:
      false,

      builder: (context) {
        return StatefulBuilder(
          builder:
              (
              context,
              setDialogState,
              ) {
            return AlertDialog(
              shape:
              RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(
                  24,
                ),
              ),

              title: Text(
                permission == null
                    ? 'Register Permission'
                    : 'Edit Permission',

                style: const TextStyle(
                  fontWeight:
                  FontWeight.bold,
                ),
              ),

              content: SizedBox(
                width: 500,

                child:
                SingleChildScrollView(
                  child: Column(
                    mainAxisSize:
                    MainAxisSize.min,

                    children: [
                      // ===========================
                      // CODE
                      // ===========================

                      AppTextField(
                        label:
                        'Permission Code',

                        hintText:
                        'vendors.edit',

                        controller:
                        codeController,
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      // ===========================
                      // RESOURCE + ACTION
                      // ===========================

                      Row(
                        children: [
                          Expanded(
                            child:
                            AppTextField(
                              label:
                              'Resource',

                              hintText:
                              'vendors',

                              controller:
                              resourceController,
                            ),
                          ),

                          const SizedBox(
                            width: 16,
                          ),

                          Expanded(
                            child:
                            AppTextField(
                              label:
                              'Action',

                              hintText:
                              'edit',

                              controller:
                              actionController,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      // ===========================
                      // DESCRIPTION
                      // ===========================

                      AppTextField(
                        label:
                        'Description',

                        hintText:
                        'What does this allow?',

                        controller:
                        descController,

                        maxLines:
                        2,
                      ),
                    ],
                  ),
                ),
              ),

              actions: [
                TextButton(
                  onPressed:
                  isSaving
                      ? null
                      : () {
                    Navigator.pop(
                      context,
                    );
                  },

                  child:
                  const Text(
                    'Cancel',
                  ),
                ),

                SizedBox(
                  width: 140,

                  child: AppButton(
                    text:
                    permission ==
                        null
                        ? 'Create'
                        : 'Update',

                    loading:
                    isSaving,

                    onPressed:
                    isSaving
                        ? null
                        : () async {
                      if (codeController
                          .text
                          .trim()
                          .isEmpty) {
                        ScaffoldMessenger.of(
                            context)
                            .showSnackBar(
                          const SnackBar(
                            content:
                            Text(
                              'Permission code is required',
                            ),

                            backgroundColor:
                            Colors.orange,
                          ),
                        );

                        return;
                      }

                      try {
                        setDialogState(
                              () {
                            isSaving =
                            true;
                          },
                        );

                        final model =
                        PermissionModel(
                          id:
                          permission
                              ?.id ??
                              '',

                          code:
                          codeController
                              .text
                              .trim(),

                          resource:
                          resourceController
                              .text
                              .trim(),

                          action:
                          actionController
                              .text
                              .trim(),

                          description:
                          descController
                              .text
                              .trim(),
                        );

                        if (permission ==
                            null) {
                          await _repository
                              .createPermission(
                            model,
                          );
                        } else {
                          await _repository
                              .updatePermission(
                            permission
                                .id,
                            model
                                .toJson(),
                          );
                        }

                        if (!mounted) {
                          return;
                        }

                        Navigator.pop(
                          context,
                        );

                        await _fetchPermissions();

                        ScaffoldMessenger.of(
                            context)
                            .showSnackBar(
                          SnackBar(
                            content:
                            Text(
                              permission ==
                                  null
                                  ? 'Permission created successfully'
                                  : 'Permission updated successfully',
                            ),
                          ),
                        );
                      } catch (e) {
                        setDialogState(
                              () {
                            isSaving =
                            false;
                          },
                        );

                        if (!mounted) {
                          return;
                        }

                        ScaffoldMessenger.of(
                            context)
                            .showSnackBar(
                          SnackBar(
                            content:
                            Text(
                              'Error: $e',
                            ),

                            backgroundColor:
                            Colors.red,
                          ),
                        );
                      }
                    },
                  ),
                ),
              ],
            );
          },
        );
      },
    );
  }

  // =====================================================
  // DELETE
  // =====================================================

  Future<void>
  _deletePermission(
      PermissionModel p,
      ) async {
    try {
      await _repository
          .deletePermission(
        p.id,
      );

      await _fetchPermissions();

      if (!mounted) return;

      ScaffoldMessenger.of(context)
          .showSnackBar(
        const SnackBar(
          content: Text(
            'Permission deleted successfully',
          ),
        ),
      );
    } catch (e) {
      if (!mounted) return;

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
                    'System Permissions',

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
                    'Global permission registry for access control',

                    style: TextStyle(
                      color:
                      Colors.grey,
                    ),
                  ),
                ],
              ),

              SizedBox(
                width: 230,

                child: AppButton(
                  text:
                  'Register Permission',

                  icon: Icons
                      .add_moderator_outlined,

                  onPressed:
                      () {
                    _showDialog();
                  },
                ),
              ),
            ],
          ),

          const SizedBox(
            height: 32,
          ),

          // ===========================================
          // SEARCH
          // ===========================================

          AppTextField(
            hintText:
            'Search permissions by code, resource or description...',

            prefixIcon:
            Icons.search,

            onChanged: _filter,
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
                CircularProgressIndicator(
                  color: Color(
                    0xFF4F46E5,
                  ),
                ),
              )

                  : _filteredPermissions
                  .isEmpty
                  ? const Center(
                child: Text(
                  'No permissions found',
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
                          'CODE',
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
                          'ACTION',
                        ),
                      ),

                      DataColumn(
                        label:
                        Text(
                          'DESCRIPTION',
                        ),
                      ),

                      DataColumn(
                        label:
                        Text(
                          'ACTIONS',
                        ),
                      ),
                    ],

                    rows:
                    _filteredPermissions
                        .map(
                          (
                          p,
                          ) {
                        return DataRow(
                          cells: [
                            // =================
                            // CODE
                            // =================

                            DataCell(
                              Text(
                                p.code,

                                style:
                                const TextStyle(
                                  fontWeight:
                                  FontWeight.bold,

                                  fontFamily:
                                  'monospace',
                                ),
                              ),
                            ),

                            // =================
                            // RESOURCE
                            // =================

                            DataCell(
                              Chip(
                                label:
                                Text(
                                  p.resource,
                                ),

                                visualDensity:
                                VisualDensity.compact,
                              ),
                            ),

                            // =================
                            // ACTION
                            // =================

                            DataCell(
                              Text(
                                p.action,
                              ),
                            ),

                            // =================
                            // DESCRIPTION
                            // =================

                            DataCell(
                              SizedBox(
                                width:
                                320,

                                child:
                                Text(
                                  p.description ??
                                      '-',

                                  overflow:
                                  TextOverflow.ellipsis,

                                  maxLines:
                                  2,
                                ),
                              ),
                            ),

                            // =================
                            // ACTIONS
                            // =================

                            DataCell(
                              Row(
                                children: [
                                  IconButton(
                                    icon:
                                    const Icon(
                                      Icons
                                          .edit_outlined,

                                      size:
                                      20,
                                    ),

                                    onPressed:
                                        () {
                                      _showDialog(
                                        permission:
                                        p,
                                      );
                                    },
                                  ),

                                  IconButton(
                                    icon:
                                    const Icon(
                                      Icons
                                          .delete_outline,

                                      size:
                                      20,

                                      color:
                                      Colors.red,
                                    ),

                                    onPressed:
                                        () {
                                      _deletePermission(
                                        p,
                                      );
                                    },
                                  ),
                                ],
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