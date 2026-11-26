import 'package:material_ui/material_ui.dart';

import '../models/registration_args.dart';
import '../routes/app_routes.dart';
import '../theme/app_theme.dart';
import '../widgets/efas_widgets.dart';

/// Screen 2 (route "/confirmation"): shows the submitted data.
class ConfirmationScreen extends StatelessWidget {
  const ConfirmationScreen({super.key});

  void _goBack(BuildContext context) {
    if (Navigator.canPop(context)) {
      Navigator.pop(context);
    } else {
      // Opened directly (for example by URL in Chrome): go to the form.
      Navigator.pushReplacementNamed(context, AppRoutes.form);
    }
  }

  @override
  Widget build(BuildContext context) {
    // Read the route arguments sent by Navigator.pushNamed().
    final Object? rawArgs = ModalRoute.of(context)?.settings.arguments;
    final RegistrationArgs? args = rawArgs is RegistrationArgs ? rawArgs : null;
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: efasAppBar(context, 'Confirmation'),
      body: SafeArea(
        child: PhoneWidthBox(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                const SizedBox(height: 16),
                const Icon(
                  Icons.check_circle_outline,
                  size: 72,
                  color: AppColors.accent,
                ),
                const SizedBox(height: 16),
                Text(
                  args == null ? 'No data received' : 'Registration Confirmed',
                  textAlign: TextAlign.center,
                  style: textTheme.headlineMedium,
                ),
                const SizedBox(height: 8),
                Text(
                  args == null
                      ? 'Submit the form to see your details here.'
                      : 'Here are the details you submitted.',
                  textAlign: TextAlign.center,
                  style: textTheme.bodyMedium,
                ),
                const SizedBox(height: 28),
                if (args != null)
                  AuthCard(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        _DetailRow(label: 'Full Name', value: args.name),
                        const SizedBox(height: 16),
                        _DetailRow(label: 'Email Address', value: args.email),
                      ],
                    ),
                  ),
                if (args != null) const SizedBox(height: 24),
                GradientButton(
                  label: 'Back',
                  onPressed: () => _goBack(context),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// One "label + value" pair on the confirmation card.
class _DetailRow extends StatelessWidget {
  const _DetailRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final TextTheme textTheme = Theme.of(context).textTheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(label, style: textTheme.bodyMedium),
        const SizedBox(height: 4),
        Text(value, style: textTheme.titleSmall?.copyWith(fontSize: 18)),
      ],
    );
  }
}
