import 'package:material_ui/material_ui.dart';

import '../../../core/routing/app_routes.dart';
import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Update mileage: the driver's current odometer reading and service progress.
class UpdateMileageScreen extends StatefulWidget {
  const UpdateMileageScreen({
    super.key,
    this.initialMileage = 41300,
    this.vehicleName = 'Toyota Corolla',
  });

  final int initialMileage;
  final String vehicleName;

  @override
  State<UpdateMileageScreen> createState() => _UpdateMileageState();
}

class _UpdateMileageState extends State<UpdateMileageScreen> {
  int get _current => widget.initialMileage;
  int get _next => ((widget.initialMileage ~/ 5000) + 1) * 5000;
  static const List<String> _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  final GlobalKey<FormState> _form = GlobalKey<FormState>();
  final TextEditingController _mileage = TextEditingController();

  DateTime _date = DateTime.now();
  AutovalidateMode _mode = AutovalidateMode.disabled;
  int? _saved;

  @override
  void dispose() {
    _mileage.dispose();
    super.dispose();
  }

  String _km(int value) {
    final String digits = value.toString();
    final StringBuffer out = StringBuffer();
    for (int i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) out.write(',');
      out.write(digits[i]);
    }
    return out.toString();
  }

  String get _dateLabel => '${_date.day} ${_months[_date.month - 1]} ${_date.year}';

  Future<void> _pickDate() async {
    final DateTime today = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(today.year - 5),
      lastDate: today,
      helpText: 'Select the reading date',
    );
    if (picked != null && mounted) setState(() => _date = picked);
  }

  String? _validate(String? value) {
    final String raw = (value ?? '').replaceAll(',', '').trim();
    if (raw.isEmpty) return 'Enter the new mileage';
    final int? km = int.tryParse(raw);
    if (km == null) return 'Use numbers only';
    if (km <= _current) return 'New mileage must be higher than ${_km(_current)} km';
    return null;
  }

  void _save() {
    FocusScope.of(context).unfocus();
    final bool ok = _form.currentState?.validate() ?? false;
    if (!ok) {
      setState(() {
        _mode = AutovalidateMode.onUserInteraction;
        _saved = null;
      });
      return;
    }
    final int newMileage = int.parse(_mileage.text.replaceAll(',', '').trim());
    if (Navigator.of(context).canPop()) {
      Navigator.of(context).pop(newMileage);
      return;
    }
    setState(() {
      _mode = AutovalidateMode.onUserInteraction;
      _saved = newMileage;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'Update mileage'),
      body: Column(children: [
        Expanded(
          child: SingleChildScrollView(
            padding: Tsl7tkSpacing.screenAll,
            child: Form(
              key: _form,
              autovalidateMode: _mode,
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                if (_saved != null) ...[
                  Tsl7tkAlert(
                    message: 'Mileage updated to ${_km(_saved!)} km.',
                    variant: Tsl7tkAlertVariant.success,
                    onDismiss: () => setState(() => _saved = null),
                  ),
                  const SizedBox(height: Tsl7tkSpacing.lg),
                ],
                Text('Keep your mileage current', style: Tsl7tkTypography.headlineLarge),
                const SizedBox(height: Tsl7tkSpacing.sm),
                Text(
                  'Service intervals, reminders and spare-parts matching all '
                  'use your latest odometer reading.',
                  style: Tsl7tkTypography.bodyMedium.copyWith(color: Tsl7tkColors.gray),
                ),
                const SizedBox(height: Tsl7tkSpacing.xl),
                _currentCard(),
                const SizedBox(height: Tsl7tkSpacing.xl),
                Tsl7tkTextField(
                  label: 'New mileage (km)',
                  hintText: '42,150',
                  helperText: 'Use the number shown on your dashboard, not the trip meter.',
                  controller: _mileage,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.done,
                  validator: _validate,
                ),
                const SizedBox(height: Tsl7tkSpacing.lg),
                Tsl7tkDropdownField(
                  label: 'Reading date',
                  value: _dateLabel,
                  leadingIcon: Icons.calendar_today_outlined,
                  onTap: _pickDate,
                ),
                const SizedBox(height: Tsl7tkSpacing.lg),
                const Tsl7tkAlert(
                  message: 'A mileage reading that is lower than the last one is '
                      'rejected, so your service history stays in order.',
                  variant: Tsl7tkAlertVariant.info,
                ),
              ]),
            ),
          ),
        ),
        _bottomBar(context),
      ]),
    );
  }

  Widget _currentCard() => Container(
        padding: Tsl7tkSpacing.cardPadding,
        decoration: BoxDecoration(
          color: Tsl7tkColors.white,
          borderRadius: Tsl7tkRadius.cardBorder,
          border: Border.all(color: Tsl7tkColors.chipBorder),
        ),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text('Current mileage', style: Tsl7tkTypography.labelSmall),
          const SizedBox(height: Tsl7tkSpacing.xs),
          Text('${_km(_current)} km', style: Tsl7tkTypography.headlineLarge),
          const SizedBox(height: Tsl7tkSpacing.xs),
          Text('Last updated 12 Nov 2026', style: Tsl7tkTypography.bodySmall),
          const SizedBox(height: Tsl7tkSpacing.lg),
          Row(children: [
            Expanded(
              child: Text('Next service at ${_km(_next)} km',
                  style: Tsl7tkTypography.labelLarge),
            ),
            Text('${_km(_next - _current)} km to go',
                style: Tsl7tkTypography.labelLarge.copyWith(color: Tsl7tkColors.navy)),
          ]),
          const SizedBox(height: Tsl7tkSpacing.md),
          Tsl7tkProgressBar(value: _current / _next),
        ]),
      );

  Widget _bottomBar(BuildContext context) => Container(
        decoration: const BoxDecoration(
          color: Tsl7tkColors.white,
          border: Border(top: BorderSide(color: Tsl7tkColors.chipBorder)),
        ),
        child: SafeArea(
          top: false,
          child: Padding(
            padding: const EdgeInsets.all(Tsl7tkSpacing.lg),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Tsl7tkButton(
                  label: 'Add a maintenance record',
                  variant: Tsl7tkButtonVariant.textLink,
                  onPressed: () => Navigator.of(context).pushNamed(AppRoutes.addMaintenance),
                ),
                const SizedBox(height: Tsl7tkSpacing.sm),
                Tsl7tkButton(label: 'Update mileage', isFullWidth: true, onPressed: _save),
              ],
            ),
          ),
        ),
      );
}
