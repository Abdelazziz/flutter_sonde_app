class DataPatientRequest {
  DataPatientRequest({
    required this.name,
    required this.sex,
    this.phone,
    this.address,
    this.description,
    required this.birthdate,
    required this.startdate,
    required this.enddate,
    required this.doctorid,
    required this.hospitalid,
    required this.probeid,
  });

  final String name;
  final String sex;
  final String? phone;
  final String? address;
  final String? description;
  final String birthdate;
  final String startdate;
  final String enddate;
  final int doctorid;
  final int hospitalid;
  final int probeid;

  factory DataPatientRequest.fromJson(Map<String, dynamic> json) {
    return DataPatientRequest(
      name: json['name'],
      sex: json['sex'],
      phone: json['phone'] ?? '',
      address: json['address'] ?? '',
      description: json['description'] ?? '',
      birthdate: json['birthdate'],
      startdate: json['startdate'],
      enddate: json['enddate'],
      doctorid: json['doctorid'],
      hospitalid: json['hospitalid'],
      probeid: json['probeid'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'name': name,
      'sex': sex,
      'phone': phone ?? '',
      'address': address ?? '',
      'description': description ?? '',
      'birthdate': birthdate,
      'startdate': startdate,
      'enddate': enddate,
      'doctorid': doctorid,
      'hospitalid': hospitalid,
      'probeid': probeid,
    };
  }

  @override
  String toString() {
    return 'DataPatientRequest(name: $name, sex: $sex, phone: $phone, address: $address, description: $description, birthdate: $birthdate, startdate: $startdate, enddate: $enddate, doctorid: $doctorid, hospitalid: $hospitalid, probeid: $probeid)';
  }
}
