
import 'package:flutter/material.dart';

import '../../../../app/theme/app_colors.dart';
import '../../../../core/services/demo_request_repository.dart';
import '../../../../shared/widgets/custom_app_bar.dart';
import '../../../donor/presentation/widgets/app_snack_bar.dart';
import '../../models/seeker_request_details.dart';
import '../../models/seeker_request_item.dart';
import '../widget/common/seeker_request_card.dart';
import '../widget/common/seeker_request_status_chip.dart';
import 'seeker_request_details_screen.dart';

class SeekerRequestsScreen extends StatefulWidget {
  const SeekerRequestsScreen({super.key});

  static const String name = '/seeker-requests';

  @override
  State<SeekerRequestsScreen> createState() =>
      _SeekerRequestsScreenState();
}

class _SeekerRequestsScreenState extends State<SeekerRequestsScreen> {

  final DemoRequestRepository repository =
      DemoRequestRepository.instance;

  String _selectedStatus = 'All';

  final List<String> _statuses = const [
    'All',
    'Pending',
    'Approved',
    'Rejected',
    'Completed',
    'Cancelled',
  ];

  List<SeekerRequestItem> get requests {
    return repository.getAllRequests().map((request) {
      return SeekerRequestItem(
        id: request.id,
        foodName: request.foodName,
        donorName: 'ShareMeal Donor',
        quantity: request.quantity,
        requestDate: request.requestDate,
        status: request.status,
        location: request.location,
      );
    }).toList();
  }

  List<SeekerRequestItem> get _filteredRequests {
    if (_selectedStatus == 'All') return requests;

    return requests
        .where((request) => request.status == _selectedStatus)
        .toList();
  }

