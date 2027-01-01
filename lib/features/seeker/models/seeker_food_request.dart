
class SeekerFoodRequest {
  const SeekerFoodRequest({
    required this.foodId,
    required this.foodName,
    required this.quantity,
    this.note = '',
  });

  final String foodId;
  final String foodName;
  final int quantity;
  final String note;

  Map<String, dynamic> toMap() {
    return {
      'foodId': foodId,
      'foodName': foodName,
      'quantity': quantity,
      'note': note,
      'status': 'pending',
    };
  }
}
