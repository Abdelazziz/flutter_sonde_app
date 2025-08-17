import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/app_navigator.dart';
import 'package:hospital_app/features/probe/model/probe_response.dart';
import 'package:hospital_app/features/probe/repository/probe_repository.dart';

part 'probe_state.dart';

class ProbeCubit extends Cubit<ProbeState> {
  ProbeCubit(
    this.probeRepository,
    this.appNavigator,
  ) : super(ProbeState()) {
    _fetchData();
  }

  final ProbeRepository probeRepository;
  final AppNavigator appNavigator;

  void _fetchData() async {
    try {
      emit(state.copyWith(isLoading: true));

      final probes = await probeRepository.getAllProbes();

      emit(state.copyWith(isLoading: false));

      emit(state.copyWith(probes: probes));
    } catch (e) {
      emit(state.copyWith(
        isError: true,
        isLoading: false,
      ));
      throw Exception(e);
    }
  }

  void showAddProbDialog() {}
}
