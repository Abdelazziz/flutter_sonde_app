part of 'filter_patient_data_cubit.dart';

class FilterPatientDataState extends Equatable {
  const FilterPatientDataState({
    this.sex = '',
    this.isLoading = false,
    this.isError = false,
    this.doctors = const [],
    this.selectedDoctor,
    this.patientFilter,
    this.selectedStarDate,
    this.selectedStarDateFormat,
    this.selectedEndDate,
    this.selectedEndDateFormat,
  });

  final String sex;
  final bool isLoading;
  final bool isError;
  final List<DoctorResponse> doctors;
  final String? selectedDoctor;
  final PatientFilter? patientFilter;
  final DateTime? selectedStarDate;
  final String? selectedStarDateFormat;
  final DateTime? selectedEndDate;
  final String? selectedEndDateFormat;

  @override
  List<Object?> get props => [
        sex,
        isLoading,
        isError,
        doctors,
        selectedDoctor,
        patientFilter,
        selectedStarDate,
        selectedStarDateFormat,
        selectedEndDate,
        selectedEndDateFormat,
      ];

  FilterPatientDataState copyWith({
    String? sex,
    bool? isLoading,
    bool? isError,
    List<DoctorResponse>? doctors,
    String? selectedDoctor,
    PatientFilter? patientFilter,
    bool isResetFilter = false,
    DateTime? selectedStarDate,
    String? selectedStarDateFormat,
    DateTime? selectedEndDate,
    String? selectedEndDateFormat,
  }) {
    return FilterPatientDataState(
      doctors: doctors ?? this.doctors,
      patientFilter: patientFilter ?? this.patientFilter,
      isLoading: isLoading ?? this.isLoading,
      isError: isError ?? this.isError,
      sex: isResetFilter ? '' : sex ?? this.sex,
      selectedDoctor:
          isResetFilter ? null : selectedDoctor ?? this.selectedDoctor,
      selectedStarDate:
          isResetFilter ? null : selectedStarDate ?? this.selectedStarDate,
      selectedStarDateFormat: isResetFilter
          ? null
          : selectedStarDateFormat ?? this.selectedStarDateFormat,
      selectedEndDate:
          isResetFilter ? null : selectedEndDate ?? this.selectedEndDate,
      selectedEndDateFormat: isResetFilter
          ? null
          : selectedEndDateFormat ?? this.selectedEndDateFormat,
    );
  }
}
