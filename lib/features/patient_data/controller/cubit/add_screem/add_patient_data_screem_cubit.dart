import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/app_navigator.dart';
import 'package:hospital_app/features/doctor/model/doctor_response.dart';
import 'package:hospital_app/features/doctor/repository/doctor_repository.dart';
import 'package:hospital_app/features/patient_data/model/data_patient_request.dart';
import 'package:hospital_app/features/patient_data/model/medical_data_patient.dart';
import 'package:hospital_app/features/patient_data/repository/medical_data_list_repository.dart';
import 'package:hospital_app/features/probe/model/probe_response.dart';
import 'package:hospital_app/features/probe/repository/probe_repository.dart';
import 'package:hospital_app/utils/app_config.dart';
import 'package:hospital_app/utils/string_extention.dart';
import 'package:intl/intl.dart';

part 'add_patient_data_screem_state.dart';

class AddPatientDataScreemCubit extends Cubit<AddPatientDataScreemState> {
  AddPatientDataScreemCubit(
    this.medicalDataListRepository,
    this.appNavigator,
    this.doctorRepository,
    this.probeRepository,
    this.medicalDataPatient,
  ) : super(AddPatientDataScreemState(
          formKey: GlobalKey<FormState>(),
          nameController: TextEditingController(),
          birthDateController: TextEditingController(),
          numberController: TextEditingController(),
          adressController: TextEditingController(),
          descController: TextEditingController(),
          startDateController: TextEditingController(),
          endDateController: TextEditingController(),
        )) {
    _fetchAndUpdateData();
  }

  final MedicalDataListRepository medicalDataListRepository;
  final AppNavigator appNavigator;
  final DoctorRepository doctorRepository;
  final ProbeRepository probeRepository;
  final MedicalDataPatient? medicalDataPatient;

  static Map<String, String> sexMap = {
    'H': 'Homme',
    'F': 'Femme',
  };

