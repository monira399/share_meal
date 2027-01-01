
import 'package:flutter/material.dart';
import '../../../../app/theme/app_colors.dart';
import '../../../../core/utils/responsive_helper.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../../shared/widgets/custom_button.dart';
import '../../models/seeker_profile_data.dart';
import '../widget/profile/seeker_edit_profile_field.dart';

class SeekerEditProfileScreen extends StatefulWidget {
  const SeekerEditProfileScreen({
    super.key,
    required this.profile,
  });

  static const String name = '/seeker-edit-profile';

  final SeekerProfileData profile;

  @override
  State<SeekerEditProfileScreen> createState() =>
      _SeekerEditProfileScreenState();
}

class _SeekerEditProfileScreenState
    extends State<SeekerEditProfileScreen> {
  final _formKey = GlobalKey<FormState>();

  late final TextEditingController _name;
  late final TextEditingController _email;
  late final TextEditingController _phone;
  late final TextEditingController _location;

  @override
  void initState() {
    super.initState();
    _name = TextEditingController(text: widget.profile.name);
    _email = TextEditingController(text: widget.profile.email);
    _phone = TextEditingController(text: widget.profile.phone);
    _location = TextEditingController(text: widget.profile.location);
  }

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _location.dispose();
    super.dispose();
  }

  void _saveProfile() {
    if (!_formKey.currentState!.validate()) return;

    final updatedProfile = SeekerProfileData(
      name: _name.text.trim(),
      email: _email.text.trim(),
      phone: _phone.text.trim(),
      location: _location.text.trim(),
    );

    Navigator.pop(context, updatedProfile);
  }

  String? _requiredValidator(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'This field is required';
    }
    return null;
  }

  String? _emailValidator(String? value) {
    if (_requiredValidator(value) != null) {
      return 'Email is required';
    }
    if (!RegExp(r'^[^@]+@[^@]+\.[^@]+$').hasMatch(value!.trim())) {
      return 'Enter a valid email address';
    }
    return null;
  }

  String? _phoneValidator(String? value) {
    if (_requiredValidator(value) != null) {
      return 'Phone number is required';
    }
    if (!RegExp(r'^[0-9+]{10,15}$').hasMatch(value!.trim())) {
      return 'Enter a valid phone number';
    }
    return null;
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
      appBar: const CustomAppBar(title: 'Edit Profile'),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 750),
          child: Form(
            key: _formKey,
            child: ListView(
              padding: EdgeInsets.all(padding),
              children: [
                SeekerEditProfileField(
                  label: 'Full Name',
                  controller: _name,
                  icon: Icons.person_outline,
                  validator: _requiredValidator,
                ),
                const SizedBox(height: 18),
                SeekerEditProfileField(
                  label: 'Email Address',
                  controller: _email,
                  icon: Icons.email_outlined,
                  keyboardType: TextInputType.emailAddress,
                  validator: _emailValidator,
                ),
                const SizedBox(height: 18),
                SeekerEditProfileField(
                  label: 'Phone Number',
                  controller: _phone,
                  icon: Icons.phone_outlined,
                  keyboardType: TextInputType.phone,
                  validator: _phoneValidator,
                ),
                const SizedBox(height: 18),
                SeekerEditProfileField(
                  label: 'Location',
                  controller: _location,
                  icon: Icons.location_on_outlined,
                  validator: _requiredValidator,
                ),
                const SizedBox(height: 28),
                CustomButton(
                  text: 'Save Changes',
                  icon: Icons.check_rounded,
                  backgroundColor: AppColors.highlightColor,
                  foregroundColor: AppColors.primaryColor,
                  onPressed: _saveProfile,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
