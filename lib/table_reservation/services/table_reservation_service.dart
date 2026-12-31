import 'dart:convert';

import 'package:flutter_foodpage_plugin/table_reservation/models/enquire/enquire_model.dart';
import 'package:flutter_foodpage_plugin/table_reservation/models/reservation/available_tables_request_model.dart';
import 'package:flutter_foodpage_plugin/table_reservation/models/reservation/new_reservation_model.dart';
import 'package:flutter_foodpage_plugin/table_reservation/models/reservation/table_availability_response_model.dart';
import 'package:flutter_foodpage_plugin/table_reservation/models/send_message/send_message_model.dart';
import 'package:flutter_foodpage_plugin/table_reservation/models/today/today_request_collection_model.dart';

import '../constants/api_endpoints.dart';
import '../constants/enums.dart';
import '../models/history/history_request_collection_model.dart';
import '../models/new_request/new_request_collection_model.dart';
import '../models/reservation/reservation_details_model.dart';
import '../models/reservation/approve_or_cancel_request_model.dart';
import '../models/upcoming_request/upcoming_request_collection_model.dart';
import 'base_client.dart';
import 'reservation_service_abstract.dart';

class TableReservationService implements ReservationService {
  @override
  Future<NewRequestCollectionModel?> getNewRequests(
      {String? searchQuery}) async {
    final result = await BaseClient.get(
      api: ApiEndpoints.getNewRequests,
      params:
          searchQuery != null && searchQuery.isNotEmpty ? '/$searchQuery' : '',
    );
    if (result == null) return null;
    return NewRequestCollectionModel.fromJson(result);
  }

  @override
  Future<TodayRequestCollectionModel?> getTodaysRequests(
      {String? searchQuery}) async {
    final result = await BaseClient.get(
      api: ApiEndpoints.getTodaysRequests,
      params:
          searchQuery != null && searchQuery.isNotEmpty ? '/$searchQuery' : '',
    );
    if (result == null) return null;
    return TodayRequestCollectionModel.fromJson(result);
  }

  @override
  Future<UpcomingRequestCollection?> getUpcomingList(
      {String? searchQuery}) async {
    final result = await BaseClient.get(
      api: ApiEndpoints.getUpcomingRequests,
      params:
          searchQuery != null && searchQuery.isNotEmpty ? '/$searchQuery' : '',
    );
    if (result == null) return null;
    return UpcomingRequestCollection.fromJson(result);
  }

  @override
  Future<ReservationDetailsModel?> getReservationDetails(
      String reservationID) async {
    final details = await BaseClient.post(
      api: ApiEndpoints.getdata,
      data: json.encode({"reservationID": reservationID}),
    );
    if (details == null) return null;
    return ReservationDetailsModel.fromJson(details);
  }

  @override
  Future<ResponseResult> approveOrCancelReservation(
    ApproveOrCancelRequestModel payload,
  ) async {
    final details = await BaseClient.put(
      api: ApiEndpoints.updateRequest,
      data: payload.toJson(),
      params: payload.reservationId,
    );
    if (details == null) return ResponseResult.failure;
    return ResponseResult.success;
  }

  Future<ResponseResult> updateReservation(
    ApproveOrCancelRequestModel base,
    Map<String, dynamic> changes,
  ) async {
    final body = {
      ...jsonDecode(base.toJson()) as Map<String, dynamic>,
      ...changes,
    };
    final result = await BaseClient.put(
      api: ApiEndpoints.updateRequest,
      params: base.reservationId,
      data: jsonEncode(body),
    );
    return result == null ? ResponseResult.failure : ResponseResult.success;
  }

  // @override
  // Future<TableAvailabilityResponseModel?> availableTables(
  //   AvailableTablesRequestDataModel request,
  // ) async {
  //   final response = await BaseClient.post(
  //     api: ApiEndpoints.getAvailableTables,
  //     data: request.toJson(),
  //   );
  //   if (response == null) return null;
  //   final data = json.decode(response)['data'];
  //   if (data == null) return null;
  //   return TableAvailabilityResponseModel.fromMap(data);
  // }
  @override
  Future<TableAvailabilityResponseModel?> availableTables(
    AvailableTablesRequestDataModel request,
  ) async {
    print('Tables URL path: ${ApiEndpoints.getAvailableTables}');
    print('Tables request: ${request.toJson()}');

    final response = await BaseClient.post(
      api: ApiEndpoints.getAvailableTables,
      data: request.toJson(),
    );
    print('Tables response: $response');

    if (response == null) return null;
    final data = json.decode(response)['data'];
    if (data == null) return null;
    return TableAvailabilityResponseModel.fromMap(data);
  }

  @override
  Future<ReservationHistoryRequestCollectionModel?> getReservationHistory(
      {String? searchQuery}) async {
    final data = await BaseClient.get(
      api: ApiEndpoints.gethistory,
      params:
          searchQuery != null && searchQuery.isNotEmpty ? '/$searchQuery' : '',
    );
    if (data == null) return null;
    return ReservationHistoryRequestCollectionModel.fromJson(data);
  }

  @override
  Future<ChatMessage?> sendMessageToCustomer(SendMessageModel message) async {
    final response = await BaseClient.post(
      api: ApiEndpoints.sendCustomerMessage,
      data: message.toJson(),
    );
    if (response == null) return null;
    final decodedJson = json.decode(response);
    final messageData = decodedJson['messageData'];
    return ChatMessage.fromMap(messageData);
  }

  @override
  Future<EnquirieModel?> collectAdvancePayment(String reservationId) async {
    final response = await BaseClient.post(
      api: ApiEndpoints.captureamount,
      params: reservationId,
    );
    if (response == null) return null;
    final enquiryData = jsonDecode(response)['enquiryData'];
    return EnquirieModel.fromMap(enquiryData);
  }

  @override
  Future<EnquirieModel?> refundAdvancePayment(String reservationId) async {
    final response = await BaseClient.post(
      api: ApiEndpoints.refundAmount,
      params: reservationId,
    );
    if (response == null) return null;
    final enquiryData = jsonDecode(response)['enquiryData'];
    return EnquirieModel.fromMap(enquiryData);
  }

  @override
  Future<EnquirieModel?> revokeAdvancePayment(String reservationId) async {
    final response = await BaseClient.post(
      api: ApiEndpoints.cancelcapturedamount,
      params: reservationId,
    );
    if (response == null) return null;
    final enquiryData = jsonDecode(response)['enquiryData'];
    return EnquirieModel.fromMap(enquiryData);
  }

  @override
  Future<EnquirieModel?> newReservation(NewReservationModel reservation) async {
    final response = await BaseClient.post(
      api: ApiEndpoints.newReservation,
      data: reservation.toJson(),
    );
    if (response == null) return null;
    final enquiryData = jsonDecode(response)['reservationData'];
    return EnquirieModel.fromMap(enquiryData);
  }
}
