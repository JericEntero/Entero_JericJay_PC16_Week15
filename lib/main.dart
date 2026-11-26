import 'package:material_ui/material_ui.dart';

import 'routes/app_routes.dart';
import 'screens/confirmation_screen.dart';
import 'screens/form_screen.dart';
import 'theme/app_theme.dart';

void main() => runApp(const EfasApp());

class EfasApp extends StatelessWidget {
  const EfasApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'EFAS Registration',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.dark,
      // Named routes: "/" is the form, "/confirmation" is the result screen.
      initialRoute: AppRoutes.form,
      routes: {
        AppRoutes.form: (context) => const FormScreen(),
        AppRoutes.confirmation: (context) => const ConfirmationScreen(),
      },
    );
  }
}
