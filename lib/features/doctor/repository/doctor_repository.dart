import 'package:hospital_app/core/service/http_service.dart';
import 'package:hospital_app/features/doctor/model/doctor_response.dart';
import 'package:hospital_app/features/doctor/model/doctor_request.dart';

class DoctorRepository {
  DoctorRepository();

  final String _doctorEndpoint = '/doctors';

  Future<List<DoctorResponse>> getAllDoctors() async {
    final HttpService httpService = HttpService();

    final result = httpService.getList<DoctorResponse>(
      endpoint: _doctorEndpoint,
      fromJson: DoctorResponse.fromJson,
    );

    return result;
  }

  Future<DoctorResponse> getDoctorById(int id) async {
    final HttpService httpService = HttpService();

    final result = httpService.get<DoctorResponse>(
      endpoint: '$_doctorEndpoint/$id',
      fromJson: DoctorResponse.fromJson,
    );

    return result;
  }

  Future<DoctorResponse> getDoctorByUserName(String userName) async {
    final HttpService httpService = HttpService();

    final result = httpService.get<DoctorResponse>(
      endpoint: '$_doctorEndpoint/username/$userName',
      fromJson: DoctorResponse.fromJson,
    );

    return result;
  }

  Future<DoctorResponse> addDoctor(DoctorRequest body) async {
    final HttpService httpService = HttpService();

    final result = httpService.post<DoctorResponse>(
      endpoint: _doctorEndpoint,
      body: body.toJson(),
      fromJson: DoctorResponse.fromJson,
    );

    return result;
  }

  Future<DoctorResponse> updateDoctor(int id, DoctorRequest body) async {
    final HttpService httpService = HttpService();

    final result = httpService.put<DoctorResponse>(
      endpoint: '$_doctorEndpoint/$id',
      data: body.toJson(),
      fromJson: DoctorResponse.fromJson,
    );

    return result;
  }
}
