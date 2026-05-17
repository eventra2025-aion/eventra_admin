// =======================================================
// categories_screen.dart
// WITH ADMIN SHELL
// =======================================================

import 'dart:typed_data';

import 'package:flutter/material.dart';
import 'package:image_picker/image_picker.dart';

import '../layout/admin_shell.dart';

import '../models/category_model.dart';

import '../repositories/category_repository.dart';
import '../repositories/media_repository.dart';

import '../shared/widgets/app_button.dart';
import '../shared/widgets/app_textfield.dart';

// =======================================================
// MAIN SCREEN
// =======================================================

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const AdminShell(
      currentRoute: '/categories',
      child: _CategoriesContent(),
    );
  }
}

// =======================================================
// CONTENT
// =======================================================

class _CategoriesContent extends StatefulWidget {
  const _CategoriesContent();

  @override
  State<_CategoriesContent> createState() =>
      _CategoriesContentState();
}

class _CategoriesContentState
    extends State<_CategoriesContent> {
  final CategoryRepository _repository =
  CategoryRepository();

  final MediaRepository _mediaRepository =
  MediaRepository();

  List<CategoryModel> _categories = [];

  List<CategoryModel> _filteredCategories =
  [];

  bool _isLoading = true;

  String _searchQuery = '';

  // =====================================================
  // INIT
  // =====================================================

  @override
  void initState() {
    super.initState();

    _fetchCategories();
  }

  // =====================================================
  // FETCH
  // =====================================================

  Future<void> _fetchCategories() async {
    if (!mounted) return;

    setState(() {
      _isLoading = true;
    });

    try {
      final data =
      await _repository
          .getAllCategories();

      if (!mounted) return;

      setState(() {
        _categories = data;

        _filteredCategories = data;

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
          content: Text('Error: $e'),
          backgroundColor: Colors.red,
        ),
      );
    }
  }

  // =====================================================
  // FILTER
  // =====================================================

  void _filterCategories(String query) {
    setState(() {
      _searchQuery = query;

      _filteredCategories =
          _categories.where((c) {
            return c.name
                .toLowerCase()
                .contains(
              query.toLowerCase(),
            ) ||
                (c.description
                    ?.toLowerCase()
                    .contains(
                  query.toLowerCase(),
                ) ??
                    false);
          }).toList();
    });
  }

  // =====================================================
  // DIALOG
  // =====================================================

  void _showCategoryDialog({
    CategoryModel? category,
  }) {
    final nameController =
    TextEditingController(
      text: category?.name ?? '',
    );

    final descController =
    TextEditingController(
      text:
      category?.description ??
          '',
    );

    final orderController =
    TextEditingController(
      text:
      category?.displayOrder
          .toString() ??
          '0',
    );

    final iconController =
    TextEditingController(
      text: category?.icon ?? '',
    );

    Uint8List? selectedImageBytes;

    String? currentImageUrl =
        category?.imageUrl;

    bool isUploading = false;

    showDialog(
      context: context,

      barrierDismissible: false,

      builder:
          (context) => StatefulBuilder(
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
              category == null
                  ? 'Add New Category'
                  : 'Edit Category',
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
                    // ===================================
                    // IMAGE PICKER
                    // ===================================

                    GestureDetector(
                      onTap:
                      isUploading
                          ? null
                          : () async {
                        final picker =
                        ImagePicker();

                        final image =
                        await picker.pickImage(
                          source:
                          ImageSource.gallery,
                          imageQuality:
                          70,
                        );

                        if (image !=
                            null) {
                          final bytes =
                          await image.readAsBytes();

                          setDialogState(
                                () {
                              selectedImageBytes =
                                  bytes;
                            },
                          );
                        }
                      },

                      child: Container(
                        height: 140,
                        width:
                        double.infinity,

                        decoration:
                        BoxDecoration(
                          color: Colors
                              .grey
                              .shade50,

                          borderRadius:
                          BorderRadius.circular(
                            16,
                          ),

                          border:
                          Border.all(
                            color: Colors
                                .grey
                                .shade200,
                          ),

                          image:
                          selectedImageBytes !=
                              null
                              ? DecorationImage(
                            image:
                            MemoryImage(
                              selectedImageBytes!,
                            ),
                            fit:
                            BoxFit.cover,
                          )
                              : currentImageUrl !=
                              null
                              ? DecorationImage(
                            image:
                            NetworkImage(
                              currentImageUrl!,
                            ),
                            fit:
                            BoxFit.cover,
                          )
                              : null,
                        ),

                        child:
                        selectedImageBytes ==
                            null &&
                            currentImageUrl ==
                                null
                            ? Column(
                          mainAxisAlignment:
                          MainAxisAlignment.center,

                          children: [
                            Icon(
                              Icons
                                  .add_photo_alternate_outlined,
                              size:
                              40,
                              color: Colors
                                  .grey
                                  .shade400,
                            ),

                            const SizedBox(
                              height:
                              8,
                            ),

                            Text(
                              'Upload Cover Image',
                              style:
                              TextStyle(
                                color: Colors
                                    .grey
                                    .shade500,
                              ),
                            ),
                          ],
                        )
                            : Container(
                          alignment:
                          Alignment.topRight,

                          padding:
                          const EdgeInsets.all(
                            8,
                          ),

                          child:
                          CircleAvatar(
                            radius:
                            16,

                            backgroundColor:
                            Colors.white.withOpacity(
                              0.9,
                            ),

                            child:
                            Icon(
                              Icons
                                  .edit,
                              size:
                              16,
                              color:
                              Theme.of(context)
                                  .primaryColor,
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 24,
                    ),

                    AppTextField(
                      label:
                      'Category Name',
                      hintText:
                      'Photography',
                      controller:
                      nameController,
                      enabled:
                      !isUploading,
                    ),

                    const SizedBox(
                      height: 16,
                    ),

                    AppTextField(
                      label:
                      'Description',
                      hintText:
                      'Brief description...',
                      controller:
                      descController,
                      maxLines: 3,
                      enabled:
                      !isUploading,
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
                            'Display Order',
                            hintText:
                            '0',
                            controller:
                            orderController,
                            keyboardType:
                            TextInputType.number,
                            enabled:
                            !isUploading,
                          ),
                        ),

                        const SizedBox(
                          width: 16,
                        ),

                        Expanded(
                          child:
                          AppTextField(
                            label:
                            'Icon Name',
                            hintText:
                            'camera_alt',
                            controller:
                            iconController,
                            enabled:
                            !isUploading,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),

            actions: [
              TextButton(
                onPressed:
                isUploading
                    ? null
                    : () {
                  Navigator.pop(
                    context,
                  );
                },

                child: const Text(
                  'Cancel',
                ),
              ),

              SizedBox(
                width: 160,

                child: AppButton(
                  text:
                  category == null
                      ? 'Create'
                      : 'Update',

                  loading:
                  isUploading,

                  onPressed:
                  isUploading
                      ? null
                      : () async {
                    if (nameController
                        .text
                        .trim()
                        .isEmpty) {
                      ScaffoldMessenger.of(
                          context)
                          .showSnackBar(
                        const SnackBar(
                          content:
                          Text(
                            'Category name is required',
                          ),
                          backgroundColor:
                          Colors.orange,
                        ),
                      );

                      return;
                    }

                    setDialogState(
                          () {
                        isUploading =
                        true;
                      },
                    );

                    try {
                      String? imageUrl =
                          currentImageUrl;

                      // =========================
                      // IMAGE UPLOAD
                      // =========================

                      if (selectedImageBytes !=
                          null) {
                        final fileName =
                            '${nameController.text.trim().toLowerCase().replaceAll(' ', '_')}_${DateTime.now().millisecondsSinceEpoch}.png';

                        imageUrl =
                        await _mediaRepository
                            .uploadCategoryImage(
                          fileName,
                          selectedImageBytes!,
                        );
                      }

                      // =========================
                      // MODEL
                      // =========================

                      final catData =
                      CategoryModel(
                        id:
                        category
                            ?.id ??
                            '',

                        name:
                        nameController
                            .text
                            .trim(),

                        description:
                        descController
                            .text
                            .trim(),

                        displayOrder:
                        int.tryParse(
                          orderController
                              .text,
                        ) ??
                            0,

                        icon:
                        iconController
                            .text
                            .trim(),

                        imageUrl:
                        imageUrl,

                        isActive:
                        category
                            ?.isActive ??
                            true,
                      );

                      // =========================
                      // SAVE
                      // =========================

                      if (category ==
                          null) {
                        await _repository
                            .addCategory(
                          catData,
                        );
                      } else {
                        await _repository
                            .updateCategory(
                          category.id,
                          catData.toJson(),
                        );
                      }

                      if (!mounted) {
                        return;
                      }

                      Navigator.pop(
                        context,
                      );

                      _fetchCategories();
                    } catch (e) {
                      setDialogState(
                            () {
                          isUploading =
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
      ),
    );
  }

  // =====================================================
  // DELETE
  // =====================================================

  Future<void> _deleteCategory(
      String id,
      ) async {
    final confirmed =
    await showDialog<bool>(
      context: context,

      builder:
          (context) => AlertDialog(
        title: const Text(
          'Delete Category?',
        ),

        content: const Text(
          'This action cannot be undone.',
        ),

        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(
                context,
                false,
              );
            },
            child: const Text(
              'Cancel',
            ),
          ),

          TextButton(
            onPressed: () {
              Navigator.pop(
                context,
                true,
              );
            },

            child: const Text(
              'Delete',
              style: TextStyle(
                color: Colors.red,
              ),
            ),
          ),
        ],
      ),
    );

    if (confirmed == true) {
      try {
        await _repository
            .deleteCategory(id);

        _fetchCategories();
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
                    'Service Categories',
                    style: TextStyle(
                      fontSize: 28,
                      fontWeight:
                      FontWeight.bold,
                      color:
                      Color(0xFF111827),
                    ),
                  ),

                  SizedBox(
                    height: 4,
                  ),

                  Text(
                    'Manage service pillars',
                    style: TextStyle(
                      color:
                      Color(0xFF6B7280),
                      fontSize: 16,
                    ),
                  ),
                ],
              ),

              SizedBox(
                width: 200,

                child: AppButton(
                  text:
                  'Add Category',
                  icon: Icons.add,
                  onPressed:
                      () =>
                      _showCategoryDialog(),
                ),
              ),
            ],
          ),

          const SizedBox(height: 40),

          // ===============================================
          // SEARCH
          // ===============================================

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
                    'Search categories...',
                    prefixIcon:
                    Icons.search,
                    onChanged:
                    _filterCategories,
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
                  onPressed:
                  _fetchCategories,
                ),
              ],
            ),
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
                  : _filteredCategories
                  .isEmpty
                  ? const Center(
                child: Text(
                  'No categories found',
                ),
              )
                  : SingleChildScrollView(
                child:
                DataTable(
                  columns: const [
                    DataColumn(
                      label:
                      Text(
                        'CATEGORY',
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
                  _filteredCategories
                      .map(
                        (cat) {
                      return DataRow(
                        cells: [
                          DataCell(
                            Text(
                              cat.name,
                            ),
                          ),

                          DataCell(
                            Text(
                              cat.slug ??
                                  '-',
                            ),
                          ),

                          DataCell(
                            Text(
                              cat.displayOrder
                                  .toString(),
                            ),
                          ),

                          DataCell(
                            Switch(
                              value:
                              cat.isActive,
                              onChanged:
                                  (
                                  val,
                                  ) async {
                                await _repository
                                    .updateCategory(
                                  cat.id,
                                  {
                                    'is_active':
                                    val,
                                  },
                                );

                                _fetchCategories();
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
                                    _showCategoryDialog(
                                      category:
                                      cat,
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
                                      () {
                                    _deleteCategory(
                                      cat.id,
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