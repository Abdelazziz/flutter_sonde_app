import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/app_navigator.dart';
import 'package:hospital_app/features/auth/provider/user_store.dart';
import 'package:hospital_app/features/doctor/repository/doctor_repository.dart';
import 'package:hospital_app/features/home/controller/cubit/home_cubit.dart';
import 'package:hospital_app/features/patient_data/view/medical_data_screen.dart';
import 'package:hospital_app/utils/context_extention.dart';
import 'package:hospital_app/utils/msg.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.userStore,
  });

  final UserStore userStore;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => HomeCubit(
        userStore,
        AppNavigator(context),
        DoctorRepository(),
      ),
      child: Builder(
        builder: (context) {
          return Scaffold(
            drawer: Drawer(
              backgroundColor: Colors.white,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  DrawerHeader(
                    margin: EdgeInsets.zero,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 16,
                      vertical: 24,
                    ),
                    decoration: const BoxDecoration(
                      color: Colors.deepPurpleAccent,
                    ),
                    child: Row(
                      children: [
                        InkWell(
                          onTap: context
                              .read<HomeCubit>()
                              .showUpdateMyProfileDialog,
                          child: const CircleAvatar(
                            backgroundColor: Colors.white,
                            child: Icon(
                              Icons.person,
                              color: Colors.deepPurpleAccent,
                            ),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Text(
                            userStore.user?.userName ?? 'Guest',
                            style: context.theme.textTheme.titleLarge?.copyWith(
                              color: Colors.white,
                            ),
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                  ListTile(
                    leading:
                        const Icon(Icons.person_outline, color: Colors.black87),
                    title: Text(
                      Msg.doctorText,
                      style: context.theme.textTheme.titleMedium,
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      context.read<HomeCubit>().showDoctorScreen();
                    },
                  ),
                  ListTile(
                    leading: const Icon(
                      Icons.medical_information_outlined,
                      color: Colors.black87,
                    ),
                    title: Text(
                      'Sonde JJ',
                      style: context.theme.textTheme.titleMedium,
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      context.read<HomeCubit>().showProbeScreen();
                    },
                  ),
                  ListTile(
                    leading: const Icon(Icons.history_outlined,
                        color: Colors.black87),
                    title: Text(
                      Msg.history,
                      style: context.theme.textTheme.titleMedium,
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      context.read<HomeCubit>().showPatientDataHistory();
                    },
                  ),
                  ListTile(
                    leading:
                        const Icon(Icons.info_outline, color: Colors.black87),
                    title: Text(
                      Msg.about,
                      style: context.theme.textTheme.titleMedium,
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      context.read<HomeCubit>().showAboutPage();
                    },
                  ),
                  ListTile(
                    leading:
                        const Icon(Icons.close_outlined, color: Colors.black87),
                    title: Text(
                      Msg.closeText,
                      style: context.theme.textTheme.titleMedium,
                    ),
                    onTap: () {
                      Navigator.pop(context);
                    },
                  ),
                  const Spacer(),
                  const Divider(height: 1),
                  ListTile(
                    leading: const Icon(
                      Icons.logout,
                      color: Colors.deepPurpleAccent,
                    ),
                    title: Text(
                      Msg.logOut,
                      style: context.theme.textTheme.titleMedium,
                    ),
                    onTap: () {
                      Navigator.pop(context);
                      context.read<HomeCubit>().logout();
                    },
                  ),
                  const SizedBox(height: 8),
                ],
              ),
            ),
            appBar: AppBar(
              title: const Text('Hospital app'),
            ),
            body: const MedicalDataScreen(),
          );
        },
      ),
    );
  }
}
