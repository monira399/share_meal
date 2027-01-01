
import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';
import 'package:share_meal/features/donor/presentation/widgets/app_snack_bar.dart';

import '../../../../core/services/demo_request_repository.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../data/models/reservation_request_model.dart';
import 'donor_reservation_details_screen.dart';

class DonorReservationRequestsScreen extends StatefulWidget {
  const DonorReservationRequestsScreen({super.key});

  static const String name = '/donor_reservation_requests';

  @override
  State<DonorReservationRequestsScreen> createState() =>
      _DonorReservationRequestsScreenState();
}

class _DonorReservationRequestsScreenState
    extends State<DonorReservationRequestsScreen> {
  String selectedFilter = 'All';

  final DemoRequestRepository repository =
      DemoRequestRepository.instance;

  List<ReservationRequestModel> get requests =>
      repository.getAllRequests();

  List<ReservationRequestModel> get filteredRequests {
    if (selectedFilter == 'All') {
      return requests;
    }

    return requests
        .where((request) => request.status == selectedFilter)
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: repository,
      builder: (context, child) {
        return Scaffold(
          backgroundColor: AppColors.backgroundColor,
          appBar: const CustomAppBar(
            title: 'Reservation Requests',
          ),
          body: SafeArea(
            child: Center(
              child: ConstrainedBox(
                constraints: const BoxConstraints(
                  maxWidth: 750,
                ),
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _buildHeader(),
                      const SizedBox(height: 22),
                      _buildFilters(),
                      const SizedBox(height: 20),
                      _buildRequestList(),
                    ],
                  ),
                ),
              ),
            ),
          ),
        );
      },
    );
  }
  // Header
  Widget _buildHeader() {
    final pendingCount = requests
        .where((request) => request.status == 'Pending')
        .length;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.surfaceColor,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: AppColors.highlightColor.withValues(alpha: 0.45),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              Icons.mark_email_unread_outlined,
              color: AppColors.primaryColor,
              size: 25,
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$pendingCount Pending Requests',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: AppColors.primaryColor,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  'Review and manage food reservation requests.',
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.4,
                    color: Colors.grey.shade700,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Filter Chips
  Widget _buildFilters() {
    const filters = [
      'All',
      'Pending',
      'Approved',
      'Rejected',
      'Completed',
      'Cancelled',
    ];

    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: filters.map((filter) {
          final isSelected = selectedFilter == filter;

          return Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(
              label: Text(filter),
              selected: isSelected,
              showCheckmark: false,
              selectedColor: AppColors.highlightColor,
              backgroundColor: Colors.white,
              side: BorderSide(
                color: isSelected
                    ? AppColors.highlightColor
                    : AppColors.borderColor,
              ),
              labelStyle: TextStyle(
                color: AppColors.primaryColor,
                fontSize: 12,
                fontWeight: isSelected
                    ? FontWeight.bold
                    : FontWeight.w500,
              ),
              onSelected: (_) {
                setState(() {
                  selectedFilter = filter;
                });
              },
            ),
          );
        }).toList(),
      ),
    );
  }

  // Request List
  Widget _buildRequestList() {
    final items = filteredRequests;

    if (items.isEmpty) {
      return _buildEmptyState();
    }

    return Column(
      children: items.map((request) {
        return Padding(
          padding: const EdgeInsets.only(bottom: 14),
          child: _buildRequestCard(request),
        );
      }).toList(),
    );
  }

  // Request Card
  Widget _buildRequestCard(ReservationRequestModel request) {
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
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: AppColors.surfaceColor,
                child: Icon(
                  Icons.person_outline_rounded,
                  color: AppColors.primaryColor,
                  size: 24,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      request.seekerName,
                      style: const TextStyle(
                        fontSize: 14,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Requested ${request.requestDate}',
                      style: TextStyle(
                        fontSize: 11,
                        color: Colors.grey.shade600,
                      ),
                    ),
                  ],
                ),
              ),
              _buildStatusBadge(request.status),
            ],
          ),
          const SizedBox(height: 16),
          Divider(
            color: AppColors.borderColor.withValues(alpha: 0.5),
          ),
          const SizedBox(height: 12),
          Text(
            request.foodName,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
          const SizedBox(height: 12),
          _buildInfoRow(
            icon: Icons.restaurant_outlined,
            label: 'Requested Quantity',
            value: request.quantity,
          ),
          const SizedBox(height: 9),
          _buildInfoRow(
            icon: Icons.access_time_rounded,
            label: 'Pickup Time',
            value: request.pickupTime,
          ),
          const SizedBox(height: 9),
          _buildInfoRow(
            icon: Icons.location_on_outlined,
            label: 'Pickup Location',
            value: request.location,
          ),
          const SizedBox(height: 16),

          if (request.status == 'Pending')
            Row(
              children: [
                Expanded(
                  child: _buildActionButton(
                    label: 'View Details',
                    icon: Icons.visibility_outlined,
                    onPressed: () => _showRequestDetails(request),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildActionButton(
                    label: 'Cancel',
                    icon: Icons.cancel_outlined,
                    onPressed: () => _cancelRequest(request),
                  ),
                ),
              ],
            )
          else if (request.status == 'Rejected')
            Row(
              children: [
                Expanded(
                  child: _buildActionButton(
                    label: 'View Details',
                    icon: Icons.visibility_outlined,
                    onPressed: () => _showRequestDetails(request),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _buildActionButton(
                    label: 'Delete',
                    icon: Icons.delete_outline_rounded,
                    onPressed: () => _deleteRejectedRequest(request),
                  ),
                ),
              ],
            )
          else
            SizedBox(
              width: double.infinity,
              child: _buildActionButton(
                label: 'View Details',
                icon: Icons.visibility_outlined,
                onPressed: () => _showRequestDetails(request),
              ),
            ),
        ],
      ),
    );
  }
  
  Future<void> _cancelRequest(
      ReservationRequestModel request,
      ) async {
    if (request.status != 'Pending') return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: const Text(
            'Cancel Reservation?',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
          content: const Text(
            'Are you sure you want to cancel this reservation request?',
            style: TextStyle(fontSize: 13, height: 1.5),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text(
                'Keep Request',
                style: TextStyle(color: AppColors.primaryColor),
              ),
            ),
            ElevatedButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.highlightColor,
                foregroundColor: AppColors.primaryColor,
                elevation: 0,
              ),
              child: const Text('Cancel Request'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    final updated = repository.updateRequestStatus(
      requestId: request.id,
      status: 'Cancelled',
    );

    if (!updated) {
      AppSnackBar.show(
        context,
        message: 'Unable to cancel this request.',
        type: SnackBarType.error,
      );
      return;
    }

    AppSnackBar.show(
      context,
      message: 'Request cancelled successfully.',
      type: SnackBarType.success,
    );
  }

  // Reusable Action Button
  Widget _buildActionButton({
    required String label,
    required IconData icon,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      height: 44,
      child: ElevatedButton.icon(
        onPressed: onPressed,
        icon: Icon(icon, size: 18),
        label: Text(label),
        style: ElevatedButton.styleFrom(
          backgroundColor: AppColors.highlightColor,
          foregroundColor: AppColors.primaryColor,
          elevation: 0,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
          textStyle: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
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
          size: 17,
          color: AppColors.secondaryColor,
        ),
        const SizedBox(width: 9),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: TextStyle(
                  fontSize: 11,
                  color: Colors.grey.shade600,
                ),
              ),
              const SizedBox(height: 3),
              Text(
                value,
                style: const TextStyle(
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ],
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
      case 'Completed':
        backgroundColor = AppColors.surfaceColor;
        textColor = AppColors.primaryColor;
        break;

      case 'Rejected':
        backgroundColor = Colors.red.withValues(alpha: 0.08);
        textColor = Colors.red.shade700;
        break;

      default:
        backgroundColor = Colors.grey.shade200;
        textColor = Colors.grey.shade700;
    }

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 6,
      ),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: textColor,
        ),
      ),
    );
  }

  // Open Request Details
  Future<void> _showRequestDetails(
      ReservationRequestModel request,
      ) async {
    final result = await Navigator.push<String>(
      context,
      MaterialPageRoute(
        builder: (context) {
          return DonorReservationDetailsScreen(
            request: request,
          );
        },
      ),
    );

    if (!mounted || result == null) return;

    _updateRequestStatus(request, result);
  }

  // Update Request Status
  void _updateRequestStatus(
      ReservationRequestModel request,
      String newStatus,
      ) {
    const allowedStatuses = [
      'Approved',
      'Rejected',
      'Completed',
    ];

    if (!allowedStatuses.contains(newStatus)) return;

    final updated = repository.updateRequestStatus(
      requestId: request.id,
      status: newStatus,
    );

    if (!updated || !mounted) {
      if (mounted) {
        AppSnackBar.show(
          context,
          message: 'Failed to update request status.',
          type: SnackBarType.error,
        );
      }
      return;
    }

    setState(() {});

    AppSnackBar.show(
      context,
      message: 'Request ${newStatus.toLowerCase()} successfully.',
      type: newStatus == 'Rejected'
          ? SnackBarType.error
          : SnackBarType.success,
    );
  }
  // Delete Rejected Request
  Future<void> _deleteRejectedRequest(
      ReservationRequestModel request,
      ) async {
    if (request.status != 'Rejected') return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          backgroundColor: AppColors.backgroundColor,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(16),
          ),
          title: Text(
            'Delete Rejected Request?',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
          content: const Text(
            'Are you sure you want to delete this rejected request? '
                'This action cannot be undone.',
            style: TextStyle(
              fontSize: 13,
              height: 1.5,
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(dialogContext, false);
              },
              child: Text(
                'Keep Request',
                style: TextStyle(
                  color: AppColors.primaryColor,
                ),
              ),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: AppColors.highlightColor,
                foregroundColor: AppColors.primaryColor,
                elevation: 0,
              ),
              child: const Text('Delete'),
            ),
          ],
        );
      },
    );

    if (confirmed != true || !mounted) return;

    final deleted = repository.deleteRequest(request.id);

    if (!deleted) return;

    setState(() {});

    AppSnackBar.show(
      context,
      message: 'Rejected request deleted successfully.',
      type: SnackBarType.success,
    );
  }

  // Empty State
  Widget _buildEmptyState() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(
        vertical: 45,
        horizontal: 20,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Icon(
            Icons.inbox_outlined,
            size: 48,
            color: AppColors.secondaryColor,
          ),
          const SizedBox(height: 12),
          Text(
            'No $selectedFilter Requests',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: AppColors.primaryColor,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            'Reservation requests will appear here.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey.shade600,
            ),
          ),
        ],
      ),
    );
  }
}
