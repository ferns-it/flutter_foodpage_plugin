import 'dart:convert';

class AvailableTablesRequestDataModel {
  final String? bookingTime;
  final String? enquiryID;
  AvailableTablesRequestDataModel({
    required this.bookingTime,
    required this.enquiryID,
  });
  AvailableTablesRequestDataModel copyWith({String? bookingTime, String? enquiryID}) {
    return AvailableTablesRequestDataModel(
      bookingTime: bookingTime ?? this.bookingTime,
      enquiryID: enquiryID ?? this.enquiryID,
    );
  }

  Map<String, dynamic> toMap() => {
        'bookingTime': bookingTime,
        if (enquiryID != null) 'enquiryID': enquiryID,
      };

  factory AvailableTablesRequestDataModel.fromMap(Map<String, dynamic> map) {
    return AvailableTablesRequestDataModel(
      bookingTime: map['bookingTime'] as String,
      enquiryID: map['enquiryID'] as String,
    );
  }

  String toJson() => json.encode(toMap());

  factory AvailableTablesRequestDataModel.fromJson(String source) =>
      AvailableTablesRequestDataModel.fromMap(
        json.decode(source) as Map<String, dynamic>,
      );

  @override
  String toString() {
    return 'AvailableTablesRequestDataModel(bookingTime: $bookingTime, enquiryID: $enquiryID)';
  }

  @override
  bool operator ==(covariant AvailableTablesRequestDataModel other) {
    if (identical(this, other)) return true;

    return other.bookingTime == bookingTime && other.enquiryID == enquiryID;
  }

  @override
  int get hashCode {
    return bookingTime.hashCode ^ enquiryID.hashCode;
  }
}
