
import 'package:flutter/material.dart';
import 'package:share_meal/features/seeker/presentation/widget/address/seeker_address_field.dart';

import '../../../../../app/theme/app_colors.dart';
import '../../../../../core/utils/responsive_helper.dart';
import '../../../../../shared/widgets/custom_app_bar.dart';
import '../../../../../shared/widgets/custom_button.dart';

import '../../../models/seeker_address.dart';


class SeekerAddressFormScreen extends StatefulWidget {
  const SeekerAddressFormScreen({
    super.key,
    this.address,
  });

  final SeekerAddress? address;

  @override
  State<SeekerAddressFormScreen> createState() =>
      _SeekerAddressFormScreenState();
}

class _SeekerAddressFormScreenState
    extends State<SeekerAddressFormScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _addressController;
  late final TextEditingController _phoneController;

  late String _title;
  late bool _isDefault;

  bool get _isEditing => widget.address != null;

  @override
  void initState() {
    super.initState();

    final address = widget.address;

    _title = address?.title ?? 'Home';
    _addressController = TextEditingController(
      text: address?.fullAddress ?? '',
    );
    _phoneController = TextEditingController(
      text: address?.phone ?? '',
    );
    _isDefault = address?.isDefault ?? false;
  }

  @override
  void dispose() {
    _addressController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  void _saveAddress() {
    if (!_formKey.currentState!.validate()) return;

    final address = SeekerAddress(
      id: widget.address?.id ??
          DateTime.now().microsecondsSinceEpoch.toString(),
      title: _title,
      fullAddress: _addressController.text.trim(),
      phone: _phoneController.text.trim(),
      isDefault: _isDefault,
    );

    Navigator.pop(context, address);
  }

  @override
  Widget build(BuildContext context) {
    final padding = ResponsiveHelper.responsiveValue(
      context,
      mobile: 16.0,
      tablet: 28.0,
      desktop: 36.0,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: CustomAppBar(
        title: _isEditing ? 'Edit Address' : 'Add Address',
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 650),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: EdgeInsets.all(padding),
              children: [
                const Text(
                  'Address Information',
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 20),
                const Text(
                  'Address Type',
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 8),
                DropdownButtonFormField<String>(
                  value: _title,
                  decoration: InputDecoration(
                    prefixIcon: const Icon(
                      Icons.home_outlined,
                      color: AppColors.secondaryColor,
                    ),
                    filled: true,
                    fillColor: AppColors.whiteColor,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                  items: ['Home', 'Work', 'Other']
                      .map(
                        (title) => DropdownMenuItem(
                      value: title,
                      child: Text(title),
                    ),
                  )
                      .toList(),
                  onChanged: (value) {
                    if (value != null) {
                      setState(() => _title = value);
                    }
                  },
                ),
                const SizedBox(height: 18),
                SeekerAddressField(
                  label: 'Full Address',
                  controller: _addressController,
                  icon: Icons.location_on_outlined,
                  maxLines: 3,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your full address';
                    }
                    if (value.trim().length < 8) {
                      return 'Please enter a more detailed address';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 18),
                SeekerAddressField(
                  label: 'Phone Number',
                  controller: _phoneController,
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  validator: (value) {
                    if (value == null || value.trim().isEmpty) {
                      return 'Please enter your phone number';
                    }
                    if (value.trim().length < 10) {
                      return 'Please enter a valid phone number';
                    }
                    return null;
                  },
                ),
                const SizedBox(height: 16),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  activeThumbColor: AppColors.highlightColor,
                  activeTrackColor: AppColors.primaryColor,
                  title: const Text(
                    'Set as Default Address',
                    style: TextStyle(
                      color: AppColors.primaryColor,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  subtitle: const Text(
                    'Use this address as your primary location',
                    style: TextStyle(
                      color: AppColors.secondaryTextColor,
                      fontSize: 12,
                    ),
                  ),
                  value: _isDefault,
                  onChanged: (value) {
                    setState(() => _isDefault = value);
                  },
                ),
                const SizedBox(height: 24),
                CustomButton(
                  text: _isEditing ? 'Update Address' : 'Save Address',
                  backgroundColor: AppColors.highlightColor,
                  foregroundColor: AppColors.primaryColor,
                  icon: Icons.location_on_outlined,
                  onPressed: _saveAddress,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
