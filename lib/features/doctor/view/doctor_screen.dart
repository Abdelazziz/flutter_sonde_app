import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/app_navigator.dart';
import 'package:hospital_app/features/auth/provider/user_store.dart';
import 'package:hospital_app/features/doctor/controller/cubit/doctor_screen_cubit.dart';
import 'package:hospital_app/features/doctor/repository/doctor_repository.dart';
import 'package:hospital_app/utils/context_extention.dart';
import 'package:hospital_app/utils/msg.dart';

class DoctorScreen extends StatelessWidget {
  const DoctorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DoctorScreenCubit(
        DoctorRepository(),
        AppNavigator(context),
        context.read<UserStore>(),
      ),
      child: BlocBuilder<DoctorScreenCubit, DoctorScreenState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: const Text(Msg.doctorText),
            ),
            body: state.isError
                ? Center(
                    child: Text(
                      Msg.serverError,
                      textAlign: TextAlign.center,
                      style: context.theme.textTheme.bodyMedium?.copyWith(
                        color: Colors.redAccent,
                      ),
                    ),
                  )
                : state.isLoading
                    ? const Center(
                        child: CircularProgressIndicator(),
                      )
                    : ListView.builder(
                        itemCount: state.doctors.length,
                        itemBuilder: (context, index) {
                          final doctor = state.doctors[index];
                          return ListTile(
                            leading: const CircleAvatar(
                              child: Icon(Icons.person),
                            ),
                            title: Text(
                              doctor.name,
                              style:
                                  context.theme.textTheme.titleMedium?.copyWith(
                                color: Colors.deepPurpleAccent,
                              ),
                            ),
                            subtitle: Text(
                              'Role:\n${doctor.role.replaceAll('ROLE_', '')}',
                              style: context.theme.textTheme.bodySmall,
                            ),
                            trailing: IconButton(
                              onPressed: () => context
                                  .read<DoctorScreenCubit>()
                                  .showUpdateDoctorDialog(doctor),
                              icon: Icon(
                                Icons.edit_outlined,
                                color: Colors.deepPurpleAccent,
                              ),
                            ),
                          );
                        },
                      ),
            floatingActionButton: state.isError
                ? null
                : FloatingActionButton(
                    onPressed:
                        context.read<DoctorScreenCubit>().showAddDoctorDialog,
                    tooltip: 'Ajouter un médecin',
                    backgroundColor: Colors.deepPurpleAccent,
                    child: const Icon(Icons.add_outlined),
                  ),
          );
        },
      ),
    );
  }
}
