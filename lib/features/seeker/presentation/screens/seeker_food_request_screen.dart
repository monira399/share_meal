
import 'package:flutter/material.dart';
import 'package:share_meal/app/theme/app_colors.dart';
import 'package:share_meal/core/utils/responsive_helper.dart';
import 'package:share_meal/features/seeker/presentation/screens/seeker_request_success_screen.dart';
import 'package:share_meal/shared/widgets/custom_app_bar.dart';
import 'package:share_meal/features/seeker/models/seeker_food_item.dart';
import 'package:share_meal/features/seeker/models/seeker_food_request.dart';
import '../../../../core/services/demo_request_repository.dart';
import '../../../donor/data/models/reservation_request_model.dart';
import '../../../donor/presentation/widgets/app_snack_bar.dart';
import '../../models/seeker_request_confirmation.dart';
import '../widget/food_request/request_food_summary.dart';
import '../widget/food_request/request_quantity_selector.dart';
import '../widget/food_request/request_note_field.dart';
import '../widget/food_request/request_bottom_bar.dart';

class SeekerFoodRequestScreen extends StatefulWidget {
  const SeekerFoodRequestScreen({
    super.key,
    required this.food,
    this.onSubmit,
  });

  static const String name = '/seeker-food-request';

  final SeekerFoodItem food;
  final Future<void> Function(SeekerFoodRequest)? onSubmit;

  @override
  State<SeekerFoodRequestScreen> createState() =>
      _SeekerFoodRequestScreenState();
}

class _SeekerFoodRequestScreenState extends State<SeekerFoodRequestScreen> {
  bool _isSubmitting = false;
  final _noteController = TextEditingController();
  int _quantity = 1;

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  Future<void> _submitRequest() async {
    if (_isSubmitting) return;

    setState(() => _isSubmitting = true);

    final request = SeekerFoodRequest(
      foodId: widget.food.id,
      foodName: widget.food.name,
      quantity: _quantity,
      note: _noteController.text.trim(),
    );

    final requestId =
        'REQ-${DateTime.now().millisecondsSinceEpoch}';

    try {
      await widget.onSubmit?.call(request);

      if (!mounted) return;

      final reservation = ReservationRequestModel(
        id: requestId,
        seekerName: 'ShareMeal Seeker',
        foodName: widget.food.name,
        quantity: '$_quantity portions',
        requestDate: DateTime.now().toString().split(' ').first,
        pickupTime: 'To be confirmed',
        location: 'To be confirmed',
        note: _noteController.text.trim(),
        status: 'Pending',
      );

      DemoRequestRepository.instance.addRequest(reservation);

      final confirmation = SeekerRequestConfirmation(
        requestId: requestId,
        foodName: widget.food.name,
        quantity: '$_quantity',
        donorName: widget.food.donorName,
        status: 'Pending Approval',
      );

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => SeekerRequestSuccessScreen(
            confirmation: confirmation,
          ),
        ),
      );
    } catch (error) {
      if (!mounted) return;

      AppSnackBar.show(
        context,
        message: 'Unable to submit request. Please try again.',
        type: SnackBarType.error,
      );
    } finally {
      if (mounted) {
        setState(() => _isSubmitting = false);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final horizontalPadding = ResponsiveHelper.responsiveValue(
      context,
      mobile: 16.0,
      tablet: 28.0,
      desktop: 36.0,
    );

    return Scaffold(
      backgroundColor: AppColors.backgroundColor,
      appBar: const CustomAppBar(title: 'Food Request'),
      bottomNavigationBar: RequestBottomBar(
        onPressed: _isSubmitting ? () {} : _submitRequest,
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 850),
          child: ListView(
            padding: EdgeInsets.all(horizontalPadding),
            children: [
              const Text(
                'Request Your Food',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  color: AppColors.primaryColor,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Confirm your request details below.',
                style: TextStyle(color: AppColors.secondaryTextColor),
              ),
              const SizedBox(height: 22),
              RequestFoodSummary(food: widget.food),
              const SizedBox(height: 18),
              RequestQuantitySelector(
                quantity: _quantity,
                onChanged: (value) => setState(() => _quantity = value),
              ),
              const SizedBox(height: 18),
              RequestNoteField(controller: _noteController),
            ],
          ),
        ),
      ),
    );
  }
}
