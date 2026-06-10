import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/custom_text_field.dart';
import '../../../core/widgets/primary_button.dart';
import '../../../core/widgets/segmented_toggle.dart';
import '../../../core/widgets/info_banner.dart';
import '../../../domain/entities/party.dart';
import '../../../domain/entities/address.dart';
import 'party_form_bloc.dart';
import 'party_form_event.dart';
import 'party_form_state.dart';
import 'widgets/party_type_toggle.dart';
import 'widgets/business_info_tab.dart';
import 'widgets/credit_info_tab.dart';
import 'widgets/other_details_tab.dart';
import 'widgets/gst_autofill_banner.dart';

class CreatePartyScreen extends StatefulWidget {
  const CreatePartyScreen({super.key});

  @override
  State<CreatePartyScreen> createState() => _CreatePartyScreenState();
}

class _CreatePartyScreenState extends State<CreatePartyScreen>
    with SingleTickerProviderStateMixin {
  final _formKey = GlobalKey<FormState>();
  final _partyNameController = TextEditingController();
  final _contactNumberController = TextEditingController();
  final _gstNumberController = TextEditingController();
  final _panNumberController = TextEditingController();
  final _openingBalanceController = TextEditingController();
  final _creditLimitController = TextEditingController();
  final _contactPersonNameController = TextEditingController();
  final _contactPersonPhoneController = TextEditingController();
  final _contactPersonEmailController = TextEditingController();

  late TabController _tabController;
  PartyType _partyType = PartyType.customer;
  BalanceType _balanceType = BalanceType.iReceive;
  bool _showGstBanner = true;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 3, vsync: this);
  }

  @override
  void dispose() {
    _partyNameController.dispose();
    _contactNumberController.dispose();
    _gstNumberController.dispose();
    _panNumberController.dispose();
    _openingBalanceController.dispose();
    _creditLimitController.dispose();
    _contactPersonNameController.dispose();
    _contactPersonPhoneController.dispose();
    _contactPersonEmailController.dispose();
    _tabController.dispose();
    super.dispose();
  }

  void _saveParty() {
    if (_formKey.currentState!.validate()) {
      context.read<PartyFormBloc>().add(const PartyFormEvent.saveRequested());
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please fill all required fields correctly'),
          backgroundColor: AppColors.dangerColor,
        ),
      );
    }
  }

  void _showBillingAddressModal() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => Container(
        decoration: BoxDecoration(
          color: AppColors.surfaceColor,
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(AppTheme.radiusXL),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Header
            Container(
              padding: const EdgeInsets.all(AppTheme.spacingMD),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text('Add Billing Address', style: AppTextStyles.titleLarge),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () => Navigator.pop(context),
                  ),
                ],
              ),
            ),
            const Divider(height: 1),
            
            // Form
            Padding(
              padding: const EdgeInsets.only(
                left: AppTheme.spacingMD,
                right: AppTheme.spacingMD,
                bottom: AppTheme.spacingMD,
                top: AppTheme.spacingMD,
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Street Address
                  Text('Street Address*',
                      style: AppTextStyles.labelMedium.copyWith(
                        color: AppColors.textPrimary,
                      )),
                  const SizedBox(height: AppTheme.spacingXS),
                  CustomTextField(
                    hintText: 'Ex: 15, Hill View Apt, Lbsm Marg, Vikhroli, Mumb',
                    maxLines: 2,
                  ),
                  const SizedBox(height: AppTheme.spacingMD),
                  
                  // State & Pincode
                  Row(
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('State', style: AppTextStyles.labelMedium),
                            const SizedBox(height: AppTheme.spacingXS),
                            // CustomDropdown placeholder
                            Container(
                              padding: const EdgeInsets.symmetric(
                                horizontal: AppTheme.spacingMD,
                                vertical: AppTheme.spacingSM,
                              ),
                              decoration: BoxDecoration(
                                color: const Color(0xFFF3F4F6),
                                borderRadius: BorderRadius.circular(
                                  AppTheme.radiusSM,
                                ),
                              ),
                              child: Row(
                                children: [
                                  Text('Select State',
                                      style: AppTextStyles.bodyMedium),
                                  const Spacer(),
                                  const Icon(Icons.keyboard_arrow_down,
                                      size: 20),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: AppTheme.spacingMD),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Pincode', style: AppTextStyles.labelMedium),
                            const SizedBox(height: AppTheme.spacingXS),
                            CustomTextField(
                              hintText: 'Ex: 560076',
                              keyboardType: TextInputType.number,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: AppTheme.spacingMD),
                  
                  // City
                  Text('City', style: AppTextStyles.labelMedium),
                  const SizedBox(height: AppTheme.spacingXS),
                  CustomTextField(
                    hintText: 'Ex: Bengaluru',
                  ),
                ],
              ),
            ),
            
            // Save Button
            Padding(
              padding: const EdgeInsets.all(AppTheme.spacingMD),
              child: PrimaryButton(
                text: 'Save',
                onPressed: () {
                  // Save address logic
                  Navigator.pop(context);
                },
              ),
            ),
            SizedBox(height: MediaQuery.of(context).viewInsets.bottom),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<PartyFormBloc, PartyFormState>(
      listener: (context, state) {
        if (state.status == FormStatus.success) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Party created successfully'),
              backgroundColor: AppColors.successColor,
            ),
          );
          context.go('/parties');
        } else if (state.status == FormStatus.failure) {
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(
              content: Text(state.errorMessage ?? 'Failed to create party'),
              backgroundColor: AppColors.dangerColor,
            ),
          );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text('Create Party', style: AppTextStyles.headlineMedium),
          backgroundColor: AppColors.surfaceColor,
          elevation: 0,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back, color: AppColors.primaryColor),
            onPressed: () => context.pop(),
          ),
        ),
        body: Column(
          children: [
            // GST Autofill Banner
            if (_showGstBanner) ...[
              GstAutofillBanner(
                onAddPressed: () {
                  // Show GST input dialog
                },
                onDismiss: () {
                  setState(() => _showGstBanner = false);
                },
              ),
              const Divider(height: 1),
            ],
            
            // Top Form
            Padding(
              padding: AppTheme.screenPadding,
              child: Form(
                key: _formKey,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Party Name
                    Text('Party Name*',
                        style: AppTextStyles.labelMedium.copyWith(
                          color: AppColors.textPrimary,
                        )),
                    const SizedBox(height: AppTheme.spacingXS),
                    CustomTextField(
                      hintText: 'Ex: Ankit Mishra',
                      controller: _partyNameController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Party name is required';
                        }
                        return null;
                      },
                      onChanged: (value) {
                        context.read<PartyFormBloc>().add(
                              PartyFormEvent.nameChanged(value),
                            );
                      },
                    ),
                    const SizedBox(height: AppTheme.spacingMD),
                    
                    // Contact Number & Party Type
                    Row(
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Contact Number',
                                  style: AppTextStyles.labelMedium),
                              const SizedBox(height: AppTheme.spacingXS),
                              CustomTextField(
                                hintText: 'Ex: 9876543210',
                                controller: _contactNumberController,
                                keyboardType: TextInputType.phone,
                                onChanged: (value) {
                                  context.read<PartyFormBloc>().add(
                                        PartyFormEvent.contactNumberChanged(
                                          value,
                                        ),
                                      );
                                },
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: AppTheme.spacingMD),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('Party Type',
                                  style: AppTextStyles.labelMedium),
                              const SizedBox(height: AppTheme.spacingSM),
                              Row(
                                children: [
                                  Expanded(
                                    child: SegmentedToggle(
                                      label: 'Customer',
                                      isSelected: _partyType ==
                                          PartyType.customer,
                                      onTap: () {
                                        setState(() {
                                          _partyType = PartyType.customer;
                                        });
                                        context.read<PartyFormBloc>().add(
                                              const PartyFormEvent
                                                  .partyTypeChanged(
                                                PartyType.customer,
                                              ),
                                            );
                                      },
                                    ),
                                  ),
                                  const SizedBox(width: AppTheme.spacingSM),
                                  Expanded(
                                    child: SegmentedToggle(
                                      label: 'Supplier',
                                      isSelected: _partyType ==
                                          PartyType.supplier,
                                      onTap: () {
                                        setState(() {
                                          _partyType = PartyType.supplier;
                                        });
                                        context.read<PartyFormBloc>().add(
                                              const PartyFormEvent
                                                  .partyTypeChanged(
                                                PartyType.supplier,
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
                Tab(text: 'Business Info'),
                Tab(text: 'Credit Info'),
                Tab(text: 'Other Details'),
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
                  BusinessInfoTab(
                    gstController: _gstNumberController,
                    panController: _panNumberController,
                    onBillingAddressTap: _showBillingAddressModal,
                  ),
                  CreditInfoTab(
                    openingBalanceController: _openingBalanceController,
                    creditLimitController: _creditLimitController,
                    balanceType: _balanceType,
                    onBalanceTypeChanged: (type) {
                      setState(() => _balanceType = type);
                      context.read<PartyFormBloc>().add(
                            PartyFormEvent.balanceTypeChanged(type),
                          );
                    },
                  ),
                  OtherDetailsTab(
                    contactPersonNameController: _contactPersonNameController,
                    contactPersonPhoneController: _contactPersonPhoneController,
                    contactPersonEmailController: _contactPersonEmailController,
                  ),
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
              child: PrimaryButton(
                text: 'Save',
                onPressed: _saveParty,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
