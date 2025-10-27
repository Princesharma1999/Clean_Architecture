import 'package:flutter/material.dart';
import 'package:flutter_architecture/core/common_widgets/app_text_field.dart';
import 'package:flutter_architecture/feature/auth/presentation/widgets/auth_submit_button.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../provider/auth_provider.dart';
import 'registration_page.dart';

import '../../../../core/constants/app_strings.dart';

class LoginPage extends ConsumerWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final emailCtrl = TextEditingController();
    final passCtrl = TextEditingController();


    return Scaffold(
      appBar: AppBar(title: const Text(AppStrings.login)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextInputField(
              hintText: AppStrings.email,
              textEditingController: emailCtrl,
            ),
            TextInputField(
              hintText: AppStrings.password,
              textEditingController: passCtrl,
              isObsecureText: true,
            ),
            const SizedBox(height: 20),
            AuthSubmitButton(
              title: AppStrings.login,
              isLoading: authState.loginResponse?.isLoading ?? false,
              onPressed: () {
                ref
                    .read(authProvider.notifier)
                    .login(emailCtrl.text, passCtrl.text);
              },
            ),
            if (authState.loginResponse?.isFailure == true)
              Padding(
                padding: const EdgeInsets.only(top: 12),
                child: Text(
                  authState.loginResponse?.errorMessage ?? 'Error',
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            const SizedBox(height: 12),
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RegistrationPage(),
                  ),
                );
              },
              child: const Text('New user? Register here'),
            ),
          ],
        ),
      ),
    );
  }
}
