import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/app_navigator.dart';
import 'package:hospital_app/features/auth/provider/user_store.dart';
import 'package:hospital_app/features/doctor/model/doctor_response.dart';
import 'package:hospital_app/features/doctor/repository/doctor_repository.dart';
import 'package:hospital_app/features/doctor/view/dialog/add__update_doctor_dialog.dart';
import 'package:hospital_app/utils/msg.dart';

part 'doctor_screen_state.dart';

class DoctorScreenCubit extends Cubit<DoctorScreenState> {
  DoctorScreenCubit(
    this.doctorRepository,
    this.appNavigator,
    this.userStore,
  ) : super(const DoctorScreenState()) {
    _fetchAllDoctors();
  }

  final DoctorRepository doctorRepository;
  final AppNavigator appNavigator;
  final UserStore userStore;

  Future<void> _fetchAllDoctors() async {
    try {
      emit(state.copyWith(isLoading: true));
      final doctors = await doctorRepository.getAllDoctors();
      emit(state.copyWith(
        isLoading: false,
        doctors: doctors,
      ));
    } catch (e) {
      emit(state.copyWith(
        isLoading: false,
        isError: true,
      ));
      throw Exception(e);
    }
  }

  void showAddDoctorDialog() async {
    if (!_isRoleMatch) {
      return;
    }

    final result = await appNavigator.showNativeDialog<DoctorResponse>(
      dialogWidget: const AddUpdateDoctorDialog(
        title: Msg.addDoctorText,
      ),
    );

    if (result != null) {
      final doctors = [...state.doctors, result];
      emit(state.copyWith(doctors: doctors));

      if (appNavigator.context.mounted) {
        ScaffoldMessenger.of(appNavigator.context).showSnackBar(
          const SnackBar(
            content: Text(Msg.successOperation),
          ),
        );
      }
    }
  }

  void showUpdateDoctorDialog(DoctorResponse doctoData) async {
    if (!_isRoleMatch) {
      return;
    }

    final result = await appNavigator.showNativeDialog<DoctorResponse>(
      dialogWidget: AddUpdateDoctorDialog(
        title: Msg.updateText,
        isUpdate: true,
        doctoData: doctoData,
      ),
    );

    if (result != null) {
      final updatedDoctors = List<DoctorResponse>.from(state.doctors);
      final index =
          updatedDoctors.indexWhere((doctor) => doctor.id == result.id);

      if (index != -1) {
        updatedDoctors[index] = result;
        emit(state.copyWith(doctors: updatedDoctors));
      }

      if (appNavigator.context.mounted) {
        ScaffoldMessenger.of(appNavigator.context).showSnackBar(
          const SnackBar(
            content: Text(Msg.successOperation),
          ),
        );
      }
    }
  }

  bool get _isRoleMatch {
    final user = userStore.user;
    if (!user!.roles.contains(RoleDoctor.admin.roleName)) {
      appNavigator.showAppDialog(
        title: 'Error',
        content: const Text(Msg.unauthorizedRoleError),
      );
      return false;
    }

    return true;
  }
}
