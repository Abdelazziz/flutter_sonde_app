import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hospital_app/features/auth/provider/user_store.dart';
import 'package:hospital_app/features/auth/repository/authrepository.dart';
import 'package:hospital_app/features/login/controller/cubit/login_screen_cubit.dart';
import 'package:hospital_app/utils/app_config.dart';
import 'package:hospital_app/utils/context_extention.dart';
import 'package:hospital_app/utils/msg.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final userStore = context.read<UserStore>();
    return Scaffold(
      body: BlocProvider(
        create: (context) => LoginScreenCubit(
          authRepository: const Authrepository(),
          userStore: userStore,
        ),
        child: BlocBuilder<LoginScreenCubit, LoginScreenState>(
          builder: (context, state) {
            return SafeArea(
              child: SingleChildScrollView(
                child: Padding(
                  padding: const EdgeInsets.all(23),
                  child: Form(
                    key: state.formKey,
                    autovalidateMode: AutovalidateMode.onUnfocus,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.start,
                      children: [
                        Image.asset(
                          AppConfig.assetLoginImage,
                          height: context.heightDevice * 0.32,
                        ),
                        Text(
                          Msg.welcomText,
                          style: context.theme.textTheme.headlineLarge,
                        ),
                        const SizedBox(height: 6),
                        Text(
                          Msg.signInText,
                          style: context.theme.textTheme.titleSmall,
                        ),
                        const SizedBox(height: 26),
                        TextFormField(
                          controller: state.usernameController,
                          validator:
                              context.read<LoginScreenCubit>().validateUserName,
                          decoration: const InputDecoration(
                            labelText: Msg.labelUserName,
                            hintText: Msg.hintUserName,
                            prefixIcon: Icon(Icons.person_outline_rounded),
                          ),
                          readOnly: state.isLoading,
                          onFieldSubmitted: (_) =>
                              context.read<LoginScreenCubit>().onLoginPressed(),
                        ),
                        const SizedBox(height: 16),
                        TextFormField(
                          controller: state.passwordController,
                          validator:
                              context.read<LoginScreenCubit>().validatePassword,
                          decoration: InputDecoration(
                            labelText: Msg.password,
                            hintText: Msg.labelPassword,
                            prefixIcon: const Icon(Icons.lock_outline_rounded),
                            suffixIcon: IconButton(
                              icon: Icon(
                                state.isPasswordVisible
                                    ? Icons.visibility_off
                                    : Icons.visibility,
                                color: Colors.black,
                              ),
                              onPressed: context
                                  .read<LoginScreenCubit>()
                                  .setPasswordVisibility,
                            ),
                          ),
                          obscureText: !state.isPasswordVisible,
                          readOnly: state.isLoading,
                          onFieldSubmitted: (_) =>
                              context.read<LoginScreenCubit>().onLoginPressed(),
                        ),
                        const SizedBox(height: 26),
                        SizedBox(
                          width: double.infinity,
                          height: 49,
                          child: ElevatedButton(
                            onPressed:
                                context.read<LoginScreenCubit>().onLoginPressed,
                            child: Text(
                              state.isLoading ? Msg.isLoadingTxt : Msg.login,
                            ),
                          ),
                        ),
                        if (state.isError) const SizedBox(height: 24),
                        if (state.isError)
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Text(
                              Msg.serverError,
                              style:
                                  context.theme.textTheme.bodyMedium?.copyWith(
                                color: Colors.redAccent,
                              ),
                              textAlign: TextAlign.center,
                            ),
                          ),
                        if (userStore.isSessionOut) const SizedBox(height: 24),
                        if (userStore.isSessionOut)
                          Padding(
                            padding:
                                const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Text(
                              Msg.sessionOut,
                              style:
                                  context.theme.textTheme.bodyMedium?.copyWith(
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
            );
          },
        ),
      ),
    );
  }
}
