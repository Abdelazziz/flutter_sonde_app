part of 'login_screen_cubit.dart';

class LoginScreenState extends Equatable {
  const LoginScreenState({
    required this.formKey,
    required this.usernameController,
    required this.passwordController,
    this.isPasswordVisible = false,
    this.isLoading = false,
    this.isError = false,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController usernameController;
  final TextEditingController passwordController;
  final bool isPasswordVisible;
  final bool isLoading;
  final bool isError;

  @override
  List<Object> get props => [
        isPasswordVisible,
        formKey,
        usernameController,
        passwordController,
        isLoading,
        isError,
      ];

  LoginScreenState copyWith({
    GlobalKey<FormState>? formKey,
    TextEditingController? usernameController,
    TextEditingController? passwordController,
    bool? isPasswordVisible,
    bool? isLoading,
    bool? isError,
  }) {
    return LoginScreenState(
      formKey: formKey ?? this.formKey,
      usernameController: usernameController ?? this.usernameController,
      passwordController: passwordController ?? this.passwordController,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isLoading: isLoading ?? this.isLoading,
      isError: isError ?? this.isError,
    );
  }
}
