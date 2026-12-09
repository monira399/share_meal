import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';
import 'package:share_meal/shared/widgets/custom_button.dart';
import 'package:share_meal/shared/widgets/responsive_content.dart';

import '../../../../core/utils/responsive_helper.dart';
import '../widgets/app_snack_bar.dart';

class DonorPostFoodScreen extends StatefulWidget {
  const DonorPostFoodScreen({super.key});

  static const String name = '/donor_post_food';

  @override
  State<DonorPostFoodScreen> createState() => _DonorPostFoodScreenState();
}

class _DonorPostFoodScreenState extends State<DonorPostFoodScreen> {
  final _formKey = GlobalKey<FormState>();

  final _foodTitleController = TextEditingController();
  final _descriptionController = TextEditingController();
  final _locationController = TextEditingController();

  String? _selectedQuantity;

  final List<String> _quantityOptions = [
    '1–2 people',
    '3–5 people',
    '6–10 people',
    '10+ people',
  ];

  void _submitDonation() {
    if (!_formKey.currentState!.validate()) {
      return;
    }

    FocusScope.of(context).unfocus();

    AppSnackBar.show(
      context,
      message: 'Form validated successfully!',
      type: SnackBarType.success,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: AppBar(
        title: const Text('Post Food Donation'),
        leading: IconButton(
          onPressed: () => Navigator.pop(context),
          icon: const Icon(Icons.arrow_back_ios_new_rounded),
        ),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: ResponsiveContent(
            maxWidth: 650,
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _buildFoodIllustration(context),

                  const SizedBox(height: 24),

                  Text(
                    'Add Food Details',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                      fontWeight: FontWeight.w700,
                      color: AppColors.primaryColor,
                    ),
                  ),

                  const SizedBox(height: 20),

                  _buildFieldLabel('Food Title *'),
                  const SizedBox(height: 8),

                  TextFormField(
                    controller: _foodTitleController,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      hintText: 'e.g. Fresh Rice & Curry',
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter food title';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 18),

                  _buildFieldLabel('Description (Optional)'),
                  const SizedBox(height: 8),

                  TextFormField(
                    controller: _descriptionController,
                    maxLines: 3,
                    minLines: 3,
                    textCapitalization: TextCapitalization.sentences,
                    decoration: const InputDecoration(
                      hintText: 'Tell something about the food...',
                      alignLabelWithHint: true,
                    ),
                  ),

                  const SizedBox(height: 18),

                  _buildFieldLabel('Quantity *'),
                  const SizedBox(height: 8),

                  DropdownButtonFormField<String>(
                    value: _selectedQuantity,
                    isExpanded: true,
                    decoration: const InputDecoration(
                      hintText: 'Select food quantity',
                    ),
                    items: _quantityOptions.map((quantity) {
                      return DropdownMenuItem<String>(
                        value: quantity,
                        child: Text(quantity),
                      );
                    }).toList(),
                    onChanged: (value) {
                      setState(() {
                        _selectedQuantity = value;
                      });
                    },
                    validator: (value) {
                      if (value == null) {
                        return 'Please select food quantity';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 18),

                  _buildFieldLabel('Pickup Location *'),
                  const SizedBox(height: 8),

                  TextFormField(
                    controller: _locationController,
                    textCapitalization: TextCapitalization.words,
                    decoration: InputDecoration(
                      hintText: 'Enter pickup location',
                      suffixIcon: Icon(
                        Icons.location_on_outlined,
                        color: AppColors.primaryColor,
                      ),
                    ),
                    validator: (value) {
                      if (value == null || value.trim().isEmpty) {
                        return 'Please enter pickup location';
                      }
                      return null;
                    },
                  ),

                  const SizedBox(height: 28),

                  CustomButton(
                    text: 'Post Donation',
                    icon: Icons.volunteer_activism_outlined,
                    onPressed: _submitDonation,
                    backgroundColor: AppColors.highlightColor,
                    foregroundColor: AppColors.primaryColor,
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildFoodIllustration(BuildContext context) {
    final illustrationSize = ResponsiveHelper.responsiveValue(
      context,
      mobile: 150,
      tablet: 180,
      desktop: 190,
    );

    return Center(
      child: Container(
        height: illustrationSize,
        width: illustrationSize,
        decoration: BoxDecoration(
          color: AppColors.surfaceColor,
          borderRadius: BorderRadius.circular(24),
        ),
        child: Stack(
          alignment: Alignment.center,
          children: [
            Icon(
              Icons.volunteer_activism_rounded,
              size: illustrationSize * 0.55,
              color: AppColors.primaryColor,
            ),
            Positioned(
              bottom: 18,
              child: Icon(
                Icons.favorite,
                color: AppColors.highlightColor,
                size: illustrationSize * 0.18,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFieldLabel(String label) {
    return Text(
      label,
      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
        fontWeight: FontWeight.w600,
        color: AppColors.primaryColor,
      ),
    );
  }

  @override
  void dispose() {
    _foodTitleController.dispose();
    _descriptionController.dispose();
    _locationController.dispose();
    super.dispose();
  }
}
