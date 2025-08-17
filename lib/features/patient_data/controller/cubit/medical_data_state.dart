part of 'medical_data_cubit.dart';

class MedicalDataState extends Equatable {
  const MedicalDataState({
    this.medicalDataPatients = const [],
    required this.searchController,
    required this.scrollController,
    required this.searchFocusNode,
    this.isLoading = false,
    this.isError = false,
    this.isClearSerachIconVisible = false,
    this.isFilterAdd = false,
    required this.patientFilter,
    this.currentPage = 0,
    this.hasMore = true,
  });

  final List<MedicalDataPatient> medicalDataPatients;
  final TextEditingController searchController;
  final ScrollController scrollController;
  final FocusNode searchFocusNode;
  final bool isLoading;
  final bool isError;
  final bool isClearSerachIconVisible;
  final bool isFilterAdd;
  final PatientFilter patientFilter;

  final int currentPage;

  final bool hasMore;

  @override
  List<Object> get props => [
        isLoading,
        medicalDataPatients,
        isError,
        searchController,
        searchFocusNode,
        isClearSerachIconVisible,
        isFilterAdd,
        patientFilter,
        currentPage,
        hasMore,
        scrollController,
      ];

  MedicalDataState copyWith({
    List<MedicalDataPatient>? medicalDataPatients,
    TextEditingController? searchController,
    FocusNode? searchFocusNode,
    bool? isLoading,
    bool? isError,
    bool? isClearSerachIconVisible,
    bool? isFilterAdd,
    PatientFilter? patientFilter,
    int? currentPage,
    bool? hasMore,
    ScrollController? scrollController,
  }) {
    return MedicalDataState(
      medicalDataPatients: medicalDataPatients ?? this.medicalDataPatients,
      searchController: searchController ?? this.searchController,
      scrollController: scrollController ?? this.scrollController,
      searchFocusNode: searchFocusNode ?? this.searchFocusNode,
      isLoading: isLoading ?? this.isLoading,
      isError: isError ?? this.isError,
      isClearSerachIconVisible:
          isClearSerachIconVisible ?? this.isClearSerachIconVisible,
      isFilterAdd: isFilterAdd ?? this.isFilterAdd,
      patientFilter: patientFilter ?? this.patientFilter,
      currentPage: currentPage ?? this.currentPage,
      hasMore: hasMore ?? this.hasMore,
    );
  }
}
