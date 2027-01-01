
class SeekerRequestConfirmation {
  final String requestId;
  final String foodName;
  final String quantity;
  final String donorName;
  final String status;

  const SeekerRequestConfirmation({
    required this.requestId,
    required this.foodName,
    required this.quantity,
    required this.donorName,
    this.status = 'Pending Approval',
  });
}
