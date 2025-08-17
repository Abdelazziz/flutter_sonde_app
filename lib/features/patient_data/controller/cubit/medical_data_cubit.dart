import 'dart:async';

import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/app_navigator.dart';
import 'package:hospital_app/features/patient_data/model/medical_data_patient.dart';
import 'package:hospital_app/features/patient_data/model/patient_filter.dart';
import 'package:hospital_app/features/patient_data/repository/medical_data_list_repository.dart';
import 'package:hospital_app/features/patient_data/view/page/add__update_patient_data_screem.dart';
import 'package:hospital_app/features/patient_data/view/filter_screen/filter_patient_data.dart';
import 'package:hospital_app/features/patient_data/view/dialog/patient_info_details_bottom_sheet.dart';
import 'package:hospital_app/utils/app_date_util.dart';
import 'package:hospital_app/utils/msg.dart';
import 'package:hospital_app/utils/string_extention.dart';

part 'medical_data_state.dart';

enum PatientMenuAction {
  details,
  edit,
}

class MedicalDataCubit extends Cubit<MedicalDataState> {
  MedicalDataCubit({
    required this.medicalDataListRepository,
    required this.appNavigator,
    this.isHistory = false,
  }) : super(MedicalDataState(
          searchController: TextEditingController(),
          scrollController: ScrollController(),
          searchFocusNode: FocusNode(),
          patientFilter: PatientFilter.init(),
        )) {
    _fetchMedicalData();
    _onScrollData();
  }

  final MedicalDataListRepository medicalDataListRepository;
  final AppNavigator appNavigator;
  final bool isHistory;

  final List<MedicalDataPatient> _searchDataPatientList = [];
  final int _pageSize = 25;

  Timer? _debounce;

  Future<void> _fetchMedicalData() async {
    try {
      emit(state.copyWith(
        isLoading: true,
      ));
      final medicalDataPatients = isHistory
          ? await medicalDataListRepository.getMedicalDataPatientsHistoryFilter(
              state.currentPage,
              _pageSize,
              state.patientFilter,
            )
          : await medicalDataListRepository.getMedicalDataPatientsActiveFilter(
              state.currentPage,
              _pageSize,
              state.patientFilter,
            );

      _searchDataPatientList.addAll(medicalDataPatients);

      emit(state.copyWith(
        currentPage: state.currentPage + 1,
        isLoading: false,
        hasMore: medicalDataPatients.length == _pageSize,
        medicalDataPatients: _searchDataPatientList,
      ));
    } catch (e) {
      emit(state.copyWith(
        isError: true,
        isLoading: false,
      ));
      throw Exception('${Msg.notFoundData}: $e');
    }
  }

  void _onScrollData() {
    state.scrollController.addListener(() {
      if (state.scrollController.position.pixels >=
              state.scrollController.position.maxScrollExtent - 100 &&
          !state.isLoading &&
          state.hasMore) {
        _fetchMedicalData();
      }
    });
  }

  void onSelectedPatientDataAction(
      {required PatientMenuAction patientMenuAction,
      required MedicalDataPatient medicalDataPatient}) {
    if (patientMenuAction == PatientMenuAction.details) {
      _showPatientDetailsInfos(medicalDataPatient);
    }

    if (patientMenuAction == PatientMenuAction.edit) {
      showAddUpdateDataPatientScreen(data: medicalDataPatient, isUpdate: true);
    }
  }

  void _showPatientDetailsInfos(MedicalDataPatient medicalDataPatient) {
    state.searchFocusNode.unfocus();

    appNavigator.showFullScreenBottomSheet(
      title: medicalDataPatient.name,
      child: PatientInfoDetailsBottomSheet(
        medicalDataPatient: medicalDataPatient,
        daysLeft: daysLeft(medicalDataPatient),
      ),
    );
  }

  void onChangedSearchValue(String? value) {
    emit(state.copyWith(isClearSerachIconVisible: !value.isNullOrEmpty));
    _searchData();
  }

  void _searchData() {
    final value = state.searchController.text.toUpperCase().trim();
    final filter = state.patientFilter.copyWith(name: value);

    _searchDataPatientList.clear();

    if (_debounce?.isActive ?? false) _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 500), () {
      emit(state.copyWith(
        currentPage: 0,
        patientFilter: filter,
      ));
      _fetchMedicalData();
    });
  }

  void onClearSerachText() {
    state.searchController.clear();
    _searchDataPatientList.clear();
    emit(state.copyWith(
      isClearSerachIconVisible: false,
      currentPage: 0,
      patientFilter: state.patientFilter.copyWith(name: ''),
    ));
    _fetchMedicalData();
  }

  Future<void> showAndApplyFilterScreen() async {
    PatientFilter? patientFilter =
        await appNavigator.navigateToScreen<PatientFilter>(
      screen: FilterPatientData(
        patientFilter: state.patientFilter,
      ),
    );

    state.searchFocusNode.unfocus();

    if (patientFilter == null) {
      return;
    }

    patientFilter = patientFilter.copyWith(name: state.searchController.text);

    emit(state.copyWith(
      patientFilter: patientFilter,
    ));

    _searchData();
  }

  int daysLeft(MedicalDataPatient medicalDataPatient) =>
      AppDateUtils.daysBetween(
        DateTime.now(),
        medicalDataPatient.enddate,
      );

  Future<void> showAddUpdateDataPatientScreen({
    MedicalDataPatient? data,
    bool isUpdate = false,
  }) async {
    final medicalDataPatient =
        await appNavigator.navigateToScreen<MedicalDataPatient>(
      screen: AddUpdatePatientDataScreem(
        title: isUpdate ? Msg.patientDataUpdateTitle : Msg.patientDataTitle,
        medicalDataPatient: isUpdate ? data : null,
      ),
    );

    state.searchFocusNode.unfocus();

    if (medicalDataPatient != null) {
      if (appNavigator.context.mounted) {
        ScaffoldMessenger.of(appNavigator.context).showSnackBar(
          const SnackBar(
            content: Text(Msg.successOperation),
          ),
        );
      }

      onRefresh();
    }
  }

  Future<void> onRefresh() async {
    emit(state.copyWith(
      medicalDataPatients: [],
      currentPage: 0,
      hasMore: true,
    ));
    _searchDataPatientList.clear();

    return _fetchMedicalData();
  }

  @override
  Future<void> close() {
    state.searchController.dispose();
    state.scrollController.dispose();

    return super.close();
  }
}
