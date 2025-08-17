import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/app_navigator.dart';
import 'package:hospital_app/features/doctor/model/doctor_response.dart';
import 'package:hospital_app/features/doctor/model/doctor_request.dart';
import 'package:hospital_app/features/doctor/repository/doctor_repository.dart';
import 'package:hospital_app/utils/msg.dart';
import 'package:hospital_app/utils/shared_pref.dart';
import 'package:hospital_app/utils/string_extention.dart';

part 'add_doctor_dialog_state.dart';

class AddDoctorDialogCubit extends Cubit<AddDoctorDialogState> {
  AddDoctorDialogCubit(
    this.doctorRepository,
    this.appNavigator, {
    this.isUpdate = false,
    this.doctoData,
  }) : super(
          AddDoctorDialogState(
            formKey: GlobalKey<FormState>(),
            nameController: TextEditingController(),
            usernameController: TextEditingController(),
            passwordController: TextEditingController(),
            confirmPasswordController: TextEditingController(),
          ),
        ) {
    if (isUpdate) {
      _fillUpdatedDoctor();
    }
  }

  static Map<String, String> roleMap = {
    '0': 'DOCTOR',
    '1': 'ADMIN',
  };

  final DoctorRepository doctorRepository;
  final AppNavigator appNavigator;
  final bool isUpdate;
  final DoctorResponse? doctoData;

  final _passwordTemplate = 'Jht//?-0(88)<{{JHG}}//]]]]|@||]|||KNRW-G4@';

  void onRoleChanged(String? value) =>
      emit(state.copyWith(selectedRole: value));

  String? validateName(String? value) {
    if (value.isNullOrEmpty || value!.trim().length < 5) {
      return 'Please enter a valid name';
    }

    return null;
  }

  String? validateUserName(String? value) {
    if (value.isNullOrEmpty ||
        value!.trim().length <= 2 ||
        value.trim().length >= 8) {
      return 'Please enter a valid userName between 3 and 8 caracters';
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value.isNullOrEmpty || value!.trim().length < 6) {
      return Msg.passwordserrorLength;
    }

    return null;
  }

  String? validatePasswordConfirm(String? value) {
    if (value.isNullOrEmpty || value!.trim().length < 6) {
      return Msg.passwordserrorLength;
    }

    if (value != state.passwordController.text) {
      return Msg.passwordNotMatch;
    }

    return null;
  }

  void setPasswordConfirmVisibility() => emit(state.copyWith(
        isPasswordConfirmVisible: !state.isPasswordConfirmVisible,
      ));

  void setPasswordVisibility() => emit(state.copyWith(
        isPasswordVisible: !state.isPasswordVisible,
      ));

  void _fillUpdatedDoctor() {
    final selectedRole = doctoData!.role.contains('DOCTOR') ? '0' : '1';

    state.nameController.text = doctoData!.name;
    state.usernameController.text = doctoData!.userName;
    state.passwordController.text = _passwordTemplate;
    state.confirmPasswordController.text = _passwordTemplate;

    emit(
      state.copyWith(
        selectedRole: selectedRole,
      ),
    );
  }

  void onAddUpdateDoctor() async {
    if (state.formKey.currentState?.validate() ?? false) {
      try {
        final token = SharedPrefs.getString(Msg.tokenKey);
        if (token.isNullOrEmpty) {
          emit(state.copyWith(isError: true));
          return;
        }

        final role = state.selectedRole == '0'
            ? RoleDoctor.doctor.roleName
            : RoleDoctor.admin.roleName;
        final doctorRequest = DoctorRequest(
          name: state.nameController.text.trim(),
          userName: state.usernameController.text.trim(),
          password: state.passwordController.text.trim(),
          role: role,
          isPasswordUpdated:
              (isUpdate && state.passwordController.text != _passwordTemplate)
                  .toString(),
        );

        emit(state.copyWith(isLoading: true));

        final doctorResponse = isUpdate
            ? await doctorRepository.updateDoctor(
                doctoData!.id,
                doctorRequest,
              )
            : await doctorRepository.addDoctor(
                doctorRequest,
              );

        emit(state.copyWith(isLoading: false));

        appNavigator.popBackVal(doctorResponse);
      } catch (e) {
        emit(state.copyWith(
          isError: true,
          isLoading: false,
        ));
        throw Exception(e);
      }
    }
  }

  @override
  Future<void> close() {
    state.usernameController.dispose();
    state.nameController.dispose();
    state.passwordController.dispose();
    state.confirmPasswordController.dispose();

    return super.close();
  }
}
