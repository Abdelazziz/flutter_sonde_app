import 'package:flutter/material.dart';
import 'package:hospital_app/features/patient_data/model/medical_data_patient.dart';
import 'package:hospital_app/utils/context_extention.dart';
import 'package:hospital_app/utils/msg.dart';

class PatientInfoDetailsBottomSheet extends StatelessWidget {
  const PatientInfoDetailsBottomSheet({
    super.key,
    required this.medicalDataPatient,
    required this.daysLeft,
  });

  final MedicalDataPatient medicalDataPatient;
  final int daysLeft;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _infoRow(context, 'Sexe', medicalDataPatient.gender),
          _infoRow(context, 'Date de naissance',
              medicalDataPatient.formattedBirthdate),
          _infoRow(context, 'Téléphone', medicalDataPatient.phone),
          _infoRow(context, 'Adresse', medicalDataPatient.address),
          _infoRow(context, 'Description', medicalDataPatient.description),
          const Divider(),
          _infoRow(context, 'Médecin', medicalDataPatient.doctorName),
          _infoRow(context, 'Hôpital', medicalDataPatient.hospitalName),
          _infoRow(context, 'Sonde utilisée', medicalDataPatient.probeName),
          const Divider(),
          _infoRow(
              context, 'Date début', medicalDataPatient.formattedStartdate),
          _infoRow(context, 'Date fin', medicalDataPatient.formattedEnddate),
          _infoRow(context, Msg.daysRemaining, daysLeft.toString(),
              customStyle: daysLeft <= MedicalDataPatient.limitDays
                  ? context.theme.textTheme.bodySmall?.copyWith(
                      color: Colors.red,
                      fontWeight: FontWeight.bold,
                    )
                  : null),
        ],
      ),
    );
  }

  Widget _infoRow(
    BuildContext context,
    String label,
    String value, {
    TextStyle? customStyle,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        children: [
          Text(
            '$label : ',
            style: context.theme.textTheme.titleSmall,
          ),
          Expanded(
            child: Text(
              value,
              style: customStyle ?? context.theme.textTheme.bodySmall,
              overflow: TextOverflow.visible,
            ),
          ),
        ],
      ),
    );
  }
}
