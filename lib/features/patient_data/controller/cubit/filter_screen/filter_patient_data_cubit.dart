import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/app_navigator.dart';
import 'package:hospital_app/features/doctor/model/doctor_response.dart';
import 'package:hospital_app/features/doctor/repository/doctor_repository.dart';
import 'package:hospital_app/features/patient_data/model/patient_filter.dart';
import 'package:hospital_app/utils/app_config.dart';
import 'package:hospital_app/utils/msg.dart';
import 'package:hospital_app/utils/string_extention.dart';
import 'package:intl/intl.dart';

part 'filter_patient_data_state.dart';

class FilterPatientDataCubit extends Cubit<FilterPatientDataState> {
  FilterPatientDataCubit(
    this.doctorRepository,
    this.appNavigator,
    this.patientFilter,
  ) : super(const FilterPatientDataState()) {
    _init();
  }

  final DoctorRepository doctorRepository;
  final AppNavigator appNavigator;
  final PatientFilter? patientFilter;

  static Map<String, String> sexMap = {
    'H': 'Homme',
    'F': 'Femme',
  };

  Future<void> _init() async {
    try {
      emit(state.copyWith(isLoading: true));
      final doctors = await doctorRepository.getAllDoctors();

      emit(state.copyWith(
        isLoading: false,
        doctors: doctors,
      ));

      _loadFilter();
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
      ));

      throw Exception('${Msg.notFoundData}: $e');
    }
  }

  void _loadFilter() {
    if (patientFilter != null && patientFilter!.hasContent) {
      emit(
        state.copyWith(
          sex: patientFilter!.sexCode,
          selectedDoctor: patientFilter!.userName,
          selectedStarDate: patientFilter!.startDate,
          selectedStarDateFormat: patientFilter!.startDate != null
              ? DateFormat(AppConfig.dateFormat)
                  .format(patientFilter!.startDate!)
              : null,
          selectedEndDate: patientFilter!.endDate,
          selectedEndDateFormat: patientFilter!.endDate != null
              ? DateFormat(AppConfig.dateFormat).format(patientFilter!.endDate!)
              : null,
          patientFilter: patientFilter,
        ),
      );
    }
  }

  void onSexSelected(String sex) => emit(state.copyWith(sex: sex));

  void onChangedDoctor(String? value) =>
      emit(state.copyWith(selectedDoctor: value));

  void onApplyFliter() {
    emit(
      state.copyWith(
        isError: false,
      ),
    );

    if (state.selectedStarDate != null && state.selectedEndDate != null) {
      emit(
        state.copyWith(
          isError: state.selectedEndDate!.isBefore(state.selectedStarDate!),
        ),
      );
    }

    if (state.isError) {
      return;
    }

    final doctorName = _getDoctorName(state.selectedDoctor);

    final filterPatientDate = PatientFilter(
      sexCode: state.sex,
      doctorName: doctorName,
      userName: state.selectedDoctor,
      startDate: state.selectedStarDate,
      endDate: state.selectedEndDate,
    );

    emit(
      state.copyWith(
        patientFilter: filterPatientDate,
      ),
    );

    appNavigator.popBackVal(
      filterPatientDate.hasContent ? filterPatientDate : PatientFilter.init(),
    );
  }

  String? _getDoctorName(String? value) => value.isNullOrEmpty
      ? null
      : state.doctors
          .firstWhere(
            (e) => e.userName == value,
          )
          .name;

  void onResetFilters() => emit(state.copyWith(
        isResetFilter: true,
      ));

  void popBackVal() => appNavigator.popBackVal(state.patientFilter);

  Future<void> pickStartDate() async {
    final DateTime? picked = await showDatePicker(
      context: appNavigator.context,
      initialDate: state.selectedStarDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      emit(
        state.copyWith(
          selectedStarDate: picked,
          selectedStarDateFormat:
              DateFormat(AppConfig.dateFormat).format(picked),
        ),
      );
    }
  }

  Future<void> pickEndDate() async {
    final DateTime? picked = await showDatePicker(
      context: appNavigator.context,
      initialDate: state.selectedEndDate ?? DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      emit(
        state.copyWith(
          selectedEndDate: picked,
          selectedEndDateFormat:
              DateFormat(AppConfig.dateFormat).format(picked),
        ),
      );
    }
  }
}
