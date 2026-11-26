import 'package:material_ui/material_ui.dart';

import '../models/registration_args.dart';
import '../routes/app_routes.dart';
import '../widgets/efas_widgets.dart';

/// Screen 1 (route "/"): registration form with validation.
class FormScreen extends StatefulWidget {
  const FormScreen({super.key});

  @override
  State<FormScreen> createState() => _FormScreenState();
}

class _FormScreenState extends State<FormScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    super.dispose();
  }

  /// Returns an error message for invalid input, or null when valid.
  String? _validateName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'Full name is required.';
    }
    return null;
  }

  String? _validateEmail(String? value) {
    final String email = value?.trim() ?? '';
    if (email.isEmpty) {
      return 'Email address is required.';
    }
    // Needs text, one "@", then a domain with a dot (name@example.com).
    final RegExp pattern = RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$');
    if (!pattern.hasMatch(email)) {
      return 'Enter a valid email, like name@example.com.';
    }
    return null;
  }

  void _submit() {
    // Invalid input stops here, so the confirmation screen never opens.
    if (!_formKey.currentState!.validate()) {
      return;
    }

    Navigator.pushNamed(
      context,
      AppRoutes.confirmation,
      arguments: RegistrationArgs(
        name: _nameController.text.trim(),
        email: _emailController.text.trim(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: efasAppBar(context, 'Registration'),
      body: SafeArea(
        child: PhoneWidthBox(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const EfasHeader(title: 'Registration Form'),
                const SizedBox(height: 28),
                AuthCard(
                  child: Form(
                    key: _formKey,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        EfasTextFormField(
                          label: 'Full Name',
                          hint: 'Enter your full name',
                          controller: _nameController,
                          validator: _validateName,
                          keyboardType: TextInputType.name,
                          textInputAction: TextInputAction.next,
                        ),
                        const SizedBox(height: 16),
                        EfasTextFormField(
                          label: 'Email Address',
                          hint: 'you@example.com',
                          controller: _emailController,
                          validator: _validateEmail,
                          keyboardType: TextInputType.emailAddress,
                          textInputAction: TextInputAction.done,
                          onSubmitted: (_) => _submit(),
                        ),
                        const SizedBox(height: 24),
                        GradientButton(label: 'Submit', onPressed: _submit),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
