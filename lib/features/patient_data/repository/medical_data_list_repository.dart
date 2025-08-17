import 'package:hospital_app/core/service/http_service.dart';
import 'package:hospital_app/features/patient_data/model/data_patient_request.dart';
import 'package:hospital_app/features/patient_data/model/medical_data_patient.dart';
import 'package:hospital_app/features/patient_data/model/patient_filter.dart';

class MedicalDataListRepository {
  const MedicalDataListRepository();

  final String _medicalDataEndpoint = '/medical-data-patient';
  final String _medicalDataActiveFilter = '/medical-data-patient/filter';
  final String _medicalDataHistoryFilter = '/medical-data-patient/history';

  Future<List<MedicalDataPatient>> getAllMedicalData() async {
    final HttpService httpService = HttpService();
    final result = await httpService.getList<MedicalDataPatient>(
      endpoint: _medicalDataEndpoint,
      fromJson: MedicalDataPatient.fromJson,
    );

    return result;
  }

  Future<List<MedicalDataPatient>> getMedicalDataPatientsActiveFilter(
    int page,
    int size,
    PatientFilter body,
  ) async {
    final HttpService httpService = HttpService();
    final result = await httpService.postList<MedicalDataPatient>(
      endpoint: '$_medicalDataActiveFilter?page=$page&size=$size',
      body: body.toJson(),
      fromJson: MedicalDataPatient.fromJson,
    );

    return result;
  }

  Future<List<MedicalDataPatient>> getMedicalDataPatientsHistoryFilter(
    int page,
    int size,
    PatientFilter body,
  ) async {
    final HttpService httpService = HttpService();
    final result = await httpService.postList<MedicalDataPatient>(
      endpoint: '$_medicalDataHistoryFilter?page=$page&size=$size',
      body: body.toJson(),
      fromJson: MedicalDataPatient.fromJson,
    );

    return result;
  }

  Future<MedicalDataPatient?> addMedicalDataPatient(
      DataPatientRequest body) async {
    final HttpService httpService = HttpService();

    final result = httpService.post<MedicalDataPatient>(
      endpoint: _medicalDataEndpoint,
      body: body.toJson(),
      fromJson: MedicalDataPatient.fromJson,
    );

    return result;
  }

  Future<MedicalDataPatient?> updateMedicalDataPatient(
    int id,
    DataPatientRequest body,
  ) async {
    final HttpService httpService = HttpService();

    final result = httpService.put<MedicalDataPatient>(
      endpoint: '$_medicalDataEndpoint/$id',
      data: body.toJson(),
      fromJson: MedicalDataPatient.fromJson,
    );

    return result;
  }
}