  int _countStatus(String status) {
    return requests
        .where((item) => item.status == status)
        .length;
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: repository,
      builder: (context, child) {
        final filteredRequests = _filteredRequests;
        final width = MediaQuery.sizeOf(context).width;

        final horizontalPadding = width >= 1024
            ? 32.0
            : width >= 600
            ? 24.0
            : 16.0;

        return Scaffold(
          backgroundColor: AppColors.backgroundColor,
          appBar: const CustomAppBar(
            title: 'My Requests',
            showBackButton: false,
          ),
          body: SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(
                    horizontal: horizontalPadding,
                    vertical: 16,
                  ),
                  child: Column(
                    children: [
                      _buildRequestSummary(),
                      const SizedBox(height: 20),
                      _buildStatusFilters(),
                    ],
                  ),
                ),
                Expanded(
                  child: filteredRequests.isEmpty
                      ? _buildEmptyState()
                      : _buildRequestGrid(horizontalPadding),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
  Widget _buildStatusFilters() {
    return SizedBox(
      height: 42,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _statuses.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final status = _statuses[index];

          return SeekerRequestStatusChip(
            status: status,
            isSelected: _selectedStatus == status,
            onTap: () => setState(() => _selectedStatus = status),
          );
        },
      ),
    );
  }

  Widget _buildRequestSummary() {
    return Row(
      children: [
        Expanded(
          child: _buildSummaryItem(
            'Total',
            requests.length.toString(),
            Icons.receipt_long_rounded,
            AppColors.primaryColor,
            AppColors.iconBackgroundColor,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildSummaryItem(
            'Pending',
            _countStatus('Pending').toString(),
            Icons.hourglass_top_rounded,
            Colors.red.shade700,
            Colors.red.shade50,
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildSummaryItem(
            'Approved',
            _countStatus('Approved').toString(),
            Icons.check_circle_outline_rounded,
            AppColors.primaryColor,
            AppColors.highlightColor.withValues(alpha: 0.25),
          ),
        ),
        const SizedBox(width: 10),
        Expanded(
          child: _buildSummaryItem(
            'Completed',
            _countStatus('Completed').toString(),
            Icons.task_alt_rounded,
            AppColors.secondaryColor,
            AppColors.surfaceColor,
          ),
        ),
      ],
    );
  }

  Widget _buildSummaryItem(
      String title,
      String count,
      IconData icon,
      Color iconColor,
      Color backgroundColor,
      ) {
    return Container(
      padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 5),
      decoration: BoxDecoration(
        color: AppColors.whiteColor,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppColors.borderColor),
      ),
      child: Column(
        children: [
          Container(
            height: 34,
            width: 34,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Icon(icon, size: 18, color: iconColor),
          ),
          const SizedBox(height: 8),
          Text(
            count,
            style: const TextStyle(
              fontSize: 19,
              fontWeight: FontWeight.w700,
              color: AppColors.primaryColor,
            ),
          ),
          const SizedBox(height: 3),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              title,
              style: const TextStyle(
                fontSize: 10,
                color: AppColors.secondaryTextColor,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildRequestGrid(double padding) {
    final filteredRequests = _filteredRequests;

    return LayoutBuilder(
      builder: (context, constraints) {
        final columns = constraints.maxWidth >= 900
            ? 3
            : constraints.maxWidth >= 600
            ? 2
            : 1;

        return GridView.builder(
          padding: EdgeInsets.fromLTRB(
            padding,
            4,
            padding,
            24,
          ),
          itemCount: filteredRequests.length,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            mainAxisExtent: 290,
          ),
          itemBuilder: (context, index) {
            final request = filteredRequests[index];

            return SeekerRequestCard(
              request: request,
              onViewDetails: () => _showRequestDetails(request),
            );
          },
        );
      },
    );
  }


  Future<void> _showRequestDetails(SeekerRequestItem item) async {
    final details = SeekerRequestDetails(
      requestId: item.id,
      foodName: item.foodName,
      foodCategory: 'Food',
      quantity: int.tryParse(
        item.quantity.replaceAll(RegExp(r'[^0-9]'), ''),
      ) ??
          1,
      donorName: item.donorName,
      donorPhone: 'Not available',
      pickupLocation: item.location,
      pickupTime: 'To be confirmed',
      requestDate: item.requestDate,
      status: item.status,
    );

    await Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => SeekerRequestDetailsScreen(
          request: details,
          onCancel: () {
            _confirmCancelRequest(item.id);
          },
        ),
      ),
    );
  }

  Future<void> _confirmCancelRequest(String requestId) async {

    final shouldCancel = await showDialog<bool>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Cancel Request?'),
        content: const Text(
          'Are you sure you want to cancel this food request?',
        ),
        actions: [
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              TextButton(
                onPressed: () {
                  Navigator.pop(dialogContext, false);
                },
                child: const Text(
                  'Keep Request',
                  style: TextStyle(
                    color: AppColors.primaryColor,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(dialogContext, true);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.red,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                child: const Text('Cancel Request'),
              ),
            ],
          ),
        ],
      ),
    );


    if (shouldCancel != true || !mounted) return;

    final cancelled = repository.updateRequestStatus(
      requestId: requestId,
      status: 'Cancelled',
    );

    if (!mounted) return;

    AppSnackBar.show(
      context,
      message: cancelled
          ? 'Request cancelled successfully.'
          : 'Unable to cancel this request.',
      type: cancelled ? SnackBarType.success : SnackBarType.error,
    );
  }

  Widget _buildEmptyState() {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              height: 76,
              width: 76,
              decoration: BoxDecoration(
                color: AppColors.surfaceColor,
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Icon(
                Icons.inbox_outlined,
                size: 38,
                color: AppColors.secondaryColor,
              ),
            ),
            const SizedBox(height: 18),
            const Text(
              'No Requests Found',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w700,
                color: AppColors.primaryColor,
              ),
            ),
            const SizedBox(height: 8),
            const Text(
              'You don’t have any requests in this category yet.',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 13,
                color: AppColors.secondaryTextColor,
              ),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () => setState(() => _selectedStatus = 'All'),
              child: const Text(
                'View All Requests',
                style: TextStyle(
                  color: AppColors.primaryColor,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
