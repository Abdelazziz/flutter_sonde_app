import 'package:equatable/equatable.dart';

import 'package:hospital_app/utils/string_extention.dart';

class PatientFilter extends Equatable {
  const PatientFilter({
    this.name,
    this.sexCode,
    this.doctorName,
    this.userName,
    this.startDate,
    this.endDate,
  });

  const PatientFilter.init()
      : name = null,
        sexCode = null,
        doctorName = null,
        userName = null,
        startDate = null,
        endDate = null;

  final String? name;
  final String? sexCode;
  final String? doctorName;
  final String? userName;

  final DateTime? startDate;
  final DateTime? endDate;

  bool get hasContent =>
      !sexCode.isNullOrEmpty ||
      !doctorName.isNullOrEmpty ||
      startDate != null ||
      endDate != null;

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'sexCode': sexCode,
      'userName': userName,
      'startDate': startDate?.toIso8601String(),
      'endDate': endDate?.toIso8601String(),
    };
  }

  @override
  List<Object?> get props => [
        name,
        userName,
        sexCode,
        doctorName,
        startDate,
        endDate,
      ];

  PatientFilter copyWith({
    String? name,
    String? sexCode,
    String? doctorName,
    String? userName,
    DateTime? startDate,
    DateTime? endDate,
  }) {
    return PatientFilter(
      name: name ?? this.name,
      sexCode: sexCode ?? this.sexCode,
      doctorName: doctorName ?? this.doctorName,
      userName: userName ?? this.userName,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
    );
  }
}
