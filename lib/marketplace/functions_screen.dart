// =======================================================
// functions_screen.dart
// FINAL CLEAN VERSION WITH ADMIN SHELL
// =======================================================

import 'package:flutter/material.dart';

import '../layout/admin_shell.dart';

import '../models/category_model.dart';
import '../models/function_model.dart';

import '../repositories/category_repository.dart';
import '../repositories/function_repository.dart';

import '../shared/widgets/app_button.dart';
import '../shared/widgets/app_textfield.dart';

class FunctionsScreen extends StatelessWidget {
  const FunctionsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AdminShell(
      currentRoute: '/functions',
      child: _FunctionsContent(),
    );
  }
}

// =======================================================
// CONTENT
// =======================================================

class _FunctionsContent extends StatefulWidget {
  const _FunctionsContent();

  @override
  State<_FunctionsContent> createState() =>
      _FunctionsContentState();
}

class _FunctionsContentState
    extends State<_FunctionsContent> {
  final FunctionRepository _repo =
  FunctionRepository();

  final CategoryRepository _catRepo =
  CategoryRepository();

  List<FunctionModel> _functions = [];

  List<FunctionModel> _filteredFunctions =
  [];

  List<CategoryModel> _availableCategories =
  [];

  bool _isLoading = true;

  bool _isRefreshing = false;

  String _searchQuery = '';

  // =====================================================
  // INIT
  // =====================================================

  @override
  void initState() {
    super.initState();

    _loadData();
  }

  // =====================================================
  // LOAD DATA
  // =====================================================

  Future<void> _loadData({
    bool refresh = false,
  }) async {
    try {
      if (refresh) {
        setState(() {
          _isRefreshing = true;
        });
      } else {
        setState(() {
          _isLoading = true;
        });
      }

      final functions =
      await _repo.fetchFunctions();

      final categories =
      await _catRepo.getAllCategories();

      if (!mounted) return;

      setState(() {
        _functions = functions;

        _availableCategories =
            categories;

        _filteredFunctions =
        _searchQuery.isEmpty
            ? functions
            : functions.where((f) {
          return f.name
              .toLowerCase()
              .contains(
            _searchQuery
                .toLowerCase(),
          ) ||
              f.slug
                  .toLowerCase()
                  .contains(
                _searchQuery
                    .toLowerCase(),
              );
        }).toList();

        _isLoading = false;

        _isRefreshing = false;
      });
    } catch (e) {
      if (!mounted) return;

      setState(() {
        _isLoading = false;
        _isRefreshing = false;
      });

      ScaffoldMessenger.of(context)
          .showSnackBar(
        SnackBar(
          content: Text(
            'Failed to load data: $e',
          ),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // =====================================================
  // FILTER
  // =====================================================

  void _filterFunctions(String query) {
    setState(() {
      _searchQuery = query;

      _filteredFunctions =
          _functions.where((f) {
            return f.name
                .toLowerCase()
                .contains(
              query.toLowerCase(),
            ) ||
                f.slug
                    .toLowerCase()
                    .contains(
                  query.toLowerCase(),
                );
          }).toList();
    });
  }

  // =====================================================
  // SLUG
  // =====================================================

  String _generateSlug(String value) {
    return value
        .trim()
        .toLowerCase()
        .replaceAll(
      RegExp(r'[^a-z0-9\\s-]'),
      '',
    )
        .replaceAll(
      RegExp(r'\\s+'),
      '-',
    )
        .replaceAll(
      RegExp(r'-+'),
      '-',
    );
  }

  // =====================================================
  // FUNCTION DIALOG
  // =====================================================

  Future<void> _showFunctionDialog({
    FunctionModel? function,
  }) async {
    final nameController =
    TextEditingController(
      text: function?.name ?? '',
    );

    final descController =
    TextEditingController(
      text: function?.description ?? '',
    );

    final keywordController =
    TextEditingController(
      text:
      function?.searchKeywords.join(
        ', ',
      ) ??
          '',
    );

    final orderController =
    TextEditingController(
      text:
      function?.displayOrder
          .toString() ??
          '0',
    );

    final priceController =
    TextEditingController(
      text:
      function?.basePrice
          .toString() ??
          '0',
    );

    bool isSaving = false;

    List<String> selectedCatIds = [];

    if (function != null) {
      selectedCatIds = await _repo
          .getLinkedCategoryIds(
        function.id,
      );
    }

    if (!mounted) return;

    await showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return StatefulBuilder(
          builder:
              (context, setDialogState) {
            return AlertDialog(
              shape:
              RoundedRectangleBorder(
                borderRadius:
                BorderRadius.circular(
                  24,
                ),
              ),
              title: Text(
                function == null
                    ? 'Add Event Function'
                    : 'Edit Event Function',
              ),
              content: SizedBox(
                width: 650,
                child:
                SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment:
                    CrossAxisAlignment
                        .start,
                    children: [
                      AppTextField(
                        label:
                        'Event Name',
                        hintText:
                        'Wedding...',
                        controller:
                        nameController,
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      AppTextField(
                        label:
                        'Search Keywords',
                        hintText:
                        'marriage, nikah...',
                        controller:
                        keywordController,
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      AppTextField(
                        label:
                        'Description',
                        hintText:
                        'Brief overview...',
                        controller:
                        descController,
                        maxLines: 4,
                      ),

                      const SizedBox(
                        height: 16,
                      ),

                      Row(
                        children: [
                          Expanded(
                            child:
                            AppTextField(
                              label:
                              'Base Price',
                              hintText:
                              '0.00',
                              controller:
                              priceController,
                              keyboardType:
                              TextInputType.number,
                            ),
                          ),

                          const SizedBox(
                            width: 16,
                          ),

                          Expanded(
                            child:
                            AppTextField(
                              label:
                              'Display Order',
                              hintText:
                              '0',
                              controller:
                              orderController,
                              keyboardType:
                              TextInputType.number,
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(
                        height: 24,
                      ),

                      const Text(
                        'Required Service Categories',
                        style: TextStyle(
                          fontWeight:
                          FontWeight.bold,
                          fontSize: 15,
                        ),
                      ),

                      const SizedBox(
                        height: 12,
                      ),

                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children:
                        _availableCategories
                            .map(
                              (cat) {
                            final selected =
                            selectedCatIds
                                .contains(
                              cat.id,
                            );

                            return FilterChip(
                              label:
                              Text(cat.name),
                              selected:
                              selected,
                              onSelected:
                                  (
                                  value,
                                  ) {
                                setDialogState(
                                      () {
                                    if (value) {
                                      if (!selectedCatIds
                                          .contains(
                                        cat.id,
                                      )) {
                                        selectedCatIds
                                            .add(
                                          cat.id,
                                        );
                                      }
                                    } else {
                                      selectedCatIds
                                          .remove(
                                        cat.id,
                                      );
                                    }
                                  },
                                );
                              },
                            );
                          },
                        ).toList(),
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
                  const Text('Cancel'),
                ),

                SizedBox(
                  width: 180,
                  child: AppButton(
                    text:
                    function == null
                        ? 'Create Event'
                        : 'Update Event',

                    loading: isSaving,

                    onPressed:
                    isSaving
                        ? null
                        : () async {
                      final name =
                      nameController
                          .text
                          .trim();

                      if (name
                          .isEmpty) {
                        ScaffoldMessenger.of(
                            context)
                            .showSnackBar(
                          const SnackBar(
                            content:
                            Text(
                              'Event name required',
                            ),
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
                        FunctionModel(
                          id:
                          function
                              ?.id ??
                              '',

                          name:
                          name,

                          slug:
                          _generateSlug(
                            name,
                          ),

                          description:
                          descController
                              .text
                              .trim()
                              .isEmpty
                              ? null
                              : descController
                              .text
                              .trim(),

                          searchKeywords:
                          keywordController
                              .text
                              .split(
                            ',',
                          )
                              .map(
                                (
                                e,
                                ) =>
                                e.trim(),
                          )
                              .where(
                                (
                                e,
                                ) =>
                            e.isNotEmpty,
                          )
                              .toList(),

                          basePrice:
                          double.tryParse(
                            priceController
                                .text,
                          ) ??
                              0.0,

                          displayOrder:
                          int.tryParse(
                            orderController
                                .text,
                          ) ??
                              0,

                          isActive:
                          function
                              ?.isActive ??
                              true,
                        );

                        await _repo
                            .saveFunction(
                          model,
                          selectedCatIds,
                        );

                        if (!mounted) {
                          return;
                        }

                        Navigator.pop(
                          context,
                        );

                        await _loadData(
                          refresh:
                          true,
                        );

                        ScaffoldMessenger.of(
                            context)
                            .showSnackBar(
                          SnackBar(
                            content:
                            Text(
                              function ==
                                  null
                                  ? 'Event created successfully'
                                  : 'Event updated successfully',
                            ),
                          ),
                        );
                      } catch (
                      e
                      ) {
                        setDialogState(
                              () {
                            isSaving =
                            false;
                          },
                        );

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

  Future<void> _deleteFunction(
      String id,
      ) async {
    try {
      await _repo.deleteFunction(id);

      await _loadData(
        refresh: true,
      );
    } catch (e) {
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
                    'Event Functions',
                    style: TextStyle(
                      fontSize: 30,
                      fontWeight:
                      FontWeight.bold,
                    ),
                  ),

                  SizedBox(height: 4),

                  Text(
                    'Manage event templates and service DNA',
                    style: TextStyle(
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),

              SizedBox(
                width: 220,
                child: AppButton(
                  text:
                  'Add Event Type',
                  icon: Icons.add,
                  onPressed: () {
                    _showFunctionDialog();
                  },
                ),
              ),
            ],
          ),

          const SizedBox(height: 32),

          Container(
            padding:
            const EdgeInsets.all(20),

            decoration: BoxDecoration(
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

            child: Row(
              children: [
                Expanded(
                  child: AppTextField(
                    hintText:
                    'Search events...',
                    prefixIcon:
                    Icons.search,
                    onChanged:
                    _filterFunctions,
                  ),
                ),

                const SizedBox(
                  width: 16,
                ),

                AppButton(
                  text: 'Refresh',
                  icon: Icons.refresh,
                  expanded: false,
                  outlined: true,
                  loading:
                  _isRefreshing,
                  onPressed:
                  _isRefreshing
                      ? null
                      : () {
                    _loadData(
                      refresh:
                      true,
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(height: 24),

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
                  : _filteredFunctions
                  .isEmpty
                  ? const Center(
                child: Text(
                  'No event functions found',
                ),
              )
                  : SingleChildScrollView(
                child:
                DataTable(
                  columns: const [
                    DataColumn(
                      label:
                      Text(
                        'EVENT',
                      ),
                    ),

                    DataColumn(
                      label:
                      Text(
                        'SLUG',
                      ),
                    ),

                    DataColumn(
                      label:
                      Text(
                        'PRICE',
                      ),
                    ),

                    DataColumn(
                      label:
                      Text(
                        'ORDER',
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
                        'ACTIONS',
                      ),
                    ),
                  ],

                  rows:
                  _filteredFunctions
                      .map(
                        (f) {
                      return DataRow(
                        cells: [
                          DataCell(
                            Text(
                              f.name,
                            ),
                          ),

                          DataCell(
                            Text(
                              f.slug,
                            ),
                          ),

                          DataCell(
                            Text(
                              '₹${f.basePrice.toStringAsFixed(2)}',
                            ),
                          ),

                          DataCell(
                            Text(
                              f.displayOrder
                                  .toString(),
                            ),
                          ),

                          DataCell(
                            Switch(
                              value:
                              f.isActive,
                              onChanged:
                                  (
                                  value,
                                  ) async {
                                await _repo
                                    .updateFunctionStatus(
                                  f.id,
                                  value,
                                );

                                await _loadData(
                                  refresh:
                                  true,
                                );
                              },
                            ),
                          ),

                          DataCell(
                            Row(
                              children: [
                                IconButton(
                                  icon:
                                  const Icon(
                                    Icons
                                        .edit_outlined,
                                  ),
                                  onPressed:
                                      () {
                                    _showFunctionDialog(
                                      function:
                                      f,
                                    );
                                  },
                                ),

                                IconButton(
                                  icon:
                                  const Icon(
                                    Icons
                                        .delete_outline,
                                    color:
                                    Colors.red,
                                  ),
                                  onPressed:
                                      () async {
                                    await _deleteFunction(
                                      f.id,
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
        ],
      ),
    );
  }
}