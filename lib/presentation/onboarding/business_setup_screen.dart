import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';
import '../../core/theme/app_theme.dart';
import '../../core/widgets/custom_text_field.dart';
import '../../core/widgets/primary_button.dart';
import '../../data/datasources/local/database_service.dart';
import '../../data/database/app_database.dart';

class BusinessSetupScreen extends StatefulWidget {
  const BusinessSetupScreen({Key? key}) : super(key: key);
  
  @override
  State<BusinessSetupScreen> createState() => _BusinessSetupScreenState();
}

class _BusinessSetupScreenState extends State<BusinessSetupScreen> {
  final _formKey = GlobalKey<FormState>();
  final _businessNameController = TextEditingController();
  final _contactNumberController = TextEditingController();
  final _emailController = TextEditingController();
  final _gstNumberController = TextEditingController();
  final _panNumberController = TextEditingController();
  final _streetController = TextEditingController();
  final _cityController = TextEditingController();
  final _stateController = TextEditingController();
  final _pincodeController = TextEditingController();
  
  bool _isLoading = false;
  
  @override
  void dispose() {
    _businessNameController.dispose();
    _contactNumberController.dispose();
    _emailController.dispose();
    _gstNumberController.dispose();
    _panNumberController.dispose();
    _streetController.dispose();
    _cityController.dispose();
    _stateController.dispose();
    _pincodeController.dispose();
    super.dispose();
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.appBackgroundColor,
      appBar: AppBar(
        backgroundColor: AppColors.surfaceColor,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Text('Setup Your Business', style: AppTextStyles.headlineMedium),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppTheme.spacingMD),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Welcome Message
              Container(
                padding: const EdgeInsets.all(AppTheme.spacingLG),
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [AppColors.primaryColor, AppColors.primaryLight],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(AppTheme.radiusMD),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Icon(Icons.business, size: 48, color: AppColors.surfaceColor),
                    const SizedBox(height: AppTheme.spacingSM),
                    Text(
                      'Welcome!',
                      style: AppTextStyles.headlineLarge.copyWith(color: AppColors.surfaceColor),
                    ),
                    const SizedBox(height: AppTheme.spacingXS),
                    Text(
                      'Let\'s set up your business to get started',
                      style: AppTextStyles.bodyMedium.copyWith(color: AppColors.surfaceColor.withOpacity(0.9)),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: AppTheme.spacingXL),
              
              // Business Information Section
              Text('Business Information', style: AppTextStyles.titleLarge),
              const SizedBox(height: AppTheme.spacingMD),
              
              CustomTextField(
                labelText: 'Business Name*',
                hintText: 'Ex: Janhavi Masala & Enterprises',
                controller: _businessNameController,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Business name is required';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: AppTheme.spacingMD),
              
              CustomTextField(
                labelText: 'Contact Number*',
                hintText: 'Ex: 9876543210',
                controller: _contactNumberController,
                keyboardType: TextInputType.phone,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Contact number is required';
                  }
                  if (!RegExp(r'^[6-9][0-9]{9}$').hasMatch(value)) {
                    return 'Enter valid 10-digit mobile number';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: AppTheme.spacingMD),
              
              CustomTextField(
                labelText: 'Email (Optional)',
                hintText: 'Ex: business@example.com',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
              ),
              
              const SizedBox(height: AppTheme.spacingLG),
              
              // Tax Information Section
              Text('Tax Information (Optional)', style: AppTextStyles.titleLarge),
              const SizedBox(height: AppTheme.spacingMD),
              
              CustomTextField(
                labelText: 'GST Number',
                hintText: 'Ex: 24AAACC1206D1ZM',
                controller: _gstNumberController,
              ),
              
              const SizedBox(height: AppTheme.spacingMD),
              
              CustomTextField(
                labelText: 'PAN Number',
                hintText: 'Ex: AAACC1206D',
                controller: _panNumberController,
              ),
              
              const SizedBox(height: AppTheme.spacingLG),
              
              // Address Section
              Text('Business Address', style: AppTextStyles.titleLarge),
              const SizedBox(height: AppTheme.spacingMD),
              
              CustomTextField(
                labelText: 'Street Address*',
                hintText: 'Ex: 15, Hill View Apt, Lbsm Marg',
                controller: _streetController,
                maxLines: 2,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Street address is required';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: AppTheme.spacingMD),
              
              Row(
                children: [
                  Expanded(
                    child: CustomTextField(
                      labelText: 'City*',
                      hintText: 'Ex: Mumbai',
                      controller: _cityController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Required';
                        }
                        return null;
                      },
                    ),
                  ),
                  const SizedBox(width: AppTheme.spacingMD),
                  Expanded(
                    child: CustomTextField(
                      labelText: 'State*',
                      hintText: 'Ex: Maharashtra',
                      controller: _stateController,
                      validator: (value) {
                        if (value == null || value.isEmpty) {
                          return 'Required';
                        }
                        return null;
                      },
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: AppTheme.spacingMD),
              
              CustomTextField(
                labelText: 'Pincode*',
                hintText: 'Ex: 400001',
                controller: _pincodeController,
                keyboardType: TextInputType.number,
                validator: (value) {
                  if (value == null || value.isEmpty) {
                    return 'Pincode is required';
                  }
                  if (!RegExp(r'^[1-9][0-9]{5}$').hasMatch(value)) {
                    return 'Enter valid 6-digit pincode';
                  }
                  return null;
                },
              ),
              
              const SizedBox(height: AppTheme.spacingXL),
              
              // Save Button
              if (_isLoading)
                const Center(child: CircularProgressIndicator())
              else
                PrimaryButton(
                  text: 'Complete Setup',
                  onPressed: _saveBusiness,
                ),
              
              const SizedBox(height: AppTheme.spacingXL),
            ],
          ),
        ),
      ),
    );
  }
  
  Future<void> _saveBusiness() async {
    if (!_formKey.currentState!.validate()) {
      return;
    }
    
    setState(() => _isLoading = true);
    
    try {
      final business = IsarBusiness(
        businessId: DateTime.now().millisecondsSinceEpoch.toString(),
        name: _businessNameController.text.trim(),
        contactNumber: _contactNumberController.text.trim(),
        email: _emailController.text.trim().isEmpty ? null : _emailController.text.trim(),
        gstNumber: _gstNumberController.text.trim().isEmpty ? null : _gstNumberController.text.trim(),
        panNumber: _panNumberController.text.trim().isEmpty ? null : _panNumberController.text.trim(),
        address: {
          'street': _streetController.text.trim(),
          'city': _cityController.text.trim(),
          'state': _stateController.text.trim(),
          'pincode': _pincodeController.text.trim(),
        },
        logoPath: null,
        createdAt: DateTime.now(),
      );
      
      await DatabaseService.saveBusiness(business);
      
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Business setup completed!'),
            backgroundColor: AppColors.successColor,
          ),
        );
        
        // Navigate to dashboard
        context.go('/dashboard');
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text('Error: ${e.toString()}'),
            backgroundColor: AppColors.dangerColor,
          ),
        );
      }
    } finally {
      if (mounted) {
        setState(() => _isLoading = false);
      }
    }
  }
}
