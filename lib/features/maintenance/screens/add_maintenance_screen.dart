import 'package:material_ui/material_ui.dart';

import '../../../core/theme/theme.dart';
import '../../../core/widgets/widgets.dart';

/// Add maintenance: the form a driver fills in after a service.
class AddMaintenanceScreen extends StatefulWidget {
  const AddMaintenanceScreen({super.key});

  @override
  State<AddMaintenanceScreen> createState() => _AddMaintenanceState();
}

class _AddMaintenanceState extends State<AddMaintenanceScreen> {
  static const List<String> _types = [
    'Oil and filter change', 'Brakes', 'Tires', //
    'Battery', 'Periodic inspection', 'Other',
  ];
  static const List<IconData> _typeIcons = [
    Icons.water_drop_outlined, Icons.build_outlined, Icons.speed_rounded, //
    Icons.bolt_outlined, Icons.fact_check_outlined, Icons.handyman_outlined,
  ];
  static const List<String> _months = [
    'Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', //
    'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec',
  ];

  final GlobalKey<FormState> _form = GlobalKey<FormState>();
  final TextEditingController _odometer = TextEditingController();
  final TextEditingController _workshop = TextEditingController();
  final TextEditingController _cost = TextEditingController();
  final TextEditingController _notes = TextEditingController();

  String? _type;
  DateTime _date = DateTime.now();
  bool _remind = true;
  bool _typeError = false;
  bool _saved = false;
  AutovalidateMode _mode = AutovalidateMode.disabled;

  @override
  void dispose() {
    _odometer.dispose();
    _workshop.dispose();
    _cost.dispose();
    _notes.dispose();
    super.dispose();
  }

  String get _dateLabel => '${_date.day} ${_months[_date.month - 1]} ${_date.year}';

