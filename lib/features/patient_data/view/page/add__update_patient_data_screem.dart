import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/app_navigator.dart';
import 'package:hospital_app/features/doctor/repository/doctor_repository.dart';
import 'package:hospital_app/features/patient_data/controller/cubit/add_screem/add_patient_data_screem_cubit.dart';
import 'package:hospital_app/features/patient_data/model/medical_data_patient.dart';
import 'package:hospital_app/features/patient_data/repository/medical_data_list_repository.dart';
import 'package:hospital_app/features/probe/repository/probe_repository.dart';
import 'package:hospital_app/utils/context_extention.dart';
import 'package:hospital_app/utils/msg.dart';

class AddUpdatePatientDataScreem extends StatelessWidget {
  const AddUpdatePatientDataScreem({
    super.key,
    this.medicalDataPatient,
    required this.title,
  });

  final MedicalDataPatient? medicalDataPatient;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: BlocProvider(
        create: (context) => AddPatientDataScreemCubit(
          MedicalDataListRepository(),
          AppNavigator(context),
          DoctorRepository(),
          ProbeRepository(),
          medicalDataPatient,
        ),
        child:
            BlocBuilder<AddPatientDataScreemCubit, AddPatientDataScreemState>(
          builder: (context, state) {
            return Padding(
              padding: const EdgeInsets.all(16),
              child: state.isLoading
                  ? Center(
                      child: CircularProgressIndicator(),
                    )
                  : Form(
                      key: state.formKey,
                      autovalidateMode: AutovalidateMode.onUserInteraction,
                      child: SingleChildScrollView(
                        child: Column(
                          children: <Widget>[
                            const SizedBox(height: 4),
                            TextFormField(
                              controller: state.nameController,
                              decoration: const InputDecoration(
                                labelText: 'Nom Complet',
                                hintText: 'Nom Complet',
                                prefixIcon: Icon(Icons.person_outline_rounded),
                              ),
                              validator: (value) => context
                                  .read<AddPatientDataScreemCubit>()
                                  .validateName(value),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: state.birthDateController,
                              decoration: InputDecoration(
                                labelText: 'Date Naissance',
                                hintText: 'Date Naissance',
                                suffixIcon: IconButton(
                                  icon: Icon(Icons.calendar_today),
                                  onPressed: () => context
                                      .read<AddPatientDataScreemCubit>()
                                      .selectBirthDate(context),
                                ),
                              ),
                              keyboardType: TextInputType.datetime,
                              validator: (value) => context
                                  .read<AddPatientDataScreemCubit>()
                                  .validateDate(value),
                            ),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<String>(
                              value: state.selectedSex,
                              decoration: const InputDecoration(
                                labelText: 'Sex',
                              ),
                              items: AddPatientDataScreemCubit.sexMap.entries
                                  .map(
                                    (e) => DropdownMenuItem<String>(
                                      value: e.key,
                                      child: Text(e.value),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) => context
                                  .read<AddPatientDataScreemCubit>()
                                  .onSexChanged(value),
                              validator: (value) => context
                                  .read<AddPatientDataScreemCubit>()
                                  .validateSex(value),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: state.numberController,
                              decoration: const InputDecoration(
                                labelText: 'N Tel',
                                hintText: 'N Tel',
                              ),
                              keyboardType: TextInputType.number,
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: state.adressController,
                              decoration: const InputDecoration(
                                labelText: 'Adresse',
                                hintText: 'Adresse',
                              ),
                              keyboardType: TextInputType.multiline,
                              maxLines: 2,
                            ),
                            const SizedBox(height: 8),
                            const Divider(),
                            const SizedBox(height: 8),
                            Row(
                              children: <Widget>[
                                Flexible(
                                  child: TextFormField(
                                    controller: state.startDateController,
                                    decoration: InputDecoration(
                                      labelText: 'Debut',
                                      hintText: 'Debut',
                                      suffixIcon: IconButton(
                                        icon: Icon(Icons.calendar_today),
                                        onPressed: medicalDataPatient != null
                                            ? null
                                            : () => context
                                                .read<
                                                    AddPatientDataScreemCubit>()
                                                .selectStartDate(context),
                                      ),
                                      helperText: ' ',
                                    ),
                                    keyboardType: TextInputType.datetime,
                                    validator: (value) => context
                                        .read<AddPatientDataScreemCubit>()
                                        .validateDate(value, rangeDate: 1),
                                    onChanged: context
                                        .read<AddPatientDataScreemCubit>()
                                        .onDateStartChanged,
                                    readOnly: medicalDataPatient != null,
                                  ),
                                ),
                                const SizedBox(
                                  width: 8,
                                ),
                                Flexible(
                                  child: TextFormField(
                                    controller: state.endDateController,
                                    decoration: InputDecoration(
                                      labelText: 'Fin',
                                      hintText: 'Fin',
                                      suffixIcon: IconButton(
                                        icon: const Icon(Icons.calendar_today),
                                        onPressed: () => context
                                            .read<AddPatientDataScreemCubit>()
                                            .selectEndDate(context),
                                      ),
                                      helperText: ' ',
                                    ),
                                    keyboardType: TextInputType.datetime,
                                    validator: (value) => context
                                        .read<AddPatientDataScreemCubit>()
                                        .validateDate(value, rangeDate: 2),
                                    readOnly: state.isReadOnly,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<int>(
                              value: state.selectedDoctor,
                              decoration: const InputDecoration(
                                labelText: 'Medecin',
                                counterText: "",
                              ),
                              items: state.doctors
                                  .map(
                                    (e) => DropdownMenuItem<int>(
                                      value: e.id,
                                      child: Text(e.name),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) => context
                                  .read<AddPatientDataScreemCubit>()
                                  .onDoctorChanged(value),
                              validator: (value) => context
                                  .read<AddPatientDataScreemCubit>()
                                  .validateDoctor(value),
                            ),
                            const SizedBox(height: 8),
                            DropdownButtonFormField<int>(
                              value: state.selectedProbe,
                              decoration: const InputDecoration(
                                labelText: 'Sonde',
                                counterText: "",
                              ),
                              items: state.probes
                                  .map(
                                    (e) => DropdownMenuItem<int>(
                                      value: e.id,
                                      child: Text(e.name),
                                    ),
                                  )
                                  .toList(),
                              onChanged: (value) => context
                                  .read<AddPatientDataScreemCubit>()
                                  .onProbeChanged(value),
                              validator: (value) => context
                                  .read<AddPatientDataScreemCubit>()
                                  .validateProbe(value),
                            ),
                            const SizedBox(height: 8),
                            TextFormField(
                              controller: state.descController,
                              decoration: const InputDecoration(
                                labelText: 'Description',
                                hintText: 'Description',
                              ),
                              keyboardType: TextInputType.multiline,
                              maxLines: 4,
                            ),
                            const SizedBox(
                              height: 8,
                            ),
                            Align(
                              alignment: Alignment.bottomRight,
                              child: ElevatedButton(
                                onPressed: context
                                    .read<AddPatientDataScreemCubit>()
                                    .onSubmitData,
                                child: Text(
                                  medicalDataPatient != null
                                      ? 'Modifier'
                                      : 'Ajouter',
                                ),
                              ),
                            ),
                            if (state.isError)
                              const SizedBox(
                                height: 8,
                              ),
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
            );
          },
        ),
      ),
    );
  }
}
