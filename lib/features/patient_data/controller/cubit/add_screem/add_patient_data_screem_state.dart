part of 'add_patient_data_screem_cubit.dart';

class AddPatientDataScreemState extends Equatable {
  const AddPatientDataScreemState({
    required this.formKey,
    required this.nameController,
    required this.birthDateController,
    required this.numberController,
    required this.adressController,
    required this.descController,
    required this.startDateController,
    required this.endDateController,
    this.selectedSex,
    this.selectedDoctor,
    this.selectedProbe,
    this.isReadOnly = true,
    this.isLoading = false,
    this.isError = false,
    this.doctors = const [],
    this.probes = const [],
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController nameController;
  final TextEditingController birthDateController;
  final TextEditingController numberController;
  final TextEditingController adressController;
  final TextEditingController descController;
  final TextEditingController startDateController;
  final TextEditingController endDateController;

  final String? selectedSex;
  final int? selectedDoctor;
  final int? selectedProbe;

  final bool isReadOnly;
  final bool isLoading;
  final bool isError;

  final List<DoctorResponse> doctors;
  final List<ProbeResponse> probes;

  @override
  List<Object?> get props {
    return [
      formKey,
      nameController,
      birthDateController,
      numberController,
      adressController,
      descController,
      startDateController,
      endDateController,
      selectedSex,
      isReadOnly,
      isLoading,
      isError,
      doctors,
      selectedDoctor,
      probes,
      selectedProbe,
    ];
  }

  AddPatientDataScreemState copyWith({
    GlobalKey<FormState>? formKey,
    TextEditingController? nameController,
    TextEditingController? birthDateController,
    TextEditingController? numberController,
    TextEditingController? adressController,
    TextEditingController? descController,
    TextEditingController? startDateController,
    TextEditingController? endDateController,
    String? selectedSex,
    int? selectedDoctor,
    int? selectedProbe,
    bool? isReadOnly,
    bool? isLoading,
    bool? isError,
    List<DoctorResponse>? doctors,
    List<ProbeResponse>? probes,
  }) {
    return AddPatientDataScreemState(
      formKey: formKey ?? this.formKey,
      nameController: nameController ?? this.nameController,
      birthDateController: birthDateController ?? this.birthDateController,
      numberController: numberController ?? this.numberController,
      adressController: adressController ?? this.adressController,
      descController: descController ?? this.descController,
      startDateController: startDateController ?? this.startDateController,
      endDateController: endDateController ?? this.endDateController,
      selectedSex: selectedSex ?? this.selectedSex,
      selectedDoctor: selectedDoctor ?? this.selectedDoctor,
      selectedProbe: selectedProbe ?? this.selectedProbe,
      isReadOnly: isReadOnly ?? this.isReadOnly,
      isLoading: isLoading ?? this.isLoading,
      isError: isError ?? this.isError,
      doctors: doctors ?? this.doctors,
      probes: probes ?? this.probes,
    );
  }
}
