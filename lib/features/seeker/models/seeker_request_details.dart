
class SeekerRequestDetails {
  const SeekerRequestDetails({
    required this.requestId,
    required this.foodName,
    required this.foodCategory,
    required this.quantity,
    required this.donorName,
    required this.donorPhone,
    required this.pickupLocation,
    required this.pickupTime,
    required this.requestDate,
    required this.status,
  });

  final String requestId;
  final String foodName;
  final String foodCategory;
  final int quantity;
  final String donorName;
  final String donorPhone;
  final String pickupLocation;
  final String pickupTime;
  final String requestDate;
  final String status;

  bool get canCancel => status.toLowerCase() == 'pending';

  Map<String, dynamic> toMap() => {
    'requestId': requestId,
    'foodName': foodName,
    'foodCategory': foodCategory,
    'quantity': quantity,
    'donorName': donorName,
    'donorPhone': donorPhone,
    'pickupLocation': pickupLocation,
    'pickupTime': pickupTime,
    'requestDate': requestDate,
    'status': status,
  };
}

