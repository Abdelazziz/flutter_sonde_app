import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/app_navigator.dart';
import 'package:hospital_app/features/doctor/repository/doctor_repository.dart';
import 'package:hospital_app/features/patient_data/controller/cubit/filter_screen/filter_patient_data_cubit.dart';
import 'package:hospital_app/features/patient_data/model/patient_filter.dart';
import 'package:hospital_app/utils/context_extention.dart';
import 'package:hospital_app/utils/msg.dart';

class FilterPatientData extends StatelessWidget {
  const FilterPatientData({
    super.key,
    required this.patientFilter,
  });

  final PatientFilter? patientFilter;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => FilterPatientDataCubit(
        DoctorRepository(),
        AppNavigator(context),
        patientFilter,
      ),
      child: BlocBuilder<FilterPatientDataCubit, FilterPatientDataState>(
        builder: (context, state) {
          return PopScope(
            canPop: false,
            child: Scaffold(
              appBar: AppBar(
                title: const Text('Ajouter Filtres'),
                leading: IconButton(
                  icon: const Icon(Icons.arrow_back_outlined),
                  onPressed: context.read<FilterPatientDataCubit>().popBackVal,
                ),
              ),
              body: state.isLoading
                  ? const Center(
                      child: CircularProgressIndicator(),
                    )
                  : Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Choisir le Sexe :',
                            style: context.theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 24),
                          Wrap(
                            spacing: 10,
                            children: FilterPatientDataCubit.sexMap.entries.map(
                              (e) {
                                final label = e.value;
                                final code = e.key;
                                return ChoiceChip(
                                  label: Text(
                                    label,
                                    style: context.theme.textTheme.labelMedium,
                                  ),
                                  selected: state.sex == code,
                                  selectedColor: Colors.deepPurpleAccent,
                                  onSelected: (_) => context
                                      .read<FilterPatientDataCubit>()
                                      .onSexSelected(code),
                                );
                              },
                            ).toList(),
                          ),
                          const SizedBox(height: 20),
                          Text(
                            'Choisir le Médecin :',
                            style: context.theme.textTheme.titleMedium,
                          ),
                          const SizedBox(height: 16),
                          DropdownButtonFormField<String>(
                            value: state.selectedDoctor,
                            hint: Text(
                              'Choisir un médecin',
                              style: context.theme.textTheme.labelMedium,
                            ),
                            isExpanded: true,
                            items: state.doctors.map((doctor) {
                              return DropdownMenuItem(
                                value: doctor.userName,
                                child: Text(
                                  doctor.name,
                                  style: context.theme.textTheme.labelMedium,
                                ),
                              );
                            }).toList(),
                            onChanged: context
                                .read<FilterPatientDataCubit>()
                                .onChangedDoctor,
                          ),
                          const SizedBox(
                            height: 24,
                          ),
                          Text(
                            'Choisir Interval date fin :',
                            style: context.theme.textTheme.titleMedium,
                          ),
                          const SizedBox(
                            height: 8,
                          ),
                          Chip(
                            label: Text(
                              'Vous pouver filter par: >=, <= ou les deux',
                              style: context.theme.textTheme.labelMedium,
                            ),
                          ),
                          SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                IconButton(
                                  onPressed: context
                                      .read<FilterPatientDataCubit>()
                                      .pickStartDate,
                                  icon: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'Du >=',
                                        style:
                                            context.theme.textTheme.labelMedium,
                                      ),
                                      const SizedBox(width: 4),
                                      const Icon(
                                        Icons.calendar_today,
                                        color: Colors.deepPurpleAccent,
                                        size: 21,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        state.selectedStarDateFormat ?? '-',
                                        style:
                                            context.theme.textTheme.labelMedium,
                                      ),
                                    ],
                                  ),
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                IconButton(
                                  onPressed: context
                                      .read<FilterPatientDataCubit>()
                                      .pickEndDate,
                                  icon: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        'Au <=',
                                        style:
                                            context.theme.textTheme.labelMedium,
                                      ),
                                      const SizedBox(width: 4),
                                      const Icon(
                                        Icons.calendar_today,
                                        color: Colors.deepPurpleAccent,
                                        size: 21,
                                      ),
                                      const SizedBox(width: 4),
                                      Text(
                                        state.selectedEndDateFormat ?? '-',
                                        style:
                                            context.theme.textTheme.labelMedium,
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          const SizedBox(
                            height: 24,
                          ),
                          if (state.isError)
                            Center(
                              child: Text(
                                Msg.dateIntervalError,
                                style: context.theme.textTheme.bodyMedium
                                    ?.copyWith(
                                  color: Colors.redAccent,
                                ),
                              ),
                            ),
                          Expanded(
                            child: Align(
                              alignment: Alignment.bottomCenter,
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceBetween,
                                children: [
                                  OutlinedButton.icon(
                                    icon: const Icon(
                                      Icons.restart_alt,
                                    ),
                                    onPressed: context
                                        .read<FilterPatientDataCubit>()
                                        .onResetFilters,
                                    label: const Text(
                                      'Réinitialiser',
                                    ),
                                  ),
                                  ElevatedButton.icon(
                                    icon: const Icon(
                                      Icons.check,
                                    ),
                                    onPressed: context
                                        .read<FilterPatientDataCubit>()
                                        .onApplyFliter,
                                    label: const Text(
                                      'Appliquer',
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          const SizedBox(
                            height: 32,
                          ),
                        ],
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }

  // @override
  // Widget build(BuildContext context) {
  //   return BlocProvider(
  //     create: (_) => FilterPatientDataCubit(),
  //     child: Builder(builder: (context) {
  //       return Scaffold(
  //         appBar: AppBar(
  //           title: const Text('Filtres'),
  //           actions: [
  //             IconButton(
  //               icon: const Icon(Icons.close),
  //               onPressed: () => Navigator.pop(context),
  //             ),
  //           ],
  //         ),
  //         body: Padding(
  //           padding: const EdgeInsets.all(16),
  //           child: BlocBuilder<FilterPatientDataCubit, FilterPatientDataState>(
  //             builder: (context, state) {
  //               final cubit = context.read<FilterPatientDataCubit>();
  //               String periodText;
  //               if (state.dateFrom == null && state.dateTo == null) {
  //                 periodText = 'Sélectionner une période';
  //               } else if (state.dateFrom != null && state.dateTo != null) {
  //                 periodText =
  //                     'du ${_formatDate(state.dateFrom!)} au ${_formatDate(state.dateTo!)}';
  //               } else if (state.dateFrom != null) {
  //                 periodText = 'à partir du ${_formatDate(state.dateFrom!)}';
  //               } else {
  //                 periodText = 'jusqu’au ${_formatDate(state.dateTo!)}';
  //               }

  //               return ListView(
  //                 children: [
  //                   const Text('Sexe',
  //                       style: TextStyle(fontWeight: FontWeight.w600)),
  //                   const SizedBox(height: 8),
  //                   Wrap(
  //                     spacing: 10,
  //                     children:
  //                         FilterPatientDataCubit.sexMap.entries.map((entry) {
  //                       final label = entry.key;
  //                       final code = entry.value;
  //                       return ChoiceChip(
  //                         label: Text(label),
  //                         selected: state.sex == code,
  //                         onSelected: (_) => cubit.setSex(code),
  //                       );
  //                     }).toList(),
  //                   ),
  //                   const SizedBox(height: 24),
  //                   const Text('Médecin',
  //                       style: TextStyle(fontWeight: FontWeight.w600)),
  //                   const SizedBox(height: 8),
  //                   DropdownButton<String>(
  //                     value: state.doctor,
  //                     hint: const Text('Choisir un médecin'),
  //                     isExpanded: true,
  //                     items: FilterPatientDataCubit.doctors.map((name) {
  //                       return DropdownMenuItem(value: name, child: Text(name));
  //                     }).toList(),
  //                     onChanged: (value) => cubit.setDoctor(value!),
  //                   ),
  //                   const SizedBox(height: 24),
  //                   const Text('Période',
  //                       style: TextStyle(fontWeight: FontWeight.w600)),
  //                   const SizedBox(height: 8),
  //                   Row(
  //                     children: [
  //                       Expanded(
  //                         child: InkWell(
  //                           onTap: () => _pickDate(context, true),
  //                           child: Container(
  //                             padding: const EdgeInsets.symmetric(vertical: 12),
  //                             decoration: BoxDecoration(
  //                               border: Border(
  //                                   bottom: BorderSide(
  //                                       color: Colors.grey.shade300)),
  //                             ),
  //                             child: Text(
  //                               periodText,
  //                               style: const TextStyle(fontSize: 16),
  //                             ),
  //                           ),
  //                         ),
  //                       ),
  //                       IconButton(
  //                         icon: const Icon(Icons.edit_calendar),
  //                         onPressed: () => _pickDate(context, false),
  //                       ),
  //                     ],
  //                   ),
  //                   const SizedBox(height: 32),
  //                   Row(
  //                     mainAxisAlignment: MainAxisAlignment.spaceBetween,
  //                     children: [
  //                       OutlinedButton.icon(
  //                         icon: const Icon(Icons.restart_alt),
  //                         onPressed: () => cubit.reset(),
  //                         label: const Text('Réinitialiser'),
  //                       ),
  //                       ElevatedButton.icon(
  //                         icon: const Icon(Icons.check),
  //                         onPressed: () {
  //                           Navigator.pop(context, {
  //                             'sex': state.sex,
  //                             'doctor': state.doctor,
  //                             'dateFrom': state.dateFrom,
  //                             'dateTo': state.dateTo,
  //                           });
  //                         },
  //                         label: const Text('Appliquer'),
  //                       ),
  //                     ],
  //                   ),
  //                 ],
  //               );
  //             },
  //           ),
  //         ),
  //       );
  //     }),
  //   );
  // }
}
