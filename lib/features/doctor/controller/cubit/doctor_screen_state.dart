part of 'doctor_screen_cubit.dart';

class DoctorScreenState extends Equatable {
  const DoctorScreenState({
    this.isLoading = false,
    this.isError = false,
    this.doctors = const [],
  });

  final bool isLoading;
  final bool isError;
  final List<DoctorResponse> doctors;

  @override
  List<Object> get props => [
        isLoading,
        isError,
        doctors,
      ];

  DoctorScreenState copyWith({
    bool? isLoading,
    bool? isError,
    List<DoctorResponse>? doctors,
  }) {
    return DoctorScreenState(
      isLoading: isLoading ?? this.isLoading,
      isError: isError ?? this.isError,
      doctors: doctors ?? this.doctors,
    );
  }
}
