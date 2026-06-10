import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/segmented_toggle.dart';
import '../../../domain/entities/item.dart';
import '../item_form_bloc.dart';
import '../item_form_event.dart';
import '../item_form_state.dart';
import 'widgets/item_type_toggle.dart';
import 'widgets/pricing_tab.dart';
import 'widgets/stock_tab.dart';
import 'widgets/other_tab.dart';

class CreateItemScreen extends StatefulWidget {
  const CreateItemScreen({super.key});

  @override
  State<CreateItemScreen> createState() => _CreateItemScreenState();
}

class _CreateItemScreenState extends State<CreateItemScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _itemNameController = TextEditingController();
  final _unitController = TextEditingController(text: 'PCS');
  final _salesPriceController = TextEditingController();
  final _purchasePriceController = TextEditingController();
  final _mrpController = TextEditingController();
  final _wholesalePriceController = TextEditingController();
  final _minWholesaleQtyController = TextEditingController();
  final _hsnController = TextEditingController();
  final _discountController = TextEditingController();
  final _openingStockController = TextEditingController();
  final _itemCodeController = TextEditingController();

  late TabController _tabController;
  ItemType _itemType = ItemType.product;
  String _gstRate = 'None';
  bool _lowStockAlertEnabled = false;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _itemNameController.dispose();
    _unitController.dispose();
    _salesPriceController.dispose();
    _purchasePriceController.dispose();
    _mrpController.dispose();
    _wholesalePriceController.dispose();
    _minWholesaleQtyController.dispose();
    _hsnController.dispose();
    _discountController.dispose();
    _openingStockController.dispose();
    _itemCodeController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _saveItem() {
    if (_formKey.currentState!.validate()) {
      context.read<ItemFormBloc>().add(const ItemFormEvent.saveRequested());
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all required fields correctly'),
          backgroundColor: AppColors.dangerColor,
        ),
      );
    }
  }

  void _saveAndNew() {
    _saveItem();
    // Reset form after save
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ItemFormBloc, ItemFormState>(
      listener: (context, state) {
        if (state.status == FormStatus.success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Item created successfully'),
              backgroundColor: AppColors.successColor,
            ),
          );
          context.go('/items');
        } else if (state.status == FormStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage ?? 'Failed to create item'),
              backgroundColor: AppColors.dangerColor,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('Create New Item', style: AppTextStyles.headlineMedium),
          backgroundColor: AppColors.surfaceColor,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.primaryColor),
            onPressed: () => context.pop(),
          ),
        ),
        body: Column(
          children: [
            // Top Form (Always Visible)
            Padding(
              padding: AppTheme.screenPadding,
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Item Name
                    Text('Item Name*',
                        style: AppTextStyles.labelMedium.copyWith(
                          color: AppColors.textPrimary,
                        )),
                    const SizedBox(height: AppTheme.spacingXS),
                    CustomTextField(
                      hintText: 'Ex: Kissan Fruit Jam 500 gm',
                      controller: _itemNameController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Item name is required';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        context.read<ItemFormBloc>().add(
                              ItemFormEvent.nameChanged(value),
                            );
                      },
                    ),
                    const SizedBox(height: AppTheme.spacingMD),
                    
                    // Item Type
                    Text('Item Type', style: AppTextStyles.labelMedium),
                    const SizedBox(height: AppTheme.spacingSM),
                    Row(
                      children: [
                        Expanded(
                          child: SegmentedToggle(
                            label: 'Product',
                            isSelected: _itemType == ItemType.product,
                            onTap: () {
                              setState(() => _itemType = ItemType.product);
                              context.read<ItemFormBloc>().add(
                                    const ItemFormEvent.itemTypeChanged(
                                      ItemType.product,
                                    ),
                                  );
                            },
                          ),
                        ),
                        const SizedBox(width: AppTheme.spacingMD),
                        Expanded(
                          child: SegmentedToggle(
                            label: 'Service',
                            isSelected: _itemType == ItemType.service,
                            onTap: () {
                              setState(() => _itemType = ItemType.service);
                              context.read<ItemFormBloc>().add(
                                    const ItemFormEvent.itemTypeChanged(
                                      ItemType.service,
                                    ),
                                  );
                            },
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: AppTheme.spacingMD),
            
            // Tab Bar
            TabBar(
              controller: _tabController,
              tabs: const [
                Tab(text: 'Pricing'),
                Tab(text: 'Stock'),
                Tab(text: 'Other'),
              ],
              labelColor: AppColors.primaryColor,
              unselectedLabelColor: AppColors.textSecondary,
              indicatorColor: AppColors.primaryColor,
              indicatorWeight: 3,
              isScrollable: true,
              tabAlignment: TabAlignment.start,
            ),
            
            // Tab Content
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: [
                  PricingTab(
                    unitController: _unitController,
                    salesPriceController: _salesPriceController,
                    purchasePriceController: _purchasePriceController,
                    mrpController: _mrpController,
                    wholesalePriceController: _wholesalePriceController,
                    minWholesaleQtyController: _minWholesaleQtyController,
                    hsnController: _hsnController,
                    discountController: _discountController,
                    gstRate: _gstRate,
                    onGstRateChanged: (rate) {
                      setState(() => _gstRate = rate);
                      context.read<ItemFormBloc>().add(
                            ItemFormEvent.gstRateChanged(rate),
                          );
                    },
                  ),
                  StockTab(
                    openingStockController: _openingStockController,
                    itemCodeController: _itemCodeController,
                    lowStockAlertEnabled: _lowStockAlertEnabled,
                    onLowStockAlertToggled: (enabled) {
                      setState(() => _lowStockAlertEnabled = enabled);
                      context.read<ItemFormBloc>().add(
                            ItemFormEvent.lowStockAlertToggled(enabled),
                          );
                    },
                  ),
                  const OtherTab(),
                ],
              ),
            ),
            
            // Footer
            Container(
              padding: const EdgeInsets.all(AppTheme.spacingMD),
              decoration: BoxDecoration(
                color: AppColors.surfaceColor,
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.12),
                    blurRadius: 8,
                    offset: const Offset(0, -2),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        TextButton(
                          onPressed: _saveAndNew,
                          child: Text(
                            'Save & New',
                            style: AppTextStyles.buttonMedium.copyWith(
                              color: AppColors.primaryColor,
                            ),
                          ),
                        ),
                        Text(
                          'Create New Item',
                          style: AppTextStyles.captionSmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: AppTheme.spacingMD),
                  Expanded(
                    flex: 2,
                    child: PrimaryButton(
                      text: 'Save',
                      onPressed: _saveItem,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
