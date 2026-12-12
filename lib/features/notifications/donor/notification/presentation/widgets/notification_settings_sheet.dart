
import 'package:flutter/material.dart';

import '../../../../../../app/theme/app_colors.dart';
import '../../../../../../core/utils/responsive_helper.dart';

import '../../data/models/notification_preferences.dart';

class NotificationSettingsSheet extends StatefulWidget {
  const NotificationSettingsSheet({
    super.key,
    required this.initialPreferences,
  });

  final NotificationPreferences initialPreferences;

  @override
  State<NotificationSettingsSheet> createState() =>
      _NotificationSettingsSheetState();
}

class _NotificationSettingsSheetState
    extends State<NotificationSettingsSheet> {
  late NotificationPreferences _preferences;

  @override
  void initState() {
    super.initState();
    _preferences = widget.initialPreferences;
  }

  void _updatePreferences(NotificationPreferences updated) {
    setState(() {
      _preferences = updated;
    });
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.fromLTRB(
            ResponsiveHelper.responsiveSpacing(
              context,
              mobile: 18,
              tablet: 24,
              desktop: 28,
            ),
            12,
            ResponsiveHelper.responsiveSpacing(
              context,
              mobile: 18,
              tablet: 24,
              desktop: 28,
            ),
            24,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Container(
                  height: 4,
                  width: 42,
                  decoration: BoxDecoration(
                    color: AppColors.borderColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: Text(
                      'Notification Settings',
                      style: TextStyle(
                        color: AppColors.primaryColor,
                        fontSize: ResponsiveHelper.responsiveFontSize(
                          context,
                          mobile: 17,
                          tablet: 19,
                          desktop: 20,
                        ),
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.pop(context),
                    icon: const Icon(Icons.close),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              const Text(
                'Choose which notifications you want to receive.',
                style: TextStyle(
                  color: AppColors.secondaryTextColor,
                  fontSize: 12,
                ),
              ),
              const SizedBox(height: 14),
              _buildSwitchTile(
                title: 'Push Notifications',
                subtitle: 'Enable or disable all notifications',
                value: _preferences.pushNotifications,
                onChanged: (value) {
                  _updatePreferences(
                    _preferences.copyWith(pushNotifications: value),
                  );
                },
              ),
              const Divider(color: AppColors.borderColor),
              _buildSwitchTile(
                title: 'Reservation Updates',
                subtitle: 'New requests and reservation status',
                value: _preferences.reservationUpdates,
                enabled: _preferences.pushNotifications,
                onChanged: (value) {
                  _updatePreferences(
                    _preferences.copyWith(reservationUpdates: value),
                  );
                },
              ),
              _buildSwitchTile(
                title: 'Pickup Reminders',
                subtitle: 'Reminders about scheduled pickups',
                value: _preferences.pickupReminders,
                enabled: _preferences.pushNotifications,
                onChanged: (value) {
                  _updatePreferences(
                    _preferences.copyWith(pickupReminders: value),
                  );
                },
              ),
              _buildSwitchTile(
                title: 'Donation Updates',
                subtitle: 'Updates about donation activities',
                value: _preferences.donationUpdates,
                enabled: _preferences.pushNotifications,
                onChanged: (value) {
                  _updatePreferences(
                    _preferences.copyWith(donationUpdates: value),
                  );
                },
              ),
              const SizedBox(height: 14),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.pop(context, _preferences);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryColor,
                    foregroundColor: AppColors.whiteColor,
                    padding: const EdgeInsets.symmetric(vertical: 13),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(10),
                    ),
                  ),
                  child: const Text(
                    'Done',
                    style: TextStyle(
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSwitchTile({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
    bool enabled = true,
  }) {
    return SwitchListTile(
      contentPadding: EdgeInsets.zero,
      title: Text(
        title,
        style: const TextStyle(
          color: AppColors.primaryColor,
          fontSize: 13,
          fontWeight: FontWeight.w600,
        ),
      ),
      subtitle: Text(
        subtitle,
        style: const TextStyle(
          color: AppColors.secondaryTextColor,
          fontSize: 11,
        ),
      ),
      value: value,
      onChanged: enabled ? onChanged : null,
      activeThumbColor: AppColors.primaryColor,
      activeTrackColor: AppColors.surfaceColor,
      inactiveThumbColor: AppColors.secondaryTextColor,
      inactiveTrackColor: AppColors.borderColor,
    );
  }
}
