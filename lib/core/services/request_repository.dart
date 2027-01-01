import 'package:flutter/foundation.dart';

import '../../features/donor/data/models/reservation_request_model.dart';

abstract class RequestRepository extends ChangeNotifier {
  List<ReservationRequestModel> getAllRequests();

  ReservationRequestModel? getRequestById(String requestId);

  void addRequest(ReservationRequestModel request);

  bool updateRequestStatus({
    required String requestId,
    required String status,
  });

  bool deleteRequest(String requestId);
}