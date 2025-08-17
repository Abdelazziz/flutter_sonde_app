part of 'probe_cubit.dart';

class ProbeState extends Equatable {
  const ProbeState({
    this.isError = false,
    this.isLoading = false,
    this.probes = const [],
  });

  final bool isError;
  final bool isLoading;
  final List<ProbeResponse> probes;

  @override
  List<Object> get props => [
        isError,
        isLoading,
        probes,
      ];

  ProbeState copyWith({
    bool? isError,
    bool? isLoading,
    List<ProbeResponse>? probes,
  }) {
    return ProbeState(
      isError: isError ?? this.isError,
      isLoading: isLoading ?? this.isLoading,
      probes: probes ?? this.probes,
    );
  }
}
