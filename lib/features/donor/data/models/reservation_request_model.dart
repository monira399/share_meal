
class ReservationRequestModel {
  final String id;
  final String seekerName;
  final String foodName;
  final String quantity;
  final String requestDate;
  final String pickupTime;
  final String location;
  final String note;
  final String status;

  const ReservationRequestModel({
    required this.id,
    required this.seekerName,
    required this.foodName,
    required this.quantity,
    required this.requestDate,
    required this.pickupTime,
    required this.location,
    required this.note,
    required this.status,
  });

  ReservationRequestModel copyWith({
    String? status,
  }) {
    return ReservationRequestModel(
      id: id,
      seekerName: seekerName,
      foodName: foodName,
      quantity: quantity,
      requestDate: requestDate,
      pickupTime: pickupTime,
      location: location,
      note: note,
      status: status ?? this.status,
    );
  }
}
