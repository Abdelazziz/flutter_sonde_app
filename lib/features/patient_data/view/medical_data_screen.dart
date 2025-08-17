import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/app_navigator.dart';
import 'package:hospital_app/features/patient_data/controller/cubit/medical_data_cubit.dart';
import 'package:hospital_app/features/patient_data/model/medical_data_patient.dart';
import 'package:hospital_app/features/patient_data/repository/medical_data_list_repository.dart';
import 'package:hospital_app/utils/context_extention.dart';
import 'package:hospital_app/utils/msg.dart';

class MedicalDataScreen extends StatelessWidget {
  const MedicalDataScreen({
    super.key,
    this.isHistory = false,
  });

  final bool isHistory;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MedicalDataCubit(
        medicalDataListRepository: const MedicalDataListRepository(),
        appNavigator: AppNavigator(context),
        isHistory: isHistory,
      ),
      child: BlocBuilder<MedicalDataCubit, MedicalDataState>(
        builder: (context, state) {
          if (state.isError) {
            return Center(
              child: Text(
                Msg.serverError,
                textAlign: TextAlign.center,
                style: context.theme.textTheme.bodyMedium?.copyWith(
                  color: Colors.redAccent,
                ),
              ),
            );
          } else {
            return GestureDetector(
              onTap: () => FocusScope.of(context).unfocus(),
              child: Stack(
                children: [
                  Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(12.0),
                        child: TextFormField(
                          controller: state.searchController,
                          focusNode: state.searchFocusNode,
                          onChanged: context
                              .read<MedicalDataCubit>()
                              .onChangedSearchValue,
                          decoration: InputDecoration(
                            hintText: Msg.searchTexthint,
                            labelText: Msg.searchText,
                            prefixIcon: const Icon(Icons.search),
                            suffixIcon: Row(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                IconButton(
                                  icon: Icon(
                                    state.patientFilter.hasContent
                                        ? Icons.filter_list_off_outlined
                                        : Icons.filter_list_outlined,
                                    color: Colors.deepPurpleAccent,
                                  ),
                                  onPressed: context
                                      .read<MedicalDataCubit>()
                                      .showAndApplyFilterScreen,
                                ),
                                if (state.isClearSerachIconVisible)
                                  IconButton(
                                    icon: const Icon(Icons.clear,
                                        color: Colors.deepPurpleAccent),
                                    onPressed: context
                                        .read<MedicalDataCubit>()
                                        .onClearSerachText,
                                  ),
                              ],
                            ),
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                          ),
                        ),
                      ),

                      // 🧾 List of Patients
                      Expanded(
                        child: RefreshIndicator(
                          onRefresh: context.read<MedicalDataCubit>().onRefresh,
                          child: ListView.builder(
                            controller: state.scrollController,
                            itemCount: state.medicalDataPatients.length +
                                (state.isLoading ? 1 : 0),
                            itemBuilder: (context, index) {
                              if (index == state.medicalDataPatients.length) {
                                return Center(
                                  child: Padding(
                                    padding: const EdgeInsets.all(16.0),
                                    child: CircularProgressIndicator(),
                                  ),
                                );
                              }

                              final data = state.medicalDataPatients[index];
                              final isFemale = data.sex == 'F';
                              final daysLeft = context
                                  .read<MedicalDataCubit>()
                                  .daysLeft(data);

                              return Card(
                                margin: const EdgeInsets.symmetric(
                                  horizontal: 12,
                                  vertical: 6,
                                ),
                                elevation: 2,
                                child: ListTile(
                                  contentPadding: const EdgeInsets.only(
                                    left: 4,
                                    top: 4,
                                    right: 0,
                                    bottom: 4,
                                  ),
                                  leading: CircleAvatar(
                                    backgroundColor: Colors.deepPurpleAccent
                                        .withAlpha((0.1 * 255).toInt()),
                                    child: Icon(
                                      isFemale ? Icons.female : Icons.male,
                                      color: Colors.deepPurple,
                                    ),
                                  ),
                                  title: Text(
                                    data.name,
                                    style: context.theme.textTheme.titleMedium
                                        ?.copyWith(
                                      color: Colors.deepPurpleAccent,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  subtitle: Text(
                                    "Sexe: ${data.gender} • Tel: ${data.phone}",
                                    style: context.theme.textTheme.bodySmall,
                                  ),
                                  trailing: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      SizedBox(
                                        height:
                                            64, // Safe height for a compact column
                                        child: Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          mainAxisSize: MainAxisSize.min,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.end,
                                          children: [
                                            Text(
                                              Msg.daysRemainingCut,
                                              style: context
                                                  .theme.textTheme.labelSmall,
                                            ),
                                            Text(
                                              '$daysLeft ${Msg.days}',
                                              style: context
                                                  .theme.textTheme.labelSmall
                                                  ?.copyWith(
                                                fontWeight: FontWeight.bold,
                                                fontSize: 10,
                                                color: daysLeft <=
                                                        MedicalDataPatient
                                                            .limitDays
                                                    ? Colors.red
                                                    : Colors.black,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      PopupMenuButton<PatientMenuAction>(
                                        padding: EdgeInsets.zero,
                                        iconSize: 20,
                                        icon: const Icon(
                                          Icons.more_vert,
                                          size: 20,
                                        ),
                                        shape: RoundedRectangleBorder(
                                          side: BorderSide(
                                            color: Colors.grey,
                                            width: 0.5,
                                          ),
                                          borderRadius:
                                              BorderRadius.circular(10),
                                        ),
                                        color: Colors.white,
                                        onSelected: (value) => context
                                            .read<MedicalDataCubit>()
                                            .onSelectedPatientDataAction(
                                              patientMenuAction: value,
                                              medicalDataPatient: data,
                                            ),
                                        itemBuilder: (BuildContext context) => [
                                          if (!isHistory)
                                            PopupMenuItem(
                                              value: PatientMenuAction.edit,
                                              child: Row(
                                                children: const [
                                                  Icon(Icons.edit, size: 18),
                                                  SizedBox(width: 4),
                                                  Text('Edit'),
                                                ],
                                              ),
                                            ),
                                          PopupMenuItem(
                                            value: PatientMenuAction.details,
                                            child: Row(
                                              children: const [
                                                Icon(Icons.description_outlined,
                                                    size: 18),
                                                SizedBox(width: 4),
                                                Text('Détails...'),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  if (!isHistory)
                    Align(
                      alignment: Alignment.bottomRight,
                      child: Padding(
                        padding: const EdgeInsets.only(bottom: 16, right: 12),
                        child: FloatingActionButton(
                          onPressed: context
                              .read<MedicalDataCubit>()
                              .showAddUpdateDataPatientScreen,
                          tooltip: Msg.patientDataTitle,
                          backgroundColor: Colors.deepPurpleAccent,
                          child: const Icon(Icons.add_outlined),
                        ),
                      ),
                    ),
                ],
              ),
            );
          }
        },
      ),
    );
  }
}
