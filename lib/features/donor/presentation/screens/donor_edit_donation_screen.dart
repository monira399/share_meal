
import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../widgets/app_snack_bar.dart';

class DonorEditDonationScreen extends StatefulWidget {
  const DonorEditDonationScreen({super.key});

  static const String name = '/donor_edit_donation';

  @override
  State<DonorEditDonationScreen> createState() =>
      _DonorEditDonationScreenState();
}

class _DonorEditDonationScreenState
    extends State<DonorEditDonationScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _foodNameController;
  late final TextEditingController _descriptionController;
  late final TextEditingController _quantityController;
  late final TextEditingController _locationController;

  String _selectedCategory = 'Cooked Food';
  String _pickupDate = '08 December 2026';
  String _pickupTime = '10:00 AM - 2:00 PM';

  final List<String> _categories = [
    'Cooked Food',
    'Fruits',
    'Vegetables',
    'Bakery',
    'Packaged Food',
    'Other',
  ];

  @override
  void initState() {
    super.initState();

    // Demo data: later these values will come from the donation model.
    _foodNameController = TextEditingController(
      text: 'Fresh Vegetable Rice',
    );

    _descriptionController = TextEditingController(
      text: 'Freshly prepared homemade food. '
          'Properly packed and ready for pickup. '
          'Please collect within the given pickup time.',
    );

    _quantityController = TextEditingController(text: '5');

    _locationController = TextEditingController(
      text: 'Madhupur, Tangail',
    );
  }

  @override
  void dispose() {
    _foodNameController.dispose();
    _descriptionController.dispose();
    _quantityController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = ResponsiveHelper.responsiveSpacing(
      context,
      mobile: 16,
      tablet: 24,
      desktop: 28,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const CustomAppBar(
        title: 'Edit Donation',
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.all(horizontalPadding),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildIntro(),
                const SizedBox(height: 22),

                _buildSectionTitle('Food Information'),
                const SizedBox(height: 14),

                _buildLabel('Food Name'),
                _buildTextField(
                  controller: _foodNameController,
                  hint: 'Enter food name',
                  icon: Icons.restaurant_outlined,
                ),
                const SizedBox(height: 16),

                _buildLabel('Food Category'),
                _buildCategoryDropdown(),
                const SizedBox(height: 16),

                _buildLabel('Food Description'),
                _buildTextField(
                  controller: _descriptionController,
                  hint: 'Describe your food',
                  icon: Icons.description_outlined,
                  maxLines: 4,
                ),
                const SizedBox(height: 16),

                _buildLabel('Available Quantity'),
                _buildTextField(
                  controller: _quantityController,
                  hint: 'Enter quantity',
                  icon: Icons.inventory_2_outlined,
                  keyboardType: TextInputType.number,
                ),

                const SizedBox(height: 24),
                _buildSectionTitle('Pickup Information'),
                const SizedBox(height: 14),

                _buildLabel('Pickup Location'),
                _buildTextField(
                  controller: _locationController,
                  hint: 'Enter pickup location',
                  icon: Icons.location_on_outlined,
                ),
                const SizedBox(height: 16),

                _buildLabel('Pickup Date'),
                _buildPickerField(
                  icon: Icons.calendar_today_outlined,
                  value: _pickupDate,
                  onTap: _selectPickupDate,
                ),
                const SizedBox(height: 16),

                _buildLabel('Pickup Time'),
                _buildPickerField(
                  icon: Icons.access_time_outlined,
                  value: _pickupTime,
                  onTap: _selectPickupTime,
                ),

                const SizedBox(height: 28),
                _buildSaveButton(),
                const SizedBox(height: 12),
                _buildCancelButton(),
                const SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildIntro() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: const Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.edit_note_outlined,
            color: AppColors.primaryColor,
            size: 28,
          ),
          SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Update Your Donation',
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'Make changes to your food details and pickup information.',
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.5,
                    color: AppColors.secondaryTextColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 17,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryColor,
      ),
    );
  }

  Widget _buildLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Text(
        label,
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: AppColors.primaryColor,
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String hint,
    required IconData icon,
    int maxLines = 1,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: keyboardType,
      style: const TextStyle(
        fontSize: 14,
        color: AppColors.primaryColor,
      ),
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(
          icon,
          color: AppColors.secondaryColor,
          size: 21,
        ),
        filled: true,
        fillColor: AppColors.whiteColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 15,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.borderColor,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.borderColor,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.primaryColor,
            width: 1.5,
          ),
        ),
      ),
      validator: (value) {
        if (value == null || value.trim().isEmpty) {
          return 'This field is required';
        }

        if (controller == _quantityController) {
          final quantity = int.tryParse(value.trim());

          if (quantity == null || quantity <= 0) {
            return 'Enter a valid quantity';
          }
        }

        return null;
      },
    );
  }

  Widget _buildCategoryDropdown() {
    return DropdownButtonFormField<String>(
      initialValue: _selectedCategory,
      decoration: InputDecoration(
        prefixIcon: const Icon(
          Icons.category_outlined,
          color: AppColors.secondaryColor,
        ),
        filled: true,
        fillColor: AppColors.whiteColor,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 14,
        ),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.borderColor,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.borderColor,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12),
          borderSide: const BorderSide(
            color: AppColors.primaryColor,
            width: 1.5,
          ),
        ),
      ),
      items: _categories.map((category) {
        return DropdownMenuItem(
          value: category,
          child: Text(category),
        );
      }).toList(),
      onChanged: (value) {
        if (value != null) {
          setState(() {
            _selectedCategory = value;
          });
        }
      },
    );
  }

  Widget _buildPickerField({
    required IconData icon,
    required String value,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(
          horizontal: 14,
          vertical: 16,
        ),
        decoration: BoxDecoration(
          color: AppColors.whiteColor,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: AppColors.borderColor,
          ),
        ),
        child: Row(
          children: [
            Icon(
              icon,
              color: AppColors.secondaryColor,
              size: 21,
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                value,
                style: const TextStyle(
                  fontSize: 14,
                  color: AppColors.primaryColor,
                ),
              ),
            ),
            const Icon(
              Icons.keyboard_arrow_down,
              color: AppColors.secondaryTextColor,
            ),
          ],
        ),
      ),
    );
  }

  Future<void> _selectPickupDate() async {
    final selectedDate = await showDatePicker(
      context: context,
      initialDate: DateTime(2026, 12, 8),
      firstDate: DateTime(2026, 12, 8),
      lastDate: DateTime(2028),
      builder: (context, child) {
        return Theme(
          data: Theme.of(context).copyWith(
            colorScheme: const ColorScheme.light(
              primary: AppColors.primaryColor,
              onPrimary: AppColors.whiteColor,
              surface: AppColors.backgroundColor,
              onSurface: AppColors.primaryColor,
            ),
          ),
          child: child!,
        );
      },
    );

    if (selectedDate != null) {
      setState(() {
        _pickupDate =
        '${selectedDate.day.toString().padLeft(2, '0')} '
            '${_monthName(selectedDate.month)} '
            '${selectedDate.year}';
      });
    }
  }

  Future<void> _selectPickupTime() async {
    final startTime = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 10, minute: 0),
    );

    if (startTime == null || !mounted) return;

    final endTime = await showTimePicker(
      context: context,
      initialTime: const TimeOfDay(hour: 14, minute: 0),
    );

    if (endTime == null) return;

    final startMinutes = startTime.hour * 60 + startTime.minute;
    final endMinutes = endTime.hour * 60 + endTime.minute;

    if (endMinutes <= startMinutes) {
      AppSnackBar.show(
        context,
        message: 'End time must be after start time.',
        type: SnackBarType.error,
      );
      return;
    }

    setState(() {
      _pickupTime =
      '${startTime.format(context)} - ${endTime.format(context)}';
    });
  }

  String _monthName(int month) {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];

    return months[month - 1];
  }

  Widget _buildSaveButton() {
    return SizedBox(
      width: double.infinity,
      height: 50,
      child: ElevatedButton.icon(
        onPressed: _saveChanges,
        icon: const Icon(Icons.save_outlined),
        label: const Text('Save Changes'),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.highlightColor,
          foregroundColor: AppColors.primaryColor,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          textStyle: const TextStyle(
            fontSize: 15,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }

  Widget _buildCancelButton() {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: OutlinedButton(
        onPressed: () => Navigator.pop(context),
        style: OutlinedButton.styleFrom(
          foregroundColor: AppColors.primaryColor,
          side: const BorderSide(
            color: AppColors.borderColor,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
        child: const Text(
          'Discard Changes',
          style: TextStyle(
            fontWeight: FontWeight.w600,
          ),
        ),
      ),
    );
  }

  void _saveChanges() {
    if (!_formKey.currentState!.validate()) return;

    final updatedDonation = <String, dynamic>{
      'foodName': _foodNameController.text.trim(),
      'category': _selectedCategory,
      'description': _descriptionController.text.trim(),
      'quantity': int.parse(_quantityController.text.trim()),
      'location': _locationController.text.trim(),
      'pickupDate': _pickupDate,
      'pickupTime': _pickupTime,
    };

    Navigator.pop(context, updatedDonation);
  }
}
