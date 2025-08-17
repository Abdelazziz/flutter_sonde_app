import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/app_navigator.dart';
import 'package:hospital_app/features/auth/provider/user_store.dart';
import 'package:hospital_app/features/doctor/model/doctor_response.dart';
import 'package:hospital_app/features/doctor/repository/doctor_repository.dart';
import 'package:hospital_app/features/doctor/view/dialog/add__update_doctor_dialog.dart';
import 'package:hospital_app/features/doctor/view/doctor_screen.dart';
import 'package:hospital_app/features/patient_data/view/medical_data_screen.dart';
import 'package:hospital_app/features/probe/view/probe_screen.dart';
import 'package:hospital_app/utils/msg.dart';
import 'package:hospital_app/widgets/about_page_info.dart';

enum LogoutValue { logut }

class HomeCubit extends Cubit<String> {
  HomeCubit(
    this.userStore,
    this.appNavigator,
    this.doctorRepository,
  ) : super('');

  final UserStore userStore;
  final AppNavigator appNavigator;
  final DoctorRepository doctorRepository;

  void logout() => userStore.logout();

  void showAboutPage() => appNavigator.showFullScreenBottomSheet(
        title: Msg.about,
        child: const AboutPageInfo(),
      );

  void showDoctorScreen() =>
      appNavigator.navigateToScreen(screen: const DoctorScreen());

  void showPatientDataHistory() => appNavigator.navigateToScreen(
        screen: Scaffold(
          appBar: AppBar(
            title: Text(Msg.history),
          ),
          body: MedicalDataScreen(
            isHistory: true,
          ),
        ),
      );

  void showUpdateMyProfileDialog() async {
    try {
      appNavigator.popBack();
      appNavigator.showAppLoading();

      final doctor =
          await doctorRepository.getDoctorByUserName(userStore.user!.userName);
      final result = await appNavigator.showNativeDialog<DoctorResponse>(
        dialogWidget: AddUpdateDoctorDialog(
          title: Msg.myProfileTitleText,
          isUpdate: true,
          doctoData: doctor,
          isCurrentUser: true,
        ),
      );

      appNavigator.popBack();

      if (result != null) {
        if (appNavigator.context.mounted) {
          ScaffoldMessenger.of(appNavigator.context).showSnackBar(
            const SnackBar(
              content: Text(Msg.successOperation),
            ),
          );

          userStore.logout();
        }
      }
    } catch (e) {
      appNavigator.popBack();

      throw Exception(e);
    }
  }

  void showProbeScreen() =>
      appNavigator.navigateToScreen(screen: const ProbeScreen());
}
