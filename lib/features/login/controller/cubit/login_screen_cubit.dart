import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/features/auth/provider/user_store.dart';
import 'package:hospital_app/features/auth/repository/authrepository.dart';
import 'package:hospital_app/utils/msg.dart';
import 'package:hospital_app/utils/string_extention.dart';

part 'login_screen_state.dart';

class LoginScreenCubit extends Cubit<LoginScreenState> {
  LoginScreenCubit({
    required this.authRepository,
    required this.userStore,
  }) : super(
          LoginScreenState(
            formKey: GlobalKey<FormState>(),
            usernameController: TextEditingController(),
            passwordController: TextEditingController(),
          ),
        );

  final Authrepository authRepository;
  final UserStore userStore;

  String? validateUserName(String? value) {
    if (value.isNullOrEmpty || value!.trim().length <= 2) {
      return Msg.userNameEmpty;
    }

    return null;
  }

  String? validatePassword(String? value) {
    if (value.isNullOrEmpty) {
      return Msg.passwordEmpty;
    }

    if (value!.trim().length < 6) {
      return Msg.passwordserrorLength;
    }
    return null;
  }

  void onLoginPressed() async {
    if (state.formKey.currentState?.validate() ?? false) {
      try {
        emit(state.copyWith(isLoading: true));

        final loginResponse = await authRepository.login(
          state.usernameController.text,
          state.passwordController.text,
        );

        userStore.login(loginResponse);
      } catch (e) {
        emit(state.copyWith(
          isLoading: false,
          isError: true,
        ));

        throw Exception(Msg.invalidCredentials);
      }
    }
  }

  void setPasswordVisibility() => emit(
        state.copyWith(
          isPasswordVisible: !state.isPasswordVisible,
        ),
      );

  @override
  Future<void> close() {
    state.usernameController.dispose();
    state.passwordController.dispose();

    return super.close();
  }
}
