import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Account info screen (personal details form, UI-only).
class AccountInfoScreen extends StatefulWidget {
  const AccountInfoScreen({super.key});

  @override
  State<AccountInfoScreen> createState() => _AccountInfoScreenState();
}

class _AccountInfoScreenState extends State<AccountInfoScreen> {
  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _locationController = TextEditingController();

  @override
  void dispose() {
    _fullNameController.dispose();
    _phoneController.dispose();
    _emailController.dispose();
    _locationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Tsl7tkColors.white,
      appBar: const Tsl7tkAppBar(title: 'Account info'),
      body: SingleChildScrollView(
        padding: Tsl7tkSpacing.screenAll,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: <Widget>[
              Text(
                'Your personal details',
                style: Tsl7tkTypography.headlineLarge,
              ),
              const SizedBox(height: Tsl7tkSpacing.sm),
              Text(
                'Keep your details up to date for service and parts requests.',
                style: Tsl7tkTypography.bodyMedium.copyWith(
                  color: Tsl7tkColors.gray,
                ),
              ),
              const SizedBox(height: Tsl7tkSpacing.xl),
              Tsl7tkTextField(
                label: 'Full name',
                hintText: 'Enter full name',
                controller: _fullNameController,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: Tsl7tkSpacing.lg),
              Tsl7tkTextField(
                label: 'Phone number',
                hintText: 'Add phone number',
                controller: _phoneController,
                keyboardType: TextInputType.phone,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: Tsl7tkSpacing.lg),
              Tsl7tkTextField(
                label: 'Email address',
                hintText: 'Add email address',
                controller: _emailController,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.next,
              ),
              const SizedBox(height: Tsl7tkSpacing.lg),
              Tsl7tkTextField(
                label: 'Location',
                hintText: 'Add location',
                controller: _locationController,
                textInputAction: TextInputAction.done,
              ),
              const SizedBox(height: Tsl7tkSpacing.xl),
              Tsl7tkButton(
                label: 'Save changes',
                isFullWidth: true,
                onPressed: () => FocusScope.of(context).unfocus(),
              ),
              const SizedBox(height: Tsl7tkSpacing.md),
              Text(
                'Changes to contact details may require verification.',
                style: Tsl7tkTypography.bodySmall.copyWith(
                  color: Tsl7tkColors.gray,
                ),
              ),
            ],
          ),
        ),
      );
  }
}
