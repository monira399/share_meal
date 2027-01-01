
import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';
import 'package:share_meal/core/services/demo_request_repository.dart';
import 'package:share_meal/core/utils/responsive_helper.dart';
import 'package:share_meal/shared/widgets/custom_app_bar.dart';
import 'package:share_meal/features/seeker/models/seeker_request_details.dart';

import '../widget/request/request_pickup_otp_card.dart';
import '../widget/request_details/request_status_card.dart';
import '../widget/request_details/request_food_card.dart';
import '../widget/request_details/request_donor_card.dart';
import '../widget/request_details/request_pickup_card.dart';
import '../widget/request_details/request_timeline.dart';
import '../widget/request_details/request_details_bottom_bar.dart';

class SeekerRequestDetailsScreen extends StatelessWidget {
 const SeekerRequestDetailsScreen({
    super.key,
    required this.request,
    this.onCancel,
  });

  static const String name = '/seeker-request-details';

  final SeekerRequestDetails request;
  final VoidCallback? onCancel;

  @override
  Widget build(BuildContext context) {
    final repository = DemoRequestRepository.instance;

    final padding = ResponsiveHelper.responsiveValue(
      context,
      mobile: 16.0,
      tablet: 28.0,
      desktop: 36.0,
    );

    return AnimatedBuilder(
      animation: repository,
      builder: (context, child) {
        final latestRequest =
        repository.getRequestById(request.requestId);

        final currentStatus =
            latestRequest?.status ?? request.status;

        final canCancel =
            currentStatus.toLowerCase() == 'pending' &&
                onCancel != null;

        return Scaffold(
          backgroundColor: AppColors.backgroundColor,
          appBar: const CustomAppBar(
            title: 'Request Details',
          ),
          bottomNavigationBar: RequestDetailsBottomBar(
            canCancel: canCancel,
            onCancel: onCancel ?? () {},
          ),
          body: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 900),
              child: ListView(
                padding: EdgeInsets.all(padding),
                children: [
                  RequestStatusCard(
                    status: currentStatus,
                    requestId: request.requestId,
                  ),
                  const SizedBox(height: 16),
                  RequestFoodCard(
                    foodName: request.foodName,
                    category: request.foodCategory,
                    quantity: request.quantity,
                  ),
                  const SizedBox(height: 16),
                  RequestDonorCard(
                    name: request.donorName,
                    phone: request.donorPhone,
                  ),
                  const SizedBox(height: 16),
                  RequestPickupCard(
                    location: request.pickupLocation,
                    time: request.pickupTime,
                  ),
                  if (currentStatus == 'Approved') ...[
                    const SizedBox(height: 16),
                    const RequestPickupOtpCard(),
                  ],
                  const SizedBox(height: 16),
                  RequestTimeline(
                    requestDate: request.requestDate,
                    status: currentStatus,
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
