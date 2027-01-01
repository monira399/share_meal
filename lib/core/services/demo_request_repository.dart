
import '../../features/donor/data/models/reservation_request_model.dart';
import 'request_repository.dart';

class DemoRequestRepository extends RequestRepository {
  DemoRequestRepository._();

  static final DemoRequestRepository instance =
  DemoRequestRepository._();

  final List<ReservationRequestModel> _requests = [
    const ReservationRequestModel(
      id: 'REQ001',
      seekerName: 'Rahim Ahmed',
      foodName: 'Rice & Vegetable Curry',
      quantity: '2 portions',
      requestDate: '07 Dec 2026',
      pickupTime: 'Today, 2:00 PM - 4:00 PM',
      location: 'Madhupur, Tangail',
      note: 'I would like to collect this food for my family.',
      status: 'Pending',
    ),
    const ReservationRequestModel(
      id: 'REQ002',
      seekerName: 'Nusrat Jahan',
      foodName: 'Homemade Chicken Curry',
      quantity: '3 portions',
      requestDate: '06 Dec 2026',
      pickupTime: 'Today, 4:00 PM - 5:00 PM',
      location: 'Madhupur, Tangail',
      note: 'I need this food for my family.',
      status: 'Approved',
    ),
    const ReservationRequestModel(
      id: 'REQ003',
      seekerName: 'Karim Uddin',
      foodName: 'Fresh Fruits',
      quantity: '1 portion',
      requestDate: '05 Dec 2026',
      pickupTime: 'Yesterday, 3:00 PM',
      location: 'Madhupur, Tangail',
      note: 'I can collect the food at the available pickup time.',
      status: 'Rejected',
    ),
    const ReservationRequestModel(
      id: 'REQ004',
      seekerName: 'Sadia Islam',
      foodName: 'Vegetable Khichuri',
      quantity: '2 portions',
      requestDate: '04 Dec 2026',
      pickupTime: '04 Dec 2026, 2:00 PM',
      location: 'Madhupur, Tangail',
      note: 'Thank you for sharing this meal.',
      status: 'Completed',
    ),
  ];

  @override
  List<ReservationRequestModel> getAllRequests() {
    return List.unmodifiable(_requests);
  }

  @override
  ReservationRequestModel? getRequestById(String requestId) {
    for (final request in _requests) {
      if (request.id == requestId) {
        return request;
      }
    }

    return null;
  }


  @override
  void addRequest(ReservationRequestModel request) {
    final exists = _requests.any(
          (item) => item.id == request.id,
    );

    if (exists) return;

    _requests.add(request);
    notifyListeners();
  }


  @override
  bool updateRequestStatus({
    required String requestId,
    required String status,
  }) {
    const allowedStatuses = [
      'Pending',
      'Approved',
      'Rejected',
      'Completed',
      'Cancelled',
    ];

    if (!allowedStatuses.contains(status)) return false;

    final index = _requests.indexWhere((item) => item.id == requestId);
    if (index == -1) return false;

    final currentRequest = _requests[index];

    if (status == 'Cancelled' && currentRequest.status != 'Pending') {
      return false;
    }

    _requests[index] = currentRequest.copyWith(status: status);
    notifyListeners();

    return true;
  }


  @override
  bool deleteRequest(String requestId) {
    final initialLength = _requests.length;

    _requests.removeWhere(
          (item) => item.id == requestId,
    );

    final isDeleted = _requests.length < initialLength;

    if (isDeleted) {
      notifyListeners();
    }

    return isDeleted;
  }
}