  void _fetchAndUpdateData() async {
    try {
      emit(state.copyWith(isLoading: true));

      final results = await Future.wait(
        [
          doctorRepository.getAllDoctors(),
          probeRepository.getAllProbes(),
        ],
      );

      final doctors = results[0] as List<DoctorResponse>;
      final probes = results[1] as List<ProbeResponse>;

      emit(
        state.copyWith(
          isLoading: false,
          doctors: doctors,
          probes: probes,
        ),
      );

      _fillDataToBeUpdated();
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        isError: true,
      ));
      throw Exception(e);
    }
  }

  void _fillDataToBeUpdated() {
    if (medicalDataPatient != null) {
      final selectedDoctor = state.doctors
          .firstWhere((el) => el.name == medicalDataPatient!.doctorName)
          .id;
      final selectedProbe = state.probes
          .firstWhere((el) => el.name == medicalDataPatient!.probeName)
          .id;

      state.nameController.text = medicalDataPatient!.name;
      state.birthDateController.text = DateFormat(AppConfig.dateFormat)
          .format(medicalDataPatient!.birthdate);
      state.numberController.text = medicalDataPatient!.phone;
      state.adressController.text = medicalDataPatient!.address;
      state.descController.text = medicalDataPatient!.description;
      state.startDateController.text = DateFormat(AppConfig.dateFormat)
          .format(medicalDataPatient!.startdate);
      state.endDateController.text =
          DateFormat(AppConfig.dateFormat).format(medicalDataPatient!.enddate);

      emit(state.copyWith(
        selectedSex: medicalDataPatient!.sex,
        selectedDoctor: selectedDoctor,
        selectedProbe: selectedProbe,
        isReadOnly: false,
      ));
    }
  }

  String? validateName(String? value) {
    if (value.isNullOrEmpty || value!.length < 5) {
      return 'Le Nom est trop court';
    }

    return null;
  }

  String? validateDate(
    String? value, {
    int rangeDate = 0,
  }) {
    if (value.isNullOrEmpty) {
      return 'Date obligatoire';
    }

    try {
      DateTime enteredDate =
          DateFormat(AppConfig.dateFormat).parseStrict(value!);

      if (rangeDate == 0 && enteredDate.isAfter(DateTime.now())) {
        return 'Date ne peut pas etre en future';
      }

      if (rangeDate == 1 &&
          medicalDataPatient == null &&
          (enteredDate.isAfter(DateTime.now()) ||
              (enteredDate.isBefore(
                DateTime.now().subtract(
                  const Duration(days: 9),
                ),
              )))) {
        return 'Interval nom valide';
      }

      if (rangeDate == 2) {
        DateTime startDate = DateFormat(AppConfig.dateFormat)
            .parseStrict(state.startDateController.text);

        if (enteredDate.isBefore(startDate)) {
          return 'La Date fin doit etre superieur a la date debut';
        }
      }
    } catch (e) {
      return 'Format Invalide. Utiliser dd/MM/yyyy';
    }

    return null;
  }

  void onDateStartChanged(String? value) {
    try {
      if (value.isNullOrEmpty) {
        emit(state.copyWith(isReadOnly: true));
        return;
      }

      DateTime enteredDate =
          DateFormat(AppConfig.dateFormat).parseStrict(value!);

      if (enteredDate.isAfter(DateTime.now()) ||
          enteredDate.isBefore(
            DateTime.now().subtract(
              const Duration(days: 8),
            ),
          )) {
        emit(state.copyWith(isReadOnly: true));
        return;
      }

      emit(state.copyWith(isReadOnly: false));
    } catch (e) {
      emit(state.copyWith(isReadOnly: true));
    }
  }

  String? validateSex(String? value) {
    if (value.isNullOrEmpty) {
      return 'Le sex est obligatoire';
    }

    return null;
  }

  void onSexChanged(String? value) => emit(state.copyWith(selectedSex: value));

  String? validateDoctor(int? value) {
    if (value == null || value < 0) {
      return 'Le Medecin est obligatoire';
    }

    return null;
  }

  void onDoctorChanged(int? value) =>
      emit(state.copyWith(selectedDoctor: value));

  String? validateProbe(int? value) {
    if (value == null || value < 0) {
      return 'La Sonde est obligatoire';
    }

    return null;
  }

  void onProbeChanged(int? value) => emit(state.copyWith(selectedProbe: value));

  Future<void> selectBirthDate(
    BuildContext context,
  ) async {
    DateTime initialDate = DateTime.now();
    DateTime firstDate = DateTime(1900);
    DateTime lastDate = DateTime.now();

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (pickedDate != null && pickedDate != initialDate) {
      state.birthDateController.text =
          DateFormat(AppConfig.dateFormat).format(pickedDate);
    }
  }

  Future<void> selectStartDate(
    BuildContext context,
  ) async {
    DateTime initialDate = !state.startDateController.text.isNullOrEmpty
        ? DateFormat(AppConfig.dateFormat).parse(state.startDateController.text)
        : DateTime.now();
    DateTime firstDate = DateTime.now().subtract(const Duration(days: 7));
    DateTime lastDate = DateTime.now();

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (pickedDate != null && pickedDate != initialDate) {
      state.startDateController.text =
          DateFormat(AppConfig.dateFormat).format(pickedDate);

      onDateStartChanged(state.startDateController.text);
    }
  }

  Future<void> selectEndDate(
    BuildContext context,
  ) async {
    if (state.isReadOnly) {
      return;
    }

    DateTime initialDate = !state.endDateController.text.isNullOrEmpty
        ? DateFormat(AppConfig.dateFormat).parse(state.endDateController.text)
        : DateTime.now();
    DateTime firstDate = DateTime.now();
    DateTime lastDate = DateTime.now().add(const Duration(days: 600));

    final pickedDate = await showDatePicker(
      context: context,
      initialDate: initialDate,
      firstDate: firstDate,
      lastDate: lastDate,
    );

    if (pickedDate != null && pickedDate != initialDate) {
      state.endDateController.text =
          DateFormat(AppConfig.dateFormat).format(pickedDate);
    }
  }

  void onSubmitData() async {
    if (state.formKey.currentState?.validate() ?? false) {
      try {
        emit(state.copyWith(isLoading: true));

        final dataPatientRequest = DataPatientRequest(
          name: state.nameController.text,
          birthdate: state.birthDateController.text,
          sex: state.selectedSex!,
          phone: state.numberController.text,
          address: state.adressController.text,
          description: state.descController.text,
          startdate: state.startDateController.text,
          enddate: state.endDateController.text,
          hospitalid: 101,
          doctorid: state.selectedDoctor!,
          probeid: state.selectedProbe!,
        );

        final result = medicalDataPatient != null
            ? await medicalDataListRepository.updateMedicalDataPatient(
                medicalDataPatient!.id!,
                dataPatientRequest,
              )
            : await medicalDataListRepository
                .addMedicalDataPatient(dataPatientRequest);

        if (result == null) {
          emit(state.copyWith(
            isLoading: false,
            isError: true,
          ));
          return;
        }

        appNavigator.popBackVal(result);
      } catch (e) {
        emit(state.copyWith(
          isLoading: false,
          isError: true,
        ));
        throw Exception(e);
      }
    }
  }

  @override
  Future<void> close() {
    state.descController.dispose();
    state.nameController.dispose();
    state.adressController.dispose();
    state.numberController.dispose();
    state.endDateController.dispose();
    state.startDateController.dispose();
    state.birthDateController.dispose();

    return super.close();
  }
}
