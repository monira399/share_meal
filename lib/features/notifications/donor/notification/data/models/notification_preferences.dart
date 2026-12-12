
class NotificationPreferences {
  final bool pushNotifications;
  final bool reservationUpdates;
  final bool pickupReminders;
  final bool donationUpdates;

  const NotificationPreferences({
    this.pushNotifications = true,
    this.reservationUpdates = true,
    this.pickupReminders = true,
    this.donationUpdates = true,
  });

  NotificationPreferences copyWith({
    bool? pushNotifications,
    bool? reservationUpdates,
    bool? pickupReminders,
    bool? donationUpdates,
  }) {
    return NotificationPreferences(
      pushNotifications:
      pushNotifications ?? this.pushNotifications,
      reservationUpdates:
      reservationUpdates ?? this.reservationUpdates,
      pickupReminders:
      pickupReminders ?? this.pickupReminders,
      donationUpdates:
      donationUpdates ?? this.donationUpdates,
    );
  }
}
