import 'package:hospital_app/utils/app_config.dart';
import 'package:intl/intl.dart';

class MedicalDataPatient {
  MedicalDataPatient({
    this.id,
    required this.name,
    required this.sex,
    required this.phone,
    required this.address,
    required this.description,
    required this.birthdate,
    required this.startdate,
    required this.enddate,
    required this.doctorName,
    required this.hospitalName,
    required this.probeName,
  });

  final int? id;
  final String name;
  final String sex;
  final String phone;
  final String address;
  final String description;
  final DateTime birthdate;
  final DateTime startdate;
  final DateTime enddate;
  final String doctorName;
  final String hospitalName;
  final String probeName;

  static const int limitDays = 3;
  String get gender => sex == 'H' ? 'Homme' : 'Femme';

  factory MedicalDataPatient.fromJson(Map<String, dynamic> json) {
    final dateFormat = DateFormat(AppConfig.dateFormat);

    return MedicalDataPatient(
      id: json['id'],
      name: json['name'],
      sex: json['sex'],
      phone: json['phone'] ?? '',
      address: json['address'] ?? '',
      description: json['description'] ?? '',
      birthdate: dateFormat.parse(json['birthdate']),
      startdate: dateFormat.parse(json['startdate']),
      enddate: dateFormat.parse(json['enddate']),
      doctorName: json['doctorName'] ?? '',
      hospitalName: json['hospitalName'] ?? '',
      probeName: json['probeName'] ?? '',
    );
  }

  String get formattedBirthdate =>
      DateFormat(AppConfig.dateFormat).format(birthdate);
  String get formattedStartdate =>
      DateFormat(AppConfig.dateFormat).format(startdate);
  String get formattedEnddate =>
      DateFormat(AppConfig.dateFormat).format(enddate);
}
