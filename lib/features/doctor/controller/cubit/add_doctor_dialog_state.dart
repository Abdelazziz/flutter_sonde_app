part of 'add_doctor_dialog_cubit.dart';

class AddDoctorDialogState extends Equatable {
  const AddDoctorDialogState({
    this.isLoading = false,
    required this.formKey,
    required this.nameController,
    required this.usernameController,
    required this.passwordController,
    required this.confirmPasswordController,
    this.selectedRole,
    this.isPasswordVisible = false,
    this.isPasswordConfirmVisible = false,
    this.isError = false,
  });

  final GlobalKey<FormState> formKey;

  final TextEditingController nameController;
  final TextEditingController passwordController;
  final TextEditingController confirmPasswordController;
  final TextEditingController usernameController;
  final String? selectedRole;

  final bool isLoading;
  final bool isPasswordVisible;
  final bool isPasswordConfirmVisible;
  final bool isError;

  @override
  List<Object?> get props => [
        isLoading,
        formKey,
        nameController,
        usernameController,
        passwordController,
        confirmPasswordController,
        selectedRole,
        isPasswordVisible,
        isPasswordConfirmVisible,
        isError,
      ];

  AddDoctorDialogState copyWith({
    GlobalKey<FormState>? formKey,
    TextEditingController? nameController,
    TextEditingController? passwordController,
    TextEditingController? confirmPasswordController,
    TextEditingController? usernameController,
    String? selectedRole,
    bool? isLoading,
    bool? isPasswordVisible,
    bool? isPasswordConfirmVisible,
    bool? isError,
  }) {
    return AddDoctorDialogState(
      formKey: formKey ?? this.formKey,
      nameController: nameController ?? this.nameController,
      passwordController: passwordController ?? this.passwordController,
      confirmPasswordController:
          confirmPasswordController ?? this.confirmPasswordController,
      usernameController: usernameController ?? this.usernameController,
      selectedRole: selectedRole ?? this.selectedRole,
      isLoading: isLoading ?? this.isLoading,
      isPasswordVisible: isPasswordVisible ?? this.isPasswordVisible,
      isPasswordConfirmVisible:
          isPasswordConfirmVisible ?? this.isPasswordConfirmVisible,
      isError: isError ?? this.isError,
    );
  }
}
