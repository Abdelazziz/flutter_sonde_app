import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/core/app_navigator.dart';
import 'package:hospital_app/features/probe/controller/cubit/probe_cubit.dart';
import 'package:hospital_app/features/probe/repository/probe_repository.dart';
import 'package:hospital_app/utils/context_extention.dart';
import 'package:hospital_app/utils/msg.dart';
import 'package:hospital_app/utils/string_extention.dart';

class ProbeScreen extends StatelessWidget {
  const ProbeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProbeCubit(
        ProbeRepository(),
        AppNavigator(context),
      ),
      child: BlocBuilder<ProbeCubit, ProbeState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(
              title: const Text(Msg.probeTitleText),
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
                    ? Center(
                        child: CircularProgressIndicator(),
                      )
                    : ListView.builder(
                        itemCount: state.probes.length,
                        itemBuilder: (context, index) {
                          final probe = state.probes[index];
                          return ListTile(
                            leading: const CircleAvatar(
                              child: Icon(Icons.medical_information_outlined),
                            ),
                            title: Text(
                              probe.name,
                              style:
                                  context.theme.textTheme.titleMedium?.copyWith(
                                color: Colors.deepPurpleAccent,
                              ),
                            ),
                            subtitle: Text(
                              probe.description.isNullOrEmpty
                                  ? 'No Description'
                                  : probe.description!,
                              style: context.theme.textTheme.bodySmall,
                            ),
                            trailing: IconButton(
                              onPressed: () => context
                                  .read<ProbeCubit>()
                                  .showAddProbDialog(),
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
                    onPressed: context.read<ProbeCubit>().showAddProbDialog,
                    tooltip: 'Ajouter une Sonde',
                    backgroundColor: Colors.deepPurpleAccent,
                    child: const Icon(Icons.add_outlined),
                  ),
          );
        },
      ),
    );
  }
}
