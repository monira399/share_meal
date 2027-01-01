
import 'package:flutter/material.dart';
import 'package:share_meal/features/seeker/presentation/widget/address/seeker_address_card.dart';
import 'package:share_meal/features/seeker/presentation/widget/address/seeker_address_empty_state.dart';
import 'package:share_meal/features/seeker/presentation/widget/address/seeker_address_form_screen.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../../donor/presentation/widgets/app_snack_bar.dart';
import '../../models/seeker_address.dart';

class SeekerAddressScreen extends StatefulWidget {
  const SeekerAddressScreen({super.key});

  static const String name = '/seeker-address';

  @override
  State<SeekerAddressScreen> createState() =>
      _SeekerAddressScreenState();
}

class _SeekerAddressScreenState extends State<SeekerAddressScreen> {
  final List<SeekerAddress> _addresses = [
    const SeekerAddress(
      id: '1',
      title: 'Home',
      fullAddress: 'Tangail Sadar, Tangail, Bangladesh',
      phone: '+8801XXXXXXXXX',
      isDefault: true,
    ),
    const SeekerAddress(
      id: '2',
      title: 'Work',
      fullAddress: 'Dhaka, Bangladesh',
      phone: '+8801XXXXXXXXX',
    ),
  ];

  void _setDefault(SeekerAddress selected) {
    setState(() {
      for (var i = 0; i < _addresses.length; i++) {
        _addresses[i] = _addresses[i].copyWith(
          isDefault: _addresses[i].id == selected.id,
        );
      }
    });
  }

  void _deleteAddress(SeekerAddress address) {
    setState(() {
      _addresses.removeWhere(
            (item) => item.id == address.id,
      );

      if (address.isDefault && _addresses.isNotEmpty) {
        _addresses[0] = _addresses[0].copyWith(
          isDefault: true,
        );
      }
    });

    AppSnackBar.show(
      context,
      message: 'Address deleted successfully!',
      type: SnackBarType.success,
    );
  }

  Future<void> _showAddressForm([SeekerAddress? address]) async {
    final result = await Navigator.push<SeekerAddress>(
      context,
      MaterialPageRoute<SeekerAddress>(
        builder: (_) => SeekerAddressFormScreen(
          address: address,
        ),
      ),
    );

    if (!mounted || result == null) return;

    setState(() {
      final index = _addresses.indexWhere(
            (item) => item.id == result.id,
      );

      if (index != -1) {
        _addresses[index] = result;
      } else {
        _addresses.add(result);
      }

      if (result.isDefault || _addresses.length == 1) {
        for (var i = 0; i < _addresses.length; i++) {
          _addresses[i] = _addresses[i].copyWith(
            isDefault: _addresses[i].id == result.id,
          );
        }
      }
    });

    AppSnackBar.show(
      context,
      message: address == null
          ? 'Address added successfully!'
          : 'Address updated successfully!',
      type: SnackBarType.success,
    );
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
      appBar: const CustomAppBar(title: 'My Address'),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 800),
          child: _addresses.isEmpty
              ? SeekerAddressEmptyState(
            onAddAddress: () => _showAddressForm(),
          )
              : ListView(
            padding: EdgeInsets.all(padding),
            children: [
              const Text(
                'Your Saved Addresses',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Manage your food pickup locations.',
                style: TextStyle(
                  color: AppColors.secondaryTextColor,
                ),
              ),
              const SizedBox(height: 20),
              ..._addresses.map(
                    (address) => Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: SeekerAddressCard(
                    address: address,
                    onEdit: () => _showAddressForm(address),
                    onDelete: () => _deleteAddress(address),
                    onSetDefault: () => _setDefault(address),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              CustomButton(
                text: 'Add New Address',
                icon: Icons.add_location_alt_outlined,
                backgroundColor: AppColors.highlightColor,
                foregroundColor: AppColors.primaryColor,
                onPressed: () => _showAddressForm(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