  Future<void> _pickType() async {
    final String? picked = await showModalBottomSheet<String>(
      context: context,
      backgroundColor: Tsl7tkColors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(Tsl7tkRadius.card)),
      ),
      builder: (BuildContext sheet) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(Tsl7tkSpacing.lg),
          child: Column(mainAxisSize: MainAxisSize.min, children: [
            Text('Service type', style: Tsl7tkTypography.headlineMedium),
            const SizedBox(height: Tsl7tkSpacing.lg),
            for (int i = 0; i < _types.length; i++)
              Padding(
                padding: const EdgeInsets.only(bottom: Tsl7tkSpacing.sm),
                child: InkWell(
                  onTap: () => Navigator.of(sheet).pop(_types[i]),
                  borderRadius: Tsl7tkRadius.inputBorder,
                  child: Container(
                    constraints: const BoxConstraints(minHeight: Tsl7tkSizes.minTouchTarget),
                    padding: const EdgeInsets.symmetric(
                        horizontal: Tsl7tkSpacing.lg, vertical: Tsl7tkSpacing.md),
                    decoration: BoxDecoration(
                      color: _type == _types[i]
                          ? Tsl7tkColors.infoBackground
                          : Tsl7tkColors.lightGray,
                      borderRadius: Tsl7tkRadius.inputBorder,
                      border: Border.all(
                        color: _type == _types[i]
                            ? Tsl7tkColors.navy
                            : Tsl7tkColors.inputBorder,
                      ),
                    ),
                    child: Row(children: [
                      Icon(_typeIcons[i], size: 20, color: Tsl7tkColors.navy),
                      const SizedBox(width: Tsl7tkSpacing.md),
                      Expanded(child: Text(_types[i], style: Tsl7tkTypography.bodyLarge)),
                      if (_type == _types[i])
                        const Icon(Icons.check_circle_rounded,
                            size: 20, color: Tsl7tkColors.navy),
                    ]),
                  ),
                ),
              ),
          ]),
        ),
      ),
    );
    if (picked != null && mounted) {
      setState(() {
        _type = picked;
        _typeError = false;
      });
    }
  }

  Future<void> _pickDate() async {
    final DateTime today = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(today.year - 5),
      lastDate: today,
      helpText: 'Select the service date',
    );
    if (picked != null && mounted) setState(() => _date = picked);
  }

  String? _checkNumber(String? value, String empty, {bool positive = false}) {
    final String raw = (value ?? '').replaceAll(',', '').trim();
    if (raw.isEmpty) return empty;
    final int? number = int.tryParse(raw);
    if (number == null) return 'Use numbers only';
    if (positive && number <= 0) return 'Enter an amount higher than zero';
    return null;
  }

  void _save() {
    FocusScope.of(context).unfocus();
    final bool formOk = _form.currentState?.validate() ?? false;
    setState(() {
      _mode = AutovalidateMode.onUserInteraction;
      _typeError = _type == null;
      _saved = formOk && _type != null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const Tsl7tkAppBar(title: 'Add maintenance'),
      body: Column(children: [
        Expanded(
          child: SingleChildScrollView(
            padding: Tsl7tkSpacing.screenAll,
            child: Form(
              key: _form,
              autovalidateMode: _mode,
              child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
                if (_saved) ...[
                  const Tsl7tkAlert(
                    message: 'Maintenance record saved.',
                    variant: Tsl7tkAlertVariant.success,
                  ),
                  const SizedBox(height: Tsl7tkSpacing.lg),
                ],
                Text('Log a service', style: Tsl7tkTypography.headlineLarge),
                const SizedBox(height: Tsl7tkSpacing.sm),
                Text(
                  'Record what was done so reminders stay accurate and your '
                  'history stays complete.',
                  style: Tsl7tkTypography.bodyMedium.copyWith(color: Tsl7tkColors.gray),
                ),
                const SizedBox(height: Tsl7tkSpacing.xl),
                Tsl7tkDropdownField(
                  label: 'Service type',
                  value: _type,
                  placeholder: 'Select what was done',
                  leadingIcon: Icons.build_outlined,
                  errorText: _typeError ? 'Select the service type' : null,
                  onTap: _pickType,
                ),
                const SizedBox(height: Tsl7tkSpacing.lg),
                Tsl7tkDropdownField(
                  label: 'Service date',
                  value: _dateLabel,
                  leadingIcon: Icons.calendar_today_outlined,
                  onTap: _pickDate,
                ),
                const SizedBox(height: Tsl7tkSpacing.lg),
                Tsl7tkTextField(
                  label: 'Odometer (km)',
                  hintText: '41,300',
                  helperText: 'The reading when the work was done.',
                  controller: _odometer,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  validator: (String? v) => _checkNumber(v, 'Enter the odometer reading'),
                ),
                const SizedBox(height: Tsl7tkSpacing.lg),
                Tsl7tkTextField(
                  label: 'Workshop or mechanic',
                  hintText: 'El-Motamayez Auto Center',
                  controller: _workshop,
                  textInputAction: TextInputAction.next,
                  validator: (String? v) =>
                      (v ?? '').trim().isEmpty ? 'Enter the workshop or mechanic name' : null,
                ),
                const SizedBox(height: Tsl7tkSpacing.lg),
                Tsl7tkTextField(
                  label: 'Cost (EGP)',
                  hintText: '1,850',
                  controller: _cost,
                  keyboardType: TextInputType.number,
                  textInputAction: TextInputAction.next,
                  validator: (String? v) => _checkNumber(v, 'Enter what you paid', positive: true),
                ),
                const SizedBox(height: Tsl7tkSpacing.lg),
                Tsl7tkTextField(
                  label: 'Notes (optional)',
                  hintText: 'Parts used, warnings from the mechanic, next visit',
                  controller: _notes,
                  isTextArea: true,
                  textInputAction: TextInputAction.done,
                ),
                const SizedBox(height: Tsl7tkSpacing.lg),
                _reminderRow(),
              ]),
            ),
          ),
        ),
        _bottomBar(context),
      ]),
    );
  }

  Widget _reminderRow() => Material(
        color: Tsl7tkColors.white,
        borderRadius: Tsl7tkRadius.inputBorder,
        child: InkWell(
          onTap: () => setState(() => _remind = !_remind),
          borderRadius: Tsl7tkRadius.inputBorder,
          child: Container(
            padding: const EdgeInsets.symmetric(
                horizontal: Tsl7tkSpacing.lg, vertical: Tsl7tkSpacing.sm),
            decoration: BoxDecoration(
              borderRadius: Tsl7tkRadius.inputBorder,
              border: Border.all(color: Tsl7tkColors.inputBorder),
            ),
            child: Row(children: [
              Expanded(
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('Remind me next time', style: Tsl7tkTypography.title),
                  const SizedBox(height: Tsl7tkSpacing.xs),
                  Text('We will notify you when the next interval is due.',
                      style: Tsl7tkTypography.bodySmall),
                ]),
              ),
              const SizedBox(width: Tsl7tkSpacing.md),
              Switch(value: _remind, onChanged: (bool v) => setState(() => _remind = v)),
            ]),
          ),
        ),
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
                Tsl7tkButton(label: 'Save record', isFullWidth: true, onPressed: _save),
                const SizedBox(height: Tsl7tkSpacing.sm),
                Tsl7tkButton(
                  label: 'Cancel',
                  variant: Tsl7tkButtonVariant.outlined,
                  outlinedColor: Tsl7tkColors.navy,
                  isFullWidth: true,
                  onPressed: () => Navigator.of(context).pop(),
                ),
              ],
            ),
          ),
        ),
      );
}
