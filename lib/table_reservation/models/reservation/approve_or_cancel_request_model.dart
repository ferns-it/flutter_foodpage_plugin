// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:flutter/foundation.dart';

import '../../constants/enums.dart';

class ApproveOrCancelRequestModel {
  final String reservationId;
  final ReservationStatusUpdate status;
  final String bookingDate;
  final String bookingTime;
  final String shopMessage;
  final String? isReScheduled;
  final int? userID;
  final String? name;
  final String? phone;
  final List<int> tables;
  final String email;
  final String? chairs;
  final String? message;
  final String? advancePayment;
  final String? advanceAmount;
  final String? amountStatus;
  ApproveOrCancelRequestModel({
    required this.reservationId,
    required this.status,
    required this.bookingDate,
    required this.bookingTime,
    required this.shopMessage,
    this.isReScheduled,
    this.userID,
    this.name,
    this.phone,
    required this.tables,
    required this.email,
    this.chairs,
    this.message,
    this.advancePayment,
    this.advanceAmount,
    this.amountStatus,
  });

  ApproveOrCancelRequestModel copyWith({
    String? reservationId,
    ReservationStatusUpdate? status,
    String? bookingDate,
    String? bookingTime,
    String? shopMessage,
    String? isReScheduled,
    int? userID,
    String? name,
    String? phone,
    List<int>? tables,
    String? email,
    String? chairs,
    String? message,
    String? advancePayment,
    String? advanceAmount,
    String? amountStatus,
  }) {
    return ApproveOrCancelRequestModel(
      reservationId: reservationId ?? this.reservationId,
      status: status ?? this.status,
      bookingDate: bookingDate ?? this.bookingDate,
      bookingTime: bookingTime ?? this.bookingTime,
      shopMessage: shopMessage ?? this.shopMessage,
      isReScheduled: isReScheduled ?? this.isReScheduled,
      userID: userID ?? this.userID,
      name: name ?? this.name,
      phone: phone ?? this.phone,
      tables: tables ?? this.tables,
      email: email ?? this.email,
      chairs: chairs ?? this.chairs,
      message: message ?? this.message,
      advancePayment: advancePayment ?? this.advancePayment,
      advanceAmount: advanceAmount ?? this.advanceAmount,
      amountStatus: amountStatus ?? this.amountStatus,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'reservationId': reservationId,
      'status': status.label,
      'bookingDate': bookingDate,
      'bookingTime': bookingTime,
      'shopMessage': shopMessage,
      'isReScheduled': isReScheduled,
      'userID': userID,
      'name': name,
      'phone': phone,
      'tables': tables,
      'email': email,
      'chairs': chairs,
      'message': message,
      'advancePayment': advancePayment,
      'advanceAmount': advanceAmount,
      'amountStatus': amountStatus,
    };
  }

  factory ApproveOrCancelRequestModel.fromMap(Map<String, dynamic> map) {
    return ApproveOrCancelRequestModel(
      reservationId: map['reservationId'] as String,
      status: ReservationStatusUpdate.fromLabel(map['status']),
      bookingDate: map['bookingDate'] as String,
      bookingTime: map['bookingTime'] as String,
      shopMessage: map['shopMessage'] as String,
      isReScheduled:
          map['isReScheduled'] != null ? map['isReScheduled'] as String : null,
      userID: map['userID'] as int,
      name: map['name'] as String,
      phone: map['phone'] as String,
      tables: List<int>.from((map['tables'] as List<int>)),
      email: map['email'] as String,
      chairs: map['chairs'] as String,
      message: map['message'] as String,
      advancePayment: map['advancePayment'] as String,
      advanceAmount: map['advanceAmount'] as String,
      amountStatus: map['amountStatus'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory ApproveOrCancelRequestModel.fromJson(String source) =>
      ApproveOrCancelRequestModel.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'ApproveOrCancelRequestModel(reservationId: $reservationId, status: $status, bookingDate: $bookingDate, bookingTime: $bookingTime, shopMessage: $shopMessage, isReScheduled: $isReScheduled, userID: $userID, name: $name, phone: $phone, tables: $tables, email: $email, chairs: $chairs, message: $message, advancePayment: $advancePayment, advanceAmount: $advanceAmount, amountStatus: $amountStatus)';
  }

  @override
  bool operator ==(covariant ApproveOrCancelRequestModel other) {
    if (identical(this, other)) return true;

    return other.reservationId == reservationId &&
        other.status == status &&
        other.bookingDate == bookingDate &&
        other.bookingTime == bookingTime &&
        other.shopMessage == shopMessage &&
        other.isReScheduled == isReScheduled &&
        other.userID == userID &&
        other.name == name &&
        other.phone == phone &&
        listEquals(other.tables, tables) &&
        other.email == email &&
        other.chairs == chairs &&
        other.message == message &&
        other.advancePayment == advancePayment &&
        other.advanceAmount == advanceAmount &&
        other.amountStatus == amountStatus;
  }

  @override
  int get hashCode {
    return reservationId.hashCode ^
        status.hashCode ^
        bookingDate.hashCode ^
        bookingTime.hashCode ^
        shopMessage.hashCode ^
        isReScheduled.hashCode ^
        userID.hashCode ^
        name.hashCode ^
        phone.hashCode ^
        tables.hashCode ^
        email.hashCode ^
        chairs.hashCode ^
        message.hashCode ^
        advancePayment.hashCode ^
        advanceAmount.hashCode ^
        amountStatus.hashCode;
  }
}
