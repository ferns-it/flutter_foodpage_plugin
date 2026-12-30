// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'dart:convert';

import 'package:collection/collection.dart';

class TableAvailabilityResponseModel {
  List<AvailableTablesData> available;
  TableAvailabilityResponseModel({
    required this.available,
  });

  TableAvailabilityResponseModel copyWith({
    List<AvailableTablesData>? available,
  }) {
    return TableAvailabilityResponseModel(
      available: available ?? this.available,
    );
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'available': available.map((x) => x.toMap()).toList(),
    };
  }

  factory TableAvailabilityResponseModel.fromMap(Map<String, dynamic> map) {
    return TableAvailabilityResponseModel(
      available: (map['available'] as List? ?? [])
          .map((x) => AvailableTablesData.fromMap(x as Map<String, dynamic>))
          .toList(),
    );
  }

  String toJson() => json.encode(toMap());

  factory TableAvailabilityResponseModel.fromJson(String source) =>
      TableAvailabilityResponseModel.fromMap(
          json.decode(source) as Map<String, dynamic>);

  @override
  String toString() => 'TableAvailabilityResponseModel(available: $available)';

  @override
  bool operator ==(covariant TableAvailabilityResponseModel other) {
    if (identical(this, other)) return true;
    final listEquals = const DeepCollectionEquality().equals;

    return listEquals(other.available, available);
  }

  @override
  int get hashCode => available.hashCode;
}

class AvailableTablesData {
  final String? id;
  final String? shopID;
  final String? tableID;
  final String? name;
  final String? chairs;
  final String? status;
  final String? tableType;

  AvailableTablesData(
      {required this.id,
      required this.shopID,
      required this.tableID,
      required this.name,
      required this.chairs,
      required this.status,
      required this.tableType});
  AvailableTablesData copyWith({
    String? id,
    String? shopID,
    String? tableID,
    String? name,
    String? chairs,
    String? status,
    String? tableType,
  }) {
    return AvailableTablesData(
        id: id ?? this.id,
        shopID: shopID ?? this.shopID,
        tableID: tableID ?? this.tableID,
        name: name ?? this.name,
        chairs: chairs ?? this.chairs,
        status: status ?? this.chairs,
        tableType: tableType ?? this.tableType);
  }

  Map<String, dynamic> toMap() {
    return <String, dynamic>{
      'id': id,
      'shopID': shopID,
      'tableID': tableID,
      'name': name,
      'chairs': chairs,
      'status': status,
      'tableType': tableType,
    };
  }

  factory AvailableTablesData.fromMap(Map<String, dynamic> map) {
    return AvailableTablesData(
      id: map['id'] as String,
      shopID: map['shopID'] as String,
      tableID: map['tableID'] as String,
      name: map['name'] as String,
      chairs: map['chairs'] as String,
      status: map['status'] as String,
      tableType: map['tableType'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory AvailableTablesData.fromJson(String source) =>
      AvailableTablesData.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'AvailableTablesData(id: $id, shopID: $shopID, tableID: $tableID,name:$name,chairs:$chairs,status:$status,tableType:$tableType)';
  }

  @override
  bool operator ==(covariant AvailableTablesData other) {
    if (identical(this, other)) return true;

    return other.id == id &&
        other.shopID == shopID &&
        other.tableID == tableID &&
        other.name == name &&
        other.chairs == chairs &&
        other.status == status &&
        other.tableType == tableType;
  }

  @override
  int get hashCode {
    return id.hashCode ^
        shopID.hashCode ^
        tableID.hashCode ^
        name.hashCode ^
        chairs.hashCode ^
        status.hashCode ^
        tableType.hashCode;
  }
}
