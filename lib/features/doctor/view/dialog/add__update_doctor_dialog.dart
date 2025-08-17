import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/app_navigator.dart';
import 'package:hospital_app/features/doctor/controller/cubit/add_doctor_dialog_cubit.dart';
import 'package:hospital_app/features/doctor/model/doctor_response.dart';
import 'package:hospital_app/features/doctor/repository/doctor_repository.dart';
import 'package:hospital_app/utils/context_extention.dart';
import 'package:hospital_app/utils/msg.dart';

class AddUpdateDoctorDialog extends StatelessWidget {
  const AddUpdateDoctorDialog({
    super.key,
    required this.title,
    this.isUpdate = false,
    this.isCurrentUser = false,
    this.doctoData,
  });

  final String title;
  final bool isUpdate;
  final bool isCurrentUser;
  final DoctorResponse? doctoData;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => AddDoctorDialogCubit(
        DoctorRepository(),
        AppNavigator(context),
        isUpdate: isUpdate,
        doctoData: doctoData,
      ),
      child: BlocBuilder<AddDoctorDialogCubit, AddDoctorDialogState>(
        builder: (context, state) {
          return state.isLoading
              ? const Center(
                  child: CircularProgressIndicator(),
                )
              : AlertDialog(
                  titlePadding: const EdgeInsets.only(
                    top: 16,
                    left: 24,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                  title: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Text(
                          title,
                          style: context.theme.textTheme.titleLarge?.copyWith(
                            color: Colors.deepPurpleAccent,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      Align(
                        alignment: Alignment.topRight,
                        child: IconButton(
                          onPressed: () => Navigator.of(context).pop(),
                          icon: const Icon(
                            Icons.close_outlined,
                            size: 22,
                          ),
                        ),
                      ),
                    ],
                  ),
                  content: Form(
                    key: state.formKey,
                    autovalidateMode: AutovalidateMode.onUserInteraction,
                    child: SingleChildScrollView(
                      child: SizedBox(
                        width: context.widthDevice * 0.65,
                        child: Column(
                          children: [
                            TextFormField(
                              controller: state.nameController,
                              decoration: const InputDecoration(
                                labelText: 'Full Name',
                              ),
                              validator: context
                                  .read<AddDoctorDialogCubit>()
                                  .validateName,
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: state.usernameController,
                              decoration: const InputDecoration(
                                labelText: 'Username',
                              ),
                              validator: context
                                  .read<AddDoctorDialogCubit>()
                                  .validateUserName,
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: state.passwordController,
                              validator: context
                                  .read<AddDoctorDialogCubit>()
                                  .validatePassword,
                              decoration: InputDecoration(
                                labelText: Msg.password,
                                hintText: Msg.labelPassword,
                                prefixIcon:
                                    const Icon(Icons.lock_outline_rounded),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    state.isPasswordVisible
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    color: Colors.black,
                                  ),
                                  onPressed: context
                                      .read<AddDoctorDialogCubit>()
                                      .setPasswordVisibility,
                                ),
                              ),
                              obscureText: !state.isPasswordVisible,
                              style: TextStyle(overflow: TextOverflow.ellipsis),
                              scrollPhysics: BouncingScrollPhysics(),
                            ),
                            const SizedBox(height: 16),
                            TextFormField(
                              controller: state.confirmPasswordController,
                              decoration: InputDecoration(
                                labelText: 'Confirm Password',
                                hintText: 'Confirm Password',
                                prefixIcon:
                                    const Icon(Icons.lock_outline_rounded),
                                suffixIcon: IconButton(
                                  icon: Icon(
                                    state.isPasswordConfirmVisible
                                        ? Icons.visibility_off
                                        : Icons.visibility,
                                    color: Colors.black,
                                  ),
                                  onPressed: context
                                      .read<AddDoctorDialogCubit>()
                                      .setPasswordConfirmVisibility,
                                ),
                              ),
                              obscureText: !state.isPasswordConfirmVisible,
                              validator: context
                                  .read<AddDoctorDialogCubit>()
                                  .validatePasswordConfirm,
                              style: TextStyle(overflow: TextOverflow.ellipsis),
                              scrollPhysics: BouncingScrollPhysics(),
                            ),
                            const SizedBox(height: 16),
                            DropdownButtonFormField<String>(
                              value: state.selectedRole,
                              decoration: InputDecoration(
                                labelText: 'Select Role',
                              ),
                              items: AddDoctorDialogCubit.roleMap.entries
                                  .map((entry) {
                                return DropdownMenuItem<String>(
                                  value: entry.key,
                                  child: Text(
                                    entry.value,
                                    style: context.theme.textTheme.labelMedium,
                                  ),
                                );
                              }).toList(),
                              onChanged: isCurrentUser
                                  ? null
                                  : context
                                      .read<AddDoctorDialogCubit>()
                                      .onRoleChanged,
                              validator: (value) =>
                                  value == null ? 'Please select a role' : null,
                            ),
                            const SizedBox(height: 24),
                            if (state.isError)
                              Padding(
                                padding:
                                    const EdgeInsets.symmetric(horizontal: 8.0),
                                child: Text(
                                  Msg.serverError,
                                  style: context.theme.textTheme.bodyMedium
                                      ?.copyWith(
                                    color: Colors.redAccent,
                                  ),
                                  textAlign: TextAlign.center,
                                ),
                              ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  actions: [
                      ElevatedButton(
                        onPressed: context
                            .read<AddDoctorDialogCubit>()
                            .onAddUpdateDoctor,
                        child: Text(
                          isUpdate ? 'Modifier' : 'Ajouter',
                        ),
                      ),
                    ]);
        },
      ),
    );
  }
}
