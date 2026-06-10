import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';
import '../items_list_bloc.dart';
import '../items_list_event.dart';
import '../items_list_state.dart';
import 'widgets/item_card.dart';
import 'widgets/filter_bar.dart';

class ItemsListScreen extends StatelessWidget {
  const ItemsListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ItemsListBloc(
        itemRepository: context.read(),
      )..add(const ItemsListEvent.started()),
      child: const _ItemsListView(),
    );
  }
}

class _ItemsListView extends StatelessWidget {
  const _ItemsListView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.appBackgroundColor,
        elevation: 0,
        title: Text('Items', style: AppTextStyles.headlineMedium),
        actions: [
          IconButton(
            icon: const Icon(Icons.grid_on, color: AppColors.primaryColor),
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.search, color: AppColors.primaryColor),
            onPressed: () {
              _showSearch(context);
            },
          ),
          IconButton(
            icon: const Icon(Icons.settings, color: AppColors.primaryColor),
            onPressed: () {},
          ),
        ],
      ),
      body: Column(
        children: [
          const FilterBar(),
          Expanded(
            child: BlocBuilder<ItemsListBloc, ItemsListState>(
              builder: (context, state) {
                if (state is ItemsListStateLoading) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state is ItemsListStateFailure) {
                  return Center(child: Text(state.message));
                }
                if (state is ItemsListStateSuccess) {
                  if (state.filteredItems.isEmpty) {
                    return Center(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            Icons.inventory_2_outlined,
                            size: 64,
                            color: AppColors.textPlaceholder,
                          ),
                          const SizedBox(height: AppTheme.spacingMD),
                          Text(
                            'No items found',
                            style: AppTextStyles.bodyLarge,
                          ),
                          const SizedBox(height: AppTheme.spacingSM),
                          Text(
                            'Create your first item to get started',
                            style: AppTextStyles.bodyMedium,
                          ),
                        ],
                      ),
                    );
                  }
                  return ListView.builder(
                    padding: const EdgeInsets.all(AppTheme.spacingMD),
                    itemCount: state.filteredItems.length,
                    itemBuilder: (context, index) {
                      final item = state.filteredItems[index];
                      return ItemCard(
                        item: item,
                        onTap: () {
                          // Navigate to item details/edit
                        },
                        onOptionsTap: () {
                          _showItemOptions(context, item);
                        },
                      );
                    },
                  );
                }
                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
          _buildFABGroup(context),
        ],
      ),
    );
  }

  void _showSearch(BuildContext context) {
    showSearch(
      context: context,
      delegate: _ItemsSearchDelegate(),
    );
  }

  void _showItemOptions(BuildContext context, dynamic item) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: const BoxDecoration(
          color: AppColors.surfaceColor,
          borderRadius: BorderRadius.vertical(top: Radius.circular(AppTheme.radiusLG)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 40,
              height: 4,
              margin: const EdgeInsets.symmetric(vertical: AppTheme.spacingMD),
              decoration: BoxDecoration(
                color: AppColors.borderColor,
                borderRadius: BorderRadius.circular(AppTheme.radiusFull),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.edit, color: AppColors.primaryColor),
              title: const Text('Edit Item'),
              onTap: () {
                Navigator.pop(context);
                // Navigate to edit item screen
              },
            ),
            ListTile(
              leading: const Icon(Icons.copy, color: AppColors.primaryColor),
              title: const Text('Duplicate'),
              onTap: () {
                Navigator.pop(context);
                // Duplicate item logic
              },
            ),
            ListTile(
              leading: const Icon(Icons.delete_outline, color: AppColors.dangerColor),
              title: const Text('Delete', style: TextStyle(color: AppColors.dangerColor)),
              onTap: () {
                Navigator.pop(context);
                _confirmDelete(context, item);
              },
            ),
            const SizedBox(height: AppTheme.spacingMD),
          ],
        ),
      ),
    );
  }

  void _confirmDelete(BuildContext context, dynamic item) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Delete Item?'),
        content: Text('Are you sure you want to delete "${item.name}"?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Cancel'),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              context.add(ItemsListEvent.itemDeleted(item.id));
            },
            style: TextButton.styleFrom(foregroundColor: AppColors.dangerColor),
            child: const Text('Delete'),
          ),
        ],
      ),
    );
  }

  Widget _buildFABGroup(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppTheme.spacingMD),
      decoration: BoxDecoration(
        color: Colors.transparent,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.1),
            blurRadius: 8,
            offset: const Offset(0, -2),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.primaryColor,
                borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                boxShadow: AppTheme.fabShadow,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                  onTap: () {
                    // Navigate to create item
                  },
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add, color: AppColors.surfaceColor, size: 20),
                      SizedBox(width: AppTheme.spacingSM),
                      Text(
                        'Create New Item',
                        style: TextStyle(
                          color: AppColors.surfaceColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: AppTheme.spacingSM),
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              color: AppColors.secondaryDarkColor,
              shape: BoxShape.circle,
              boxShadow: AppTheme.fabShadow,
            ),
            child: IconButton(
              icon: const Icon(Icons.create_new_folder, color: AppColors.surfaceColor),
              onPressed: () {},
            ),
          ),
          const SizedBox(width: AppTheme.spacingSM),
          Expanded(
            child: Container(
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.secondaryDarkColor,
                borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                boxShadow: AppTheme.fabShadow,
              ),
              child: Material(
                color: Colors.transparent,
                child: InkWell(
                  borderRadius: BorderRadius.circular(AppTheme.radiusFull),
                  onTap: () {},
                  child: const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.folder_upload, color: AppColors.surfaceColor, size: 20),
                      SizedBox(width: AppTheme.spacingSM),
                      Text(
                        'Bulk Action',
                        style: TextStyle(
                          color: AppColors.surfaceColor,
                          fontWeight: FontWeight.w600,
                          fontSize: 14,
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
    );
  }
}

class _ItemsSearchDelegate extends SearchDelegate {
  @override
  List<String> get suggestions => [];

  @override
  Widget buildSuggestions(BuildContext context) {
    context.add(ItemsListEvent.searchQueryChanged(query));
    return const SizedBox.shrink();
  }

  @override
  Widget buildResults(BuildContext context) {
    return const SizedBox.shrink();
  }

  @override
  Widget buildLeading(BuildContext context) {
    return IconButton(
      icon: const Icon(Icons.arrow_back),
      onPressed: () => close(context, null),
    );
  }

  @override
  PreferredSizeWidget buildAppBar(BuildContext context) {
    return AppBar(
      title: TextField(
        autofocus: true,
        style: const TextStyle(color: AppColors.textPrimary),
        decoration: InputDecoration(
          hintText: 'Search items...',
          hintStyle: const TextStyle(color: AppColors.textPlaceholder),
          border: InputBorder.none,
        ),
        onChanged: (value) {
          query = value;
          showSuggestions(context);
        },
      ),
    );
  }
}
