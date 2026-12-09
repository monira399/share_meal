
import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../data/models/reservation_request_model.dart';
import 'donor_pickup_otp_screen.dart';

class DonorReservationDetailsScreen extends StatefulWidget {
  const DonorReservationDetailsScreen({
    super.key,
    required this.request,
  });

  final ReservationRequestModel request;

  @override
  State<DonorReservationDetailsScreen> createState() =>
      _DonorReservationDetailsScreenState();
}

class _DonorReservationDetailsScreenState
    extends State<DonorReservationDetailsScreen> {
  late String currentStatus;

  @override
  void initState() {
    super.initState();
    currentStatus = widget.request.status;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const CustomAppBar(
        title: 'Requests Details',
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 750),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildStatusHeader(),
                      const SizedBox(height: 22),

                      _buildSectionTitle('Seeker Information'),
                      const SizedBox(height: 12),
                      _buildSeekerCard(),
                      const SizedBox(height: 22),

                      _buildSectionTitle('Food Information'),
                      const SizedBox(height: 12),
                      _buildFoodCard(),
                      const SizedBox(height: 22),

                      _buildSectionTitle('Pickup Information'),
                      const SizedBox(height: 12),
                      _buildPickupCard(),
                      const SizedBox(height: 22),

                      _buildSectionTitle('Message from Seeker'),
                      const SizedBox(height: 12),
                      _buildMessageCard(),
                      const SizedBox(height: 28),

                      if (currentStatus == 'Pending')
                        _buildActionButtons(),

                      if (currentStatus == 'Approved')
                        _buildApprovedMessage(),

                      if (currentStatus == 'Rejected')
                        _buildRejectedMessage(),

                      const SizedBox(height: 20),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  // Status Header
  Widget _buildStatusHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Reservation Request',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Review the details before taking action.',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
          _buildStatusBadge(currentStatus),
        ],
      ),
    );
  }

  // Section Title
  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: TextStyle(
        fontSize: 16,
        fontWeight: FontWeight.bold,
        color: AppColors.primaryColor,
      ),
    );
  }

  // Seeker Card
  Widget _buildSeekerCard() {
    return _buildCard(
      child: Row(
        children: [
          CircleAvatar(
            radius: 27,
            backgroundColor: AppColors.surfaceColor,
            child: Icon(
              Icons.person_outline_rounded,
              size: 30,
              color: AppColors.primaryColor,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  widget.request.seekerName,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Requested on ${widget.request.requestDate}',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Food Card
  Widget _buildFoodCard() {
    return _buildCard(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: AppColors.highlightColor.withValues(alpha: 0.35),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  Icons.restaurant_rounded,
                  size: 25,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  widget.request.foodName,
                  style: TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 18),
          _buildInfoRow(
            icon: Icons.restaurant_menu_rounded,
            label: 'Requested Quantity',
            value: widget.request.quantity,
          ),
        ],
      ),
    );
  }

  // Pickup Card
  Widget _buildPickupCard() {
    return _buildCard(
      child: Column(
        children: [
          _buildInfoRow(
            icon: Icons.calendar_today_outlined,
            label: 'Pickup Date & Time',
            value: widget.request.pickupTime,
          ),
          const SizedBox(height: 18),
          _buildInfoRow(
            icon: Icons.location_on_outlined,
            label: 'Pickup Location',
            value: widget.request.location,
          ),
        ],
      ),
    );
  }

  // Seeker Message
  Widget _buildMessageCard() {
    return _buildCard(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            Icons.format_quote_rounded,
            color: AppColors.secondaryColor,
            size: 25,
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              widget.request.note,
              style: TextStyle(
                fontSize: 13,
                height: 1.6,
                color: Colors.grey.shade800,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // Information Row
  Widget _buildInfoRow({
    required IconData icon,
    required String label,
    required String value,
  }) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(
          icon,
          size: 20,
          color: AppColors.secondaryColor,
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // Reusable Card
  Widget _buildCard({required Widget child}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: AppColors.borderColor.withValues(alpha: 0.5),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: child,
    );
  }

  // Status Badge
  Widget _buildStatusBadge(String status) {
    late Color backgroundColor;
    late Color textColor;

    switch (status) {
      case 'Pending':
        backgroundColor =
            AppColors.highlightColor.withValues(alpha: 0.3);
        textColor = Colors.brown.shade700;
        break;

      case 'Approved':
        backgroundColor = AppColors.surfaceColor;
        textColor = AppColors.primaryColor;
        break;

      case 'Rejected':
        backgroundColor = Colors.red.withValues(alpha: 0.08);
        textColor = Colors.red.shade700;
        break;

      case 'Completed':
        backgroundColor = AppColors.surfaceColor;
        textColor = AppColors.primaryColor;
        break;

      default:
        backgroundColor = Colors.grey.shade200;
        textColor = Colors.grey.shade700;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 12,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }

  // Approve & Reject Buttons
  Widget _buildActionButtons() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SizedBox(
          height: 48,
          child: ElevatedButton.icon(
            onPressed: _approveRequest,
            icon: const Icon(Icons.check_circle_outline_rounded),
            label: const Text('Approve Request'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.highlightColor,
              foregroundColor: AppColors.primaryColor,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              textStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 48,
          child: OutlinedButton.icon(
            onPressed: _rejectRequest,
            icon: const Icon(Icons.close_rounded),
            label: const Text('Reject Request'),
            style: OutlinedButton.styleFrom(
              foregroundColor: Colors.red.shade700,
              side: BorderSide(
                color: Colors.red.shade300,
              ),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              textStyle: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ),
      ],
    );
  }

  // Approve Confirmation
  Future<void> _approveRequest() async {
    final confirmed = await _showConfirmationDialog(
      title: 'Approve Request?',
      message:
      'Are you sure you want to approve this food reservation request?',
      confirmText: 'Approve',
      confirmColor: AppColors.highlightColor,
      confirmTextColor: AppColors.primaryColor,
    );

    if (confirmed && mounted) {
      Navigator.pop(context, 'Approved');
    }
  }

  // Reject Confirmation
  Future<void> _rejectRequest() async {
    final confirmed = await _showConfirmationDialog(
      title: 'Reject Request?',
      message:
      'Are you sure you want to reject this reservation request?',
      confirmText: 'Reject',
      confirmColor: Colors.red,
      confirmTextColor: Colors.white,
    );

    if (confirmed && mounted) {
      Navigator.pop(context, 'Rejected');
    }
  }

  // Confirmation Dialog
  Future<bool> _showConfirmationDialog({
    required String title,
    required String message,
    required String confirmText,
    required Color confirmColor,
    required Color confirmTextColor,
  }) async {
    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            title,
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
          content: Text(
            message,
            style: const TextStyle(
              fontSize: 13,
              height: 1.5,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: Text(
                'Go Back',
                style: TextStyle(
                  color: AppColors.primaryColor,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: confirmColor,
                foregroundColor: confirmTextColor,
                elevation: 0,
              ),
              child: Text(confirmText),
            ),
          ],
        );
      },
    );

    return result ?? false;
  }

  // Approved Message

  Widget _buildApprovedMessage() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        _buildStatusMessage(
          icon: Icons.check_circle_outline_rounded,
          title: 'Request Approved',
          message:
          'This reservation has been approved. '
              'Verify the pickup OTP after handing over the food.',
          color: AppColors.primaryColor,
          backgroundColor: AppColors.surfaceColor,
        ),
        const SizedBox(height: 18),
        SizedBox(
          height: 48,
          child: ElevatedButton.icon(
            onPressed: _openOtpVerification,
            icon: const Icon(Icons.verified_user_outlined),
            label: const Text('Verify Pickup OTP'),
            style: ElevatedButton.styleFrom(
              backgroundColor: AppColors.highlightColor,
              foregroundColor: AppColors.primaryColor,
              elevation: 0,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              textStyle: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
        ),
      ],
    );
  }

  Future<void> _openOtpVerification() async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) => DonorPickupOtpScreen(
          request: widget.request,
        ),
      ),
    );

    if (!mounted || result == null) return;

    if (result == 'Completed') {
      Navigator.pop(context, 'Completed');
    }
  }

  // Rejected Message
  Widget _buildRejectedMessage() {
    return _buildStatusMessage(
      icon: Icons.cancel_outlined,
      title: 'Request Rejected',
      message: 'This reservation request has been rejected.',
      color: Colors.red.shade700,
      backgroundColor: Colors.red.withValues(alpha: 0.07),
    );
  }

  // Completed Message
  Widget _buildCompletedMessage() {
    return _buildStatusMessage(
      icon: Icons.verified_outlined,
      title: 'Pickup Completed',
      message:
      'This reservation has been completed successfully and is saved in your history.',
      color: AppColors.primaryColor,
      backgroundColor: AppColors.surfaceColor,
    );
  }

  // Status Message
  Widget _buildStatusMessage({
    required IconData icon,
    required String title,
    required String message,
    required Color color,
    required Color backgroundColor,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 25),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  message,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
